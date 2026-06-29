import { createFileRoute } from "@tanstack/react-router";
import {
  CalendarClock, BedDouble, Users, Stethoscope, IndianRupee, Receipt,
  Activity, FlaskConical, Pill, Ambulance, Bell, Syringe, TrendingUp,
} from "lucide-react";
import {
  Area, AreaChart, Bar, BarChart, CartesianGrid, Cell, Line, LineChart,
  Pie, PieChart, ResponsiveContainer, Tooltip, XAxis, YAxis,
} from "recharts";
import { useAuth } from "@/hooks/use-auth";
import { roleLabel } from "@/lib/roles";
import { PageHeader } from "@/components/layout/PageHeader";
import { StatCard } from "@/components/dashboard/StatCard";
import { Card, CardContent, CardHeader, CardTitle, CardDescription } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";

export const Route = createFileRoute("/_authenticated/dashboard")({
  head: () => ({ meta: [{ title: "Dashboard — MediCare HMS" }] }),
  component: DashboardPage,
});

const revenueData = [
  { m: "Jan", revenue: 420, expense: 280 },
  { m: "Feb", revenue: 510, expense: 300 },
  { m: "Mar", revenue: 480, expense: 320 },
  { m: "Apr", revenue: 610, expense: 360 },
  { m: "May", revenue: 590, expense: 350 },
  { m: "Jun", revenue: 720, expense: 410 },
  { m: "Jul", revenue: 810, expense: 450 },
];

const patientGrowth = [
  { m: "Jan", p: 240 }, { m: "Feb", p: 300 }, { m: "Mar", p: 320 },
  { m: "Apr", p: 410 }, { m: "May", p: 480 }, { m: "Jun", p: 560 }, { m: "Jul", p: 640 },
];

const appointmentStats = [
  { d: "Mon", completed: 32, cancelled: 4 },
  { d: "Tue", completed: 41, cancelled: 6 },
  { d: "Wed", completed: 38, cancelled: 3 },
  { d: "Thu", completed: 50, cancelled: 5 },
  { d: "Fri", completed: 47, cancelled: 7 },
  { d: "Sat", completed: 55, cancelled: 4 },
];

const deptData = [
  { name: "Cardiology", value: 28, color: "var(--chart-1)" },
  { name: "Orthopedics", value: 22, color: "var(--chart-2)" },
  { name: "Pediatrics", value: 18, color: "var(--chart-3)" },
  { name: "Neurology", value: 16, color: "var(--chart-4)" },
  { name: "General", value: 16, color: "var(--chart-5)" },
];

const activities = [
  { icon: Users, text: "New patient registered — Anita Sharma (PT-10293)", time: "2 min ago", tone: "bg-primary/10 text-primary" },
  { icon: CalendarClock, text: "Appointment confirmed with Dr. Mehta", time: "18 min ago", tone: "bg-info/10 text-info" },
  { icon: Receipt, text: "Invoice INV-4821 paid — ₹4,250", time: "41 min ago", tone: "bg-success/10 text-success" },
  { icon: FlaskConical, text: "Lab report ready — CBC for PT-10231", time: "1 hr ago", tone: "bg-chart-5/10 text-chart-5" },
  { icon: BedDouble, text: "Bed B-204 allocated in General Ward", time: "2 hr ago", tone: "bg-teal/10 text-teal" },
];

const notifications = [
  { text: "5 appointments awaiting confirmation", tone: "warning" },
  { text: "Paracetamol stock below threshold", tone: "destructive" },
  { text: "3 lab reports pending upload", tone: "info" },
];

