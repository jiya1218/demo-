import {
  LayoutDashboard,
  Users,
  Stethoscope,
  CalendarClock,
  Building2,
  Pill,
  FlaskConical,
  BedDouble,
  Receipt,
  UserCog,
  FileBarChart,
  Settings,
  Syringe,
  ScanLine,
  Ambulance,
  ClipboardList,
  Boxes,
  Wallet,
  ShieldCheck,
  type LucideIcon,
} from "lucide-react";

export type AppRole =
  | "super_admin"
  | "hospital_admin"
  | "doctor"
  | "receptionist"
  | "nurse"
  | "pharmacist"
  | "lab_technician"
  | "accountant"
  | "patient";

export const ROLE_LABELS: Record<AppRole, string> = {
  super_admin: "Super Admin",
  hospital_admin: "Hospital Admin",
  doctor: "Doctor",
  receptionist: "Receptionist",
  nurse: "Nurse",
  pharmacist: "Pharmacist",
  lab_technician: "Lab Technician",
  accountant: "Accountant",
  patient: "Patient",
};

export const ALL_ROLES: AppRole[] = [
  "super_admin",
  "hospital_admin",
  "doctor",
  "receptionist",
  "nurse",
  "pharmacist",
  "lab_technician",
  "accountant",
  "patient",
];

/** Roles considered administrators (full management access). */
export const ADMIN_ROLES: AppRole[] = ["super_admin", "hospital_admin"];

export function roleLabel(role: AppRole | string): string {
  return ROLE_LABELS[role as AppRole] ?? role;
}

/** Badge color token per role (used with the `tone` Badge variant). */
export const ROLE_TONE: Record<AppRole, string> = {
  super_admin: "bg-primary/10 text-primary",
  hospital_admin: "bg-info/10 text-info",
  doctor: "bg-teal/10 text-teal",
  receptionist: "bg-accent text-accent-foreground",
  nurse: "bg-success/10 text-success",
  pharmacist: "bg-warning/15 text-warning",
  lab_technician: "bg-chart-5/10 text-chart-5",
  accountant: "bg-muted text-muted-foreground",
  patient: "bg-secondary text-secondary-foreground",
};

export interface NavItem {
  label: string;
  to: string;
  icon: LucideIcon;
  roles: AppRole[];
  /** Whether this module is fully built (true) or a placeholder (false). */
  ready: boolean;
}

export interface NavSection {
  title: string;
  items: NavItem[];
}

const everyone = ALL_ROLES;

/** Master navigation. The sidebar filters items by the signed-in user's roles. */
export const NAV_SECTIONS: NavSection[] = [
  {
    title: "Overview",
    items: [
      { label: "Dashboard", to: "/dashboard", icon: LayoutDashboard, roles: everyone, ready: true },
    ],
  },
  {
    title: "Clinical",
    items: [
      { label: "Patients", to: "/patients", icon: Users, roles: ["super_admin", "hospital_admin", "doctor", "receptionist", "nurse"], ready: false },
      { label: "Doctors", to: "/doctors", icon: Stethoscope, roles: ["super_admin", "hospital_admin", "receptionist"], ready: false },
      { label: "Appointments", to: "/appointments", icon: CalendarClock, roles: ["super_admin", "hospital_admin", "doctor", "receptionist", "patient"], ready: false },
      { label: "Departments", to: "/departments", icon: Building2, roles: ["super_admin", "hospital_admin"], ready: false },
      { label: "IPD / Beds", to: "/beds", icon: BedDouble, roles: ["super_admin", "hospital_admin", "nurse", "doctor"], ready: false },
      { label: "Nursing", to: "/nursing", icon: Syringe, roles: ["super_admin", "hospital_admin", "nurse"], ready: false },
      { label: "Emergency", to: "/emergency", icon: Ambulance, roles: ["super_admin", "hospital_admin", "doctor", "nurse", "receptionist"], ready: false },
    ],
  },
  {
    title: "Diagnostics & Pharmacy",
    items: [
      { label: "Pharmacy", to: "/pharmacy", icon: Pill, roles: ["super_admin", "hospital_admin", "pharmacist"], ready: false },
      { label: "Laboratory", to: "/laboratory", icon: FlaskConical, roles: ["super_admin", "hospital_admin", "lab_technician", "doctor"], ready: false },
      { label: "Radiology", to: "/radiology", icon: ScanLine, roles: ["super_admin", "hospital_admin", "lab_technician", "doctor"], ready: false },
    ],
  },
  {
    title: "Finance & Admin",
    items: [
      { label: "Billing", to: "/billing", icon: Receipt, roles: ["super_admin", "hospital_admin", "accountant", "receptionist"], ready: false },
      { label: "Accounts", to: "/accounts", icon: Wallet, roles: ["super_admin", "hospital_admin", "accountant"], ready: false },
      { label: "Inventory", to: "/inventory", icon: Boxes, roles: ["super_admin", "hospital_admin", "pharmacist"], ready: false },
      { label: "Staff", to: "/staff", icon: ClipboardList, roles: ["super_admin", "hospital_admin", "accountant"], ready: false },
      { label: "Reports", to: "/reports", icon: FileBarChart, roles: ["super_admin", "hospital_admin", "accountant"], ready: false },
    ],
  },
  {
    title: "System",
    items: [
      { label: "User Management", to: "/users", icon: UserCog, roles: ADMIN_ROLES, ready: true },
      { label: "Audit Log", to: "/audit", icon: ShieldCheck, roles: ["super_admin"], ready: false },
      { label: "Settings", to: "/settings", icon: Settings, roles: everyone, ready: true },
    ],
  },
];

export function navForRoles(roles: AppRole[]): NavSection[] {
  const set = new Set(roles);
  return NAV_SECTIONS.map((section) => ({
    ...section,
    items: section.items.filter((item) => item.roles.some((r) => set.has(r))),
  })).filter((section) => section.items.length > 0);
}

export function canAccessPath(path: string, roles: AppRole[]): boolean {
  const set = new Set(roles);
  for (const section of NAV_SECTIONS) {
    for (const item of section.items) {
      if (item.to === path) return item.roles.some((r) => set.has(r));
    }
  }
  // Unlisted paths (e.g. /profile) are allowed for any signed-in user.
  return true;
}
