import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";

const ROLE_VALUES = [
  "super_admin",
  "hospital_admin",
  "doctor",
  "receptionist",
  "nurse",
  "pharmacist",
  "lab_technician",
  "accountant",
  "patient",
] as const;

const roleSchema = z.enum(ROLE_VALUES);

async function assertAdmin(supabase: any, userId: string) {
  const { data, error } = await supabase.rpc("is_admin", { _user_id: userId });
  if (error) throw new Error("Authorization check failed");
  if (!data) throw new Error("Forbidden: admin access required");
}

/**
 * Bootstraps the signed-in user: creates their profile if missing and assigns a
 * role if they have none. The very first user in the system becomes super_admin.
 * Role logic runs server-side with the service role — clients cannot self-assign.
 */
export const ensureUserSetup = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    const { userId, claims } = context;
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");

    const email = (claims?.email as string) ?? null;
    const fullName =
      (claims?.user_metadata?.full_name as string) ||
      (claims?.user_metadata?.name as string) ||
      null;

    // Ensure profile exists.
    const { data: existingProfile } = await supabaseAdmin
      .from("profiles")
      .select("id")
      .eq("id", userId)
      .maybeSingle();

    if (!existingProfile) {
      await supabaseAdmin.from("profiles").insert({
        id: userId,
        email,
        full_name: fullName,
      });
    }

    // Ensure a role exists.
    const { data: roles } = await supabaseAdmin
      .from("user_roles")
      .select("role")
      .eq("user_id", userId);

    if (!roles || roles.length === 0) {
      const { count } = await supabaseAdmin
        .from("user_roles")
        .select("*", { count: "exact", head: true })
        .in("role", ["super_admin"]);

      const assigned = count && count > 0 ? "patient" : "super_admin";
      await supabaseAdmin.from("user_roles").insert({ user_id: userId, role: assigned });
    }

    const { data: finalRoles } = await supabaseAdmin
      .from("user_roles")
      .select("role")
      .eq("user_id", userId);

    return { roles: (finalRoles ?? []).map((r) => r.role) };
  });

/** Admin: list all users with their profiles and roles. */
export const listUsers = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await assertAdmin(context.supabase, context.userId);
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");

    const { data: profiles } = await supabaseAdmin
      .from("profiles")
      .select("id, full_name, email, phone, job_title, created_at")
      .order("created_at", { ascending: false });

    const { data: roleRows } = await supabaseAdmin
      .from("user_roles")
      .select("user_id, role");

    const rolesByUser = new Map<string, string[]>();
    for (const row of roleRows ?? []) {
      const list = rolesByUser.get(row.user_id) ?? [];
      list.push(row.role);
      rolesByUser.set(row.user_id, list);
    }

    return (profiles ?? []).map((p) => ({
      ...p,
      roles: rolesByUser.get(p.id) ?? [],
    }));
  });

/** Admin: replace a user's set of roles. */
export const setUserRoles = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((data: { userId: string; roles: string[] }) =>
    z.object({ userId: z.string().uuid(), roles: z.array(roleSchema).min(1) }).parse(data),
  )
  .handler(async ({ context, data }) => {
    await assertAdmin(context.supabase, context.userId);
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");

    await supabaseAdmin.from("user_roles").delete().eq("user_id", data.userId);
    await supabaseAdmin
      .from("user_roles")
      .insert(data.roles.map((role) => ({ user_id: data.userId, role })));

    return { ok: true };
  });

/** Admin: create a new staff/user account with email + password and roles. */
export const createStaffUser = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator(
    (data: {
      email: string;
      password: string;
      fullName: string;
      phone?: string;
      jobTitle?: string;
      roles: string[];
    }) =>
      z
        .object({
          email: z.string().trim().email().max(255),
          password: z.string().min(8).max(72),
          fullName: z.string().trim().min(2).max(120),
          phone: z.string().trim().max(30).optional(),
          jobTitle: z.string().trim().max(120).optional(),
          roles: z.array(roleSchema).min(1),
        })
        .parse(data),
  )
  .handler(async ({ context, data }) => {
    await assertAdmin(context.supabase, context.userId);
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");

    const { data: created, error } = await supabaseAdmin.auth.admin.createUser({
      email: data.email,
      password: data.password,
      email_confirm: true,
      user_metadata: { full_name: data.fullName },
    });

    if (error || !created.user) {
      throw new Error(error?.message ?? "Failed to create user");
    }

    const newId = created.user.id;

    await supabaseAdmin.from("profiles").upsert({
      id: newId,
      email: data.email,
      full_name: data.fullName,
      phone: data.phone ?? null,
      job_title: data.jobTitle ?? null,
    });

    await supabaseAdmin
      .from("user_roles")
      .insert(data.roles.map((role) => ({ user_id: newId, role })));

    return { ok: true, userId: newId };
  });

/** Admin: delete a user account entirely. */
export const deleteUser = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((data: { userId: string }) =>
    z.object({ userId: z.string().uuid() }).parse(data),
  )
  .handler(async ({ context, data }) => {
    await assertAdmin(context.supabase, context.userId);
    if (data.userId === context.userId) {
      throw new Error("You cannot delete your own account");
    }
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    await supabaseAdmin.auth.admin.deleteUser(data.userId);
    return { ok: true };
  });