function DashboardPage() {
  const { profile, roles } = useAuth();
  const firstName = profile?.full_name?.split(" ")[0] ?? "there";

  return (
    <div className="space-y-6">
      <PageHeader
        title={`Welcome back, ${firstName} 👋`}
        description="Here's what's happening across your hospital today."
        icon={Activity}
        actions={
          <Badge variant="secondary" className="gap-1">
            <TrendingUp className="h-3 w-3" />
            {roles.length ? roleLabel(roles[0]) : "Member"}
          </Badge>
        }
      />

      {/* Stat grid */}
      <div className="grid grid-cols-2 gap-4 lg:grid-cols-4">
        <StatCard label="Today's Appointments" value={48} icon={CalendarClock} delta={12} tone="bg-primary/10 text-primary" />
        <StatCard label="Today's Admissions" value={9} icon={BedDouble} delta={4} tone="bg-teal/10 text-teal" />
        <StatCard label="Patients Registered" value={"1,284"} icon={Users} delta={8} tone="bg-info/10 text-info" />
        <StatCard label="Doctors Available" value={26} icon={Stethoscope} delta={-2} tone="bg-success/10 text-success" />
        <StatCard label="Today's Revenue" value={"₹2.4L"} icon={IndianRupee} delta={15} tone="bg-success/10 text-success" />
        <StatCard label="Pending Bills" value={17} icon={Receipt} delta={-6} tone="bg-warning/15 text-warning" />
        <StatCard label="Occupied Beds" value={"142 / 180"} icon={BedDouble} tone="bg-chart-4/10 text-chart-4" hint="38 beds available" />
        <StatCard label="Emergency Patients" value={5} icon={Ambulance} delta={3} tone="bg-destructive/10 text-destructive" />
      </div>

      {/* Secondary stats */}
      <div className="grid grid-cols-2 gap-4 lg:grid-cols-4">
        <StatCard label="Surgeries Scheduled" value={6} icon={Activity} tone="bg-chart-2/10 text-chart-2" />
        <StatCard label="Lab Reports Pending" value={12} icon={FlaskConical} tone="bg-chart-5/10 text-chart-5" />
        <StatCard label="Pharmacy Sales" value={"₹86K"} icon={Pill} delta={9} tone="bg-warning/15 text-warning" />
        <StatCard label="Available Beds" value={38} icon={BedDouble} tone="bg-success/10 text-success" />
      </div>

      {/* Charts row 1 */}
      <div className="grid gap-4 lg:grid-cols-3">
        <Card className="lg:col-span-2">
          <CardHeader>
            <CardTitle>Monthly Revenue</CardTitle>
            <CardDescription>Revenue vs expenses (in ₹ thousands)</CardDescription>
          </CardHeader>
          <CardContent>
            <ResponsiveContainer width="100%" height={280}>
              <AreaChart data={revenueData} margin={{ left: -16, right: 8, top: 8 }}>
                <defs>
                  <linearGradient id="rev" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="var(--chart-1)" stopOpacity={0.35} />
                    <stop offset="95%" stopColor="var(--chart-1)" stopOpacity={0} />
                  </linearGradient>
                  <linearGradient id="exp" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="var(--chart-4)" stopOpacity={0.25} />
                    <stop offset="95%" stopColor="var(--chart-4)" stopOpacity={0} />
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" stroke="var(--border)" vertical={false} />
                <XAxis dataKey="m" stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <YAxis stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <Tooltip contentStyle={tooltipStyle} />
                <Area type="monotone" dataKey="revenue" stroke="var(--chart-1)" strokeWidth={2} fill="url(#rev)" />
                <Area type="monotone" dataKey="expense" stroke="var(--chart-4)" strokeWidth={2} fill="url(#exp)" />
              </AreaChart>
            </ResponsiveContainer>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Department-wise Patients</CardTitle>
            <CardDescription>Share by department</CardDescription>
          </CardHeader>
          <CardContent>
            <ResponsiveContainer width="100%" height={280}>
              <PieChart>
                <Pie data={deptData} dataKey="value" nameKey="name" innerRadius={58} outerRadius={92} paddingAngle={3}>
                  {deptData.map((d) => (
                    <Cell key={d.name} fill={d.color} />
                  ))}
                </Pie>
                <Tooltip contentStyle={tooltipStyle} />
              </PieChart>
            </ResponsiveContainer>
            <div className="mt-2 grid grid-cols-2 gap-1.5">
              {deptData.map((d) => (
                <div key={d.name} className="flex items-center gap-2 text-xs">
                  <span className="h-2.5 w-2.5 rounded-full" style={{ background: d.color }} />
                  <span className="text-muted-foreground">{d.name}</span>
                </div>
              ))}
            </div>
          </CardContent>
        </Card>
      </div>

      {/* Charts row 2 */}
      <div className="grid gap-4 lg:grid-cols-2">
        <Card>
          <CardHeader>
            <CardTitle>Patient Growth</CardTitle>
            <CardDescription>New patients per month</CardDescription>
          </CardHeader>
          <CardContent>
            <ResponsiveContainer width="100%" height={240}>
              <LineChart data={patientGrowth} margin={{ left: -16, right: 8, top: 8 }}>
                <CartesianGrid strokeDasharray="3 3" stroke="var(--border)" vertical={false} />
                <XAxis dataKey="m" stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <YAxis stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <Tooltip contentStyle={tooltipStyle} />
                <Line type="monotone" dataKey="p" stroke="var(--chart-2)" strokeWidth={2.5} dot={{ r: 3 }} />
              </LineChart>
            </ResponsiveContainer>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Appointment Statistics</CardTitle>
            <CardDescription>Completed vs cancelled this week</CardDescription>
          </CardHeader>
          <CardContent>
            <ResponsiveContainer width="100%" height={240}>
              <BarChart data={appointmentStats} margin={{ left: -16, right: 8, top: 8 }}>
                <CartesianGrid strokeDasharray="3 3" stroke="var(--border)" vertical={false} />
                <XAxis dataKey="d" stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <YAxis stroke="var(--muted-foreground)" fontSize={12} tickLine={false} axisLine={false} />
                <Tooltip contentStyle={tooltipStyle} cursor={{ fill: "var(--accent)" }} />
                <Bar dataKey="completed" fill="var(--chart-1)" radius={[4, 4, 0, 0]} />
                <Bar dataKey="cancelled" fill="var(--chart-4)" radius={[4, 4, 0, 0]} />
              </BarChart>
            </ResponsiveContainer>
          </CardContent>
        </Card>
      </div>

      {/* Activity + notifications */}
      <div className="grid gap-4 lg:grid-cols-3">
        <Card className="lg:col-span-2">
          <CardHeader>
            <CardTitle>Recent Activities</CardTitle>
            <CardDescription>Latest events across modules</CardDescription>
          </CardHeader>
          <CardContent className="space-y-1">
            {activities.map((a, i) => (
              <div key={i} className="flex items-center gap-3 rounded-lg px-2 py-2.5 transition-colors hover:bg-accent/60">
                <div className={`grid h-9 w-9 shrink-0 place-items-center rounded-lg ${a.tone}`}>
                  <a.icon className="h-4 w-4" />
                </div>
                <p className="flex-1 text-sm">{a.text}</p>
                <span className="shrink-0 text-xs text-muted-foreground">{a.time}</span>
              </div>
            ))}
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle className="flex items-center gap-2">
              <Bell className="h-4 w-4" /> Notifications
            </CardTitle>
            <CardDescription>Needs your attention</CardDescription>
          </CardHeader>
          <CardContent className="space-y-2.5">
            {notifications.map((n, i) => (
              <div key={i} className="flex items-start gap-2.5 rounded-lg border border-border p-3">
                <span
                  className={`mt-1 h-2 w-2 shrink-0 rounded-full ${
                    n.tone === "destructive" ? "bg-destructive" : n.tone === "warning" ? "bg-warning" : "bg-info"
                  }`}
                />
                <p className="text-sm">{n.text}</p>
              </div>
            ))}
            <div className="flex items-center gap-2 rounded-lg bg-accent/60 p-3 text-sm text-muted-foreground">
              <Syringe className="h-4 w-4" />
              Demo data shown — live metrics activate as modules go online.
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}

const tooltipStyle = {
  background: "var(--popover)",
  border: "1px solid var(--border)",
  borderRadius: "0.625rem",
  fontSize: "0.8rem",
  color: "var(--popover-foreground)",
} as const;
