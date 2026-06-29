import { createFileRoute } from "@tanstack/react-router";
import { useMemo, useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { UserCog, Plus, Trash2, Loader2, Search, ShieldCheck } from "lucide-react";
import { listUsers, setUserRoles, createStaffUser, deleteUser } from "@/lib/auth.functions";
import { ALL_ROLES, roleLabel, type AppRole } from "@/lib/roles";
import { useAuth } from "@/hooks/use-auth";
import { PageHeader } from "@/components/layout/PageHeader";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Badge } from "@/components/ui/badge";
import { Checkbox } from "@/components/ui/checkbox";
import { Card, CardContent } from "@/components/ui/card";
import { Skeleton } from "@/components/ui/skeleton";
import { Avatar, AvatarFallback } from "@/components/ui/avatar";
import {
  Table, TableBody, TableCell, TableHead, TableHeader, TableRow,
} from "@/components/ui/table";
import {
  Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle, DialogTrigger,
} from "@/components/ui/dialog";
import {
  AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent,
  AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle, AlertDialogTrigger,
} from "@/components/ui/alert-dialog";

export const Route = createFileRoute("/_authenticated/users")({
  head: () => ({ meta: [{ title: "User Management — MediCare HMS" }] }),
  component: UsersPage,
});

interface ManagedUser {
  id: string;
  full_name: string | null;
  email: string | null;
  phone: string | null;
  job_title: string | null;
  created_at: string;
  roles: string[];
}

function UsersPage() {
  const qc = useQueryClient();
  const { user } = useAuth();
  const [search, setSearch] = useState("");

  const { data: users, isLoading } = useQuery({
    queryKey: ["admin-users"],
    queryFn: () => listUsers() as Promise<ManagedUser[]>,
  });

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return users ?? [];
    return (users ?? []).filter(
      (u) =>
        u.full_name?.toLowerCase().includes(q) ||
        u.email?.toLowerCase().includes(q) ||
        u.roles.some((r) => roleLabel(r).toLowerCase().includes(q)),
    );
  }, [users, search]);

  const delMutation = useMutation({
    mutationFn: (userId: string) => deleteUser({ data: { userId } }),
    onSuccess: () => {
      toast.success("User deleted");
      qc.invalidateQueries({ queryKey: ["admin-users"] });
    },
    onError: (e) => toast.error("Could not delete user", { description: (e as Error).message }),
  });

  return (
    <div className="space-y-6">
      <PageHeader
        title="User Management"
        description="Create accounts and control role-based access across the hospital."
        icon={UserCog}
        actions={<CreateUserDialog onDone={() => qc.invalidateQueries({ queryKey: ["admin-users"] })} />}
      />

      <Card>
        <CardContent className="p-0">
          <div className="flex items-center gap-2 border-b border-border p-4">
            <div className="relative w-full max-w-sm">
              <Search className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
              <Input
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Search by name, email or role…"
                className="pl-9"
              />
            </div>
            <Badge variant="secondary" className="ml-auto">
              {filtered.length} user{filtered.length === 1 ? "" : "s"}
            </Badge>
          </div>

          <div className="overflow-x-auto">
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>User</TableHead>
                  <TableHead>Roles</TableHead>
                  <TableHead className="hidden md:table-cell">Job title</TableHead>
                  <TableHead className="text-right">Actions</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {isLoading ? (
                  Array.from({ length: 4 }).map((_, i) => (
                    <TableRow key={i}>
                      <TableCell colSpan={4}>
                        <Skeleton className="h-10 w-full" />
                      </TableCell>
                    </TableRow>
                  ))
                ) : filtered.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={4} className="py-12 text-center text-sm text-muted-foreground">
                      No users found.
                    </TableCell>
                  </TableRow>
                ) : (
                  filtered.map((u) => (
                    <TableRow key={u.id}>
                      <TableCell>
                        <div className="flex items-center gap-3">
                          <Avatar className="h-9 w-9">
                            <AvatarFallback className="bg-gradient-brand text-xs font-semibold text-primary-foreground">
                              {(u.full_name ?? u.email ?? "U").slice(0, 2).toUpperCase()}
                            </AvatarFallback>
                          </Avatar>
                          <div className="min-w-0">
                            <p className="truncate font-medium">
                              {u.full_name ?? "—"}
                              {u.id === user?.id && (
                                <span className="ml-2 text-xs text-muted-foreground">(you)</span>
                              )}
                            </p>
                            <p className="truncate text-xs text-muted-foreground">{u.email}</p>
                          </div>
                        </div>
                      </TableCell>
                      <TableCell>
                        <div className="flex flex-wrap gap-1">
                          {u.roles.length ? (
                            u.roles.map((r) => (
                              <Badge key={r} variant="secondary" className="text-[0.65rem]">
                                {roleLabel(r)}
                              </Badge>
                            ))
                          ) : (
                            <span className="text-xs text-muted-foreground">No roles</span>
                          )}
                        </div>
                      </TableCell>
                      <TableCell className="hidden text-sm text-muted-foreground md:table-cell">
                        {u.job_title ?? "—"}
                      </TableCell>
                      <TableCell>
                        <div className="flex items-center justify-end gap-1">
                          <EditRolesDialog
                            target={u}
                            onDone={() => qc.invalidateQueries({ queryKey: ["admin-users"] })}
                          />
                          {u.id !== user?.id && (
                            <AlertDialog>
                              <AlertDialogTrigger asChild>
                                <Button variant="ghost" size="icon" className="text-destructive hover:text-destructive">
                                  <Trash2 className="h-4 w-4" />
                                </Button>
                              </AlertDialogTrigger>
                              <AlertDialogContent>
                                <AlertDialogHeader>
                                  <AlertDialogTitle>Delete this user?</AlertDialogTitle>
                                  <AlertDialogDescription>
                                    This permanently removes {u.full_name ?? u.email}'s account and access. This cannot be undone.
                                  </AlertDialogDescription>
                                </AlertDialogHeader>
                                <AlertDialogFooter>
                                  <AlertDialogCancel>Cancel</AlertDialogCancel>
                                  <AlertDialogAction
                                    className="bg-destructive text-destructive-foreground hover:bg-destructive/90"
                                    onClick={() => delMutation.mutate(u.id)}
                                  >
                                    Delete
                                  </AlertDialogAction>
                                </AlertDialogFooter>
                              </AlertDialogContent>
                            </AlertDialog>
                          )}
                        </div>
                      </TableCell>
                    </TableRow>
                  ))
                )}
              </TableBody>
            </Table>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}

