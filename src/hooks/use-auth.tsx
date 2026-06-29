import {
  createContext,
  useContext,
  useEffect,
  useState,
  useCallback,
  type ReactNode,
} from "react";
import type { Session, User } from "@supabase/supabase-js";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { ensureUserSetup } from "@/lib/auth.functions";
import { ADMIN_ROLES, type AppRole } from "@/lib/roles";

interface Profile {
  id: string;
  full_name: string | null;
  email: string | null;
  phone: string | null;
  job_title: string | null;
  avatar_url: string | null;
}

interface AuthContextValue {
  user: User | null;
  session: Session | null;
  loading: boolean;
  roles: AppRole[];
  profile: Profile | null;
  rolesLoading: boolean;
  isAdmin: boolean;
  hasRole: (role: AppRole) => boolean;
  hasAnyRole: (roles: AppRole[]) => boolean;
  refresh: () => void;
  signOut: () => Promise<void>;
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined);

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [session, setSession] = useState<Session | null>(null);
  const [loading, setLoading] = useState(true);
  const queryClient = useQueryClient();

  useEffect(() => {
    const { data: sub } = supabase.auth.onAuthStateChange((_event, newSession) => {
      setSession(newSession);
      setUser(newSession?.user ?? null);
      setLoading(false);
    });

    supabase.auth.getSession().then(({ data }) => {
      setSession(data.session);
      setUser(data.session?.user ?? null);
      setLoading(false);
    });

    return () => sub.subscription.unsubscribe();
  }, []);

  const { data, isLoading: rolesLoading } = useQuery({
    queryKey: ["auth-setup", user?.id],
    enabled: !!user,
    staleTime: 5 * 60 * 1000,
    queryFn: async () => {
      const setup = await ensureUserSetup();
      const { data: profile } = await supabase
        .from("profiles")
        .select("id, full_name, email, phone, job_title, avatar_url")
        .eq("id", user!.id)
        .maybeSingle();
      return {
        roles: (setup.roles ?? []) as AppRole[],
        profile: (profile as Profile) ?? null,
      };
    },
  });

  const roles = data?.roles ?? [];
  const profile = data?.profile ?? null;

  const hasRole = useCallback((role: AppRole) => roles.includes(role), [roles]);
  const hasAnyRole = useCallback(
    (list: AppRole[]) => list.some((r) => roles.includes(r)),
    [roles],
  );
  const isAdmin = roles.some((r) => ADMIN_ROLES.includes(r));

  const refresh = useCallback(() => {
    queryClient.invalidateQueries({ queryKey: ["auth-setup"] });
  }, [queryClient]);

  const signOut = useCallback(async () => {
    await queryClient.cancelQueries();
    queryClient.clear();
    await supabase.auth.signOut();
  }, [queryClient]);

  return (
    <AuthContext.Provider
      value={{
        user,
        session,
        loading,
        roles,
        profile,
        rolesLoading,
        isAdmin,
        hasRole,
        hasAnyRole,
        refresh,
        signOut,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error("useAuth must be used within AuthProvider");
  return ctx;
}
