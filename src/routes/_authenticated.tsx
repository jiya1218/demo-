import { createFileRoute, Outlet, useNavigate, useRouterState } from "@tanstack/react-router";
import { useEffect } from "react";
import { Loader2 } from "lucide-react";
import { useAuth } from "@/hooks/use-auth";
import { canAccessPath } from "@/lib/roles";
import { DesktopSidebar } from "@/components/layout/AppSidebar";
import { AppTopbar } from "@/components/layout/AppTopbar";

export const Route = createFileRoute("/_authenticated")({
  component: AuthenticatedLayout,
});

function AuthenticatedLayout() {
  const navigate = useNavigate();
  const { user, loading, roles, rolesLoading } = useAuth();
  const pathname = useRouterState({ select: (s) => s.location.pathname });

  useEffect(() => {
    if (!loading && !user) {
      navigate({ to: "/auth", replace: true });
    }
  }, [user, loading, navigate]);

  if (loading || (user && rolesLoading)) {
    return (
      <div className="grid min-h-screen place-items-center bg-background">
        <div className="flex flex-col items-center gap-3 text-muted-foreground">
          <Loader2 className="h-6 w-6 animate-spin text-primary" />
          <p className="text-sm">Loading your workspace…</p>
        </div>
      </div>
    );
  }

  if (!user) return null;

  const allowed = canAccessPath(pathname, roles);

  return (
    <div className="flex min-h-screen bg-muted/30">
      <DesktopSidebar roles={roles} />
      <div className="flex min-w-0 flex-1 flex-col">
        <AppTopbar roles={roles} />
        <main className="flex-1 px-4 py-6 lg:px-8">
          {allowed ? (
            <Outlet />
          ) : (
            <div className="mx-auto mt-16 max-w-md text-center">
              <h1 className="font-display text-2xl font-bold">Access restricted</h1>
              <p className="mt-2 text-sm text-muted-foreground">
                Your role doesn't have permission to view this module. Contact your
                administrator if you believe this is a mistake.
              </p>
            </div>
          )}
        </main>
      </div>
    </div>
  );
}
