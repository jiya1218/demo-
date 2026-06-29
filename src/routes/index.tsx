import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useEffect } from "react";
import {
  ArrowRight, Stethoscope, CalendarClock, Pill, FlaskConical, Receipt,
  BedDouble, ShieldCheck, BarChart3, Users, Activity, CheckCircle2,
} from "lucide-react";
import { useAuth } from "@/hooks/use-auth";
import { Logo } from "@/components/brand/Logo";
import { Button } from "@/components/ui/button";

export const Route = createFileRoute("/")({
  head: () => ({
    meta: [
      { title: "MediCare HMS — Modern Hospital Management System" },
      { name: "description", content: "A modern, role-based hospital management system: dashboards, patients, appointments, pharmacy, lab, billing and analytics — for hospitals of every size." },
    ],
  }),
  component: Landing,
});

const modules = [
  { icon: Users, label: "Patient Management" },
  { icon: CalendarClock, label: "Appointments & OPD" },
  { icon: BedDouble, label: "IPD & Bed Management" },
  { icon: Pill, label: "Pharmacy & Inventory" },
  { icon: FlaskConical, label: "Laboratory & Radiology" },
  { icon: Receipt, label: "Billing & Accounts" },
  { icon: Stethoscope, label: "Doctors & Staff" },
  { icon: BarChart3, label: "Reports & Analytics" },
];

function Landing() {
  const { user, loading } = useAuth();
  const navigate = useNavigate();

  useEffect(() => {
    if (!loading && user) navigate({ to: "/dashboard" });
  }, [user, loading, navigate]);

  return (
    <div className="min-h-screen bg-background">
      {/* Nav */}
      <header className="sticky top-0 z-30 border-b border-border bg-background/80 backdrop-blur">
        <div className="mx-auto flex h-16 max-w-6xl items-center justify-between px-5">
          <Logo />
          <div className="flex items-center gap-2">
            <Button variant="ghost" asChild>
              <Link to="/auth">Sign in</Link>
            </Button>
            <Button asChild>
              <Link to="/auth">
                Get started <ArrowRight className="h-4 w-4" />
              </Link>
            </Button>
          </div>
        </div>
      </header>

      {/* Hero */}
      <section className="relative overflow-hidden">
        <div className="absolute -right-40 -top-40 h-96 w-96 rounded-full bg-primary/10 blur-3xl" />
        <div className="absolute -left-40 top-20 h-96 w-96 rounded-full bg-teal/10 blur-3xl" />
        <div className="mx-auto max-w-6xl px-5 py-20 text-center md:py-28">
          <div className="mx-auto mb-5 inline-flex items-center gap-2 rounded-full border border-border bg-card px-3 py-1 text-xs font-medium text-muted-foreground">
            <Activity className="h-3.5 w-3.5 text-primary" />
            Built for small, medium & multi-specialty hospitals
          </div>
          <h1 className="mx-auto max-w-3xl font-display text-4xl font-bold leading-tight tracking-tight md:text-6xl">
            The complete platform to run your{" "}
            <span className="text-gradient-brand">hospital</span>
          </h1>
          <p className="mx-auto mt-5 max-w-2xl text-lg text-muted-foreground">
            Patients, appointments, pharmacy, lab, billing and real-time analytics —
            unified in one secure, role-based system for your entire care team.
          </p>
          <div className="mt-8 flex flex-wrap items-center justify-center gap-3">
            <Button size="lg" asChild>
              <Link to="/auth">
                Launch dashboard <ArrowRight className="h-4 w-4" />
              </Link>
            </Button>
            <Button size="lg" variant="outline" asChild>
              <Link to="/auth">Create an account</Link>
            </Button>
          </div>
          <div className="mt-6 flex flex-wrap items-center justify-center gap-x-6 gap-y-2 text-sm text-muted-foreground">
            {["Role-based access", "Secure by design", "Dark mode"].map((f) => (
              <span key={f} className="inline-flex items-center gap-1.5">
                <CheckCircle2 className="h-4 w-4 text-success" /> {f}
              </span>
            ))}
          </div>
        </div>
      </section>

      {/* Modules grid */}
      <section className="mx-auto max-w-6xl px-5 pb-20">
        <h2 className="text-center font-display text-2xl font-bold">Everything in one place</h2>
        <p className="mx-auto mt-2 max-w-xl text-center text-muted-foreground">
          25+ modules covering the full clinical, diagnostic and administrative workflow.
        </p>
        <div className="mt-10 grid grid-cols-2 gap-4 md:grid-cols-4">
          {modules.map((m) => (
            <div key={m.label} className="rounded-2xl border border-border bg-card p-5 shadow-card transition-shadow hover:shadow-elevated">
              <div className="grid h-11 w-11 place-items-center rounded-xl bg-gradient-brand text-primary-foreground">
                <m.icon className="h-5 w-5" />
              </div>
              <p className="mt-3 font-medium">{m.label}</p>
            </div>
          ))}
        </div>
      </section>

      {/* Roles strip */}
      <section className="border-y border-border bg-muted/40">
        <div className="mx-auto max-w-6xl px-5 py-14 text-center">
          <ShieldCheck className="mx-auto h-8 w-8 text-primary" />
          <h2 className="mt-3 font-display text-2xl font-bold">Tailored for every role</h2>
          <p className="mx-auto mt-2 max-w-xl text-muted-foreground">
            Super Admin, Hospital Admin, Doctor, Receptionist, Nurse, Pharmacist,
            Lab Technician, Accountant and Patient — each sees only what they need.
          </p>
          <Button className="mt-6" asChild>
            <Link to="/auth">
              Get started free <ArrowRight className="h-4 w-4" />
            </Link>
          </Button>
        </div>
      </section>

      <footer className="mx-auto max-w-6xl px-5 py-10">
        <div className="flex flex-col items-center justify-between gap-4 sm:flex-row">
          <Logo size="sm" />
          <p className="text-sm text-muted-foreground">
            © {new Date().getFullYear()} MediCare HMS. All rights reserved.
          </p>
        </div>
      </footer>
    </div>
  );
}
