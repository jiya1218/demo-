import { createFileRoute } from "@tanstack/react-router";
import { ClipboardList } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/staff")({
  head: () => ({ meta: [{ title: "Staff — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Staff"
      description="Employees, attendance, shifts and payroll."
      icon={ClipboardList}
      features={["Employees", "Attendance", "Shifts", "Payslips", ]}
    />
  );
}