function RolePicker({
  selected,
  onToggle,
}: {
  selected: Set<AppRole>;
  onToggle: (role: AppRole, checked: boolean) => void;
}) {
  return (
    <div className="grid grid-cols-2 gap-2">
      {ALL_ROLES.map((r) => (
        <label
          key={r}
          className="flex cursor-pointer items-center gap-2 rounded-lg border border-border p-2.5 text-sm transition-colors hover:bg-accent/60"
        >
          <Checkbox
            checked={selected.has(r)}
            onCheckedChange={(c) => onToggle(r, Boolean(c))}
          />
          {roleLabel(r)}
        </label>
      ))}
    </div>
  );
}

function CreateUserDialog({ onDone }: { onDone: () => void }) {
  const [open, setOpen] = useState(false);
  const [form, setForm] = useState({ email: "", password: "", fullName: "", phone: "", jobTitle: "" });
  const [roles, setRoles] = useState<Set<AppRole>>(new Set(["receptionist"]));

  const mutation = useMutation({
    mutationFn: () =>
      createStaffUser({
        data: {
          email: form.email.trim(),
          password: form.password,
          fullName: form.fullName.trim(),
          phone: form.phone.trim() || undefined,
          jobTitle: form.jobTitle.trim() || undefined,
          roles: [...roles],
        },
      }),
    onSuccess: () => {
      toast.success("Staff account created");
      setOpen(false);
      setForm({ email: "", password: "", fullName: "", phone: "", jobTitle: "" });
      setRoles(new Set(["receptionist"]));
      onDone();
    },
    onError: (e) => toast.error("Could not create user", { description: (e as Error).message }),
  });

  function submit() {
    if (form.fullName.trim().length < 2) return toast.error("Enter a full name");
    if (!/^\S+@\S+\.\S+$/.test(form.email)) return toast.error("Enter a valid email");
    if (form.password.length < 8) return toast.error("Password must be at least 8 characters");
    if (roles.size === 0) return toast.error("Select at least one role");
    mutation.mutate();
  }

  return (
    <Dialog open={open} onOpenChange={setOpen}>
      <DialogTrigger asChild>
        <Button>
          <Plus className="h-4 w-4" /> Add user
        </Button>
      </DialogTrigger>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle>Create staff account</DialogTitle>
          <DialogDescription>
            The account is email-verified automatically and can sign in immediately.
          </DialogDescription>
        </DialogHeader>
        <div className="space-y-4">
          <div className="grid gap-4 sm:grid-cols-2">
            <div className="space-y-1.5">
              <Label>Full name</Label>
              <Input value={form.fullName} onChange={(e) => setForm({ ...form, fullName: e.target.value })} placeholder="Dr. Jane Smith" />
            </div>
            <div className="space-y-1.5">
              <Label>Job title</Label>
              <Input value={form.jobTitle} onChange={(e) => setForm({ ...form, jobTitle: e.target.value })} placeholder="Senior Cardiologist" />
            </div>
          </div>
          <div className="grid gap-4 sm:grid-cols-2">
            <div className="space-y-1.5">
              <Label>Email</Label>
              <Input type="email" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} placeholder="jane@hospital.com" />
            </div>
            <div className="space-y-1.5">
              <Label>Phone</Label>
              <Input value={form.phone} onChange={(e) => setForm({ ...form, phone: e.target.value })} placeholder="+91 90000 00000" />
            </div>
          </div>
          <div className="space-y-1.5">
            <Label>Temporary password</Label>
            <Input type="text" value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} placeholder="At least 8 characters" />
          </div>
          <div className="space-y-1.5">
            <Label>Roles</Label>
            <RolePicker
              selected={roles}
              onToggle={(r, c) =>
                setRoles((prev) => {
                  const next = new Set(prev);
                  c ? next.add(r) : next.delete(r);
                  return next;
                })
              }
            />
          </div>
        </div>
        <DialogFooter>
          <Button variant="outline" onClick={() => setOpen(false)}>Cancel</Button>
          <Button onClick={submit} disabled={mutation.isPending}>
            {mutation.isPending && <Loader2 className="h-4 w-4 animate-spin" />}
            Create account
          </Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  );
}

