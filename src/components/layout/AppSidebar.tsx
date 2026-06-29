import { Link, useRouterState } from "@tanstack/react-router";
import { navForRoles, type AppRole } from "@/lib/roles";
import { Logo } from "@/components/brand/Logo";
import { cn } from "@/lib/utils";
import { Badge } from "@/components/ui/badge";

export function SidebarNav({
  roles,
  onNavigate,
}: {
  roles: AppRole[];
  onNavigate?: () => void;
}) {
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  const sections = navForRoles(roles);

  return (
    <nav className="flex flex-col gap-5 px-3 py-4">
      {sections.map((section) => (
        <div key={section.title}>
          <p className="px-3 pb-1.5 text-[0.68rem] font-semibold uppercase tracking-wider text-muted-foreground/70">
            {section.title}
          </p>
          <ul className="space-y-0.5">
            {section.items.map((item) => {
              const active = pathname === item.to;
              return (
                <li key={item.to}>
                  <Link
                    to={item.to}
                    onClick={onNavigate}
                    className={cn(
                      "group flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium transition-colors",
                      active
                        ? "bg-sidebar-primary text-sidebar-primary-foreground shadow-card"
                        : "text-sidebar-foreground hover:bg-sidebar-accent hover:text-sidebar-accent-foreground",
                    )}
                  >
                    <item.icon
                      className={cn(
                        "h-[1.05rem] w-[1.05rem] shrink-0",
                        active ? "text-sidebar-primary-foreground" : "text-muted-foreground group-hover:text-sidebar-accent-foreground",
                      )}
                    />
                    <span className="flex-1 truncate">{item.label}</span>
                    {!item.ready && (
                      <Badge
                        variant="outline"
                        className={cn(
                          "h-4 px-1.5 text-[0.6rem] font-medium",
                          active ? "border-white/30 text-primary-foreground" : "text-muted-foreground",
                        )}
                      >
                        soon
                      </Badge>
                    )}
                  </Link>
                </li>
              );
            })}
          </ul>
        </div>
      ))}
    </nav>
  );
}

export function DesktopSidebar({ roles }: { roles: AppRole[] }) {
  return (
    <aside className="hidden w-64 shrink-0 border-r border-sidebar-border bg-sidebar lg:flex lg:flex-col">
      <div className="flex h-16 items-center border-b border-sidebar-border px-5">
        <Link to="/dashboard">
          <Logo />
        </Link>
      </div>
      <div className="flex-1 overflow-y-auto">
        <SidebarNav roles={roles} />
      </div>
    </aside>
  );
}