function EditRolesDialog({ target, onDone }: { target: ManagedUser; onDone: () => void }) {
  const [open, setOpen] = useState(false);
  const [roles, setRoles] = useState<Set<AppRole>>(new Set(target.roles as AppRole[]));

  const mutation = useMutation({
    mutationFn: () => setUserRoles({ data: { userId: target.id, roles: [...roles] } }),
    onSuccess: () => {
      toast.success("Roles updated");
      setOpen(false);
      onDone();
    },
    onError: (e) => toast.error("Could not update roles", { description: (e as Error).message }),
  });

  return (
    <Dialog
      open={open}
      onOpenChange={(o) => {
        setOpen(o);
        if (o) setRoles(new Set(target.roles as AppRole[]));
      }}
    >
      <DialogTrigger asChild>
        <Button variant="ghost" size="icon">
          <ShieldCheck className="h-4 w-4" />
        </Button>
      </DialogTrigger>
      <DialogContent className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle>Edit roles</DialogTitle>
          <DialogDescription>
            Manage access for {target.full_name ?? target.email}.
          </DialogDescription>
        </DialogHeader>
        <RolePicker
          selected={roles}
          onToggle={(r, c) =>
            setRoles((prev) => {
              const next = new Set(prev);
              c ? next.add(r) : next.delete(r);
              return next;
            })
          }
        />
        <DialogFooter>
          <Button variant="outline" onClick={() => setOpen(false)}>Cancel</Button>
          <Button onClick={() => roles.size ? mutation.mutate() : toast.error("Select at least one role")} disabled={mutation.isPending}>
            {mutation.isPending && <Loader2 className="h-4 w-4 animate-spin" />}
            Save changes
          </Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  );
}
