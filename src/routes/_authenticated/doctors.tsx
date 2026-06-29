import { createFileRoute } from "@tanstack/react-router";
import { Stethoscope } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/doctors")({
  head: () => ({ meta: [{ title: "Doctors — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Doctors"
      description="Manage doctors, schedules and availability."
      icon={Stethoscope}
      features={["Schedules", "Leave", "Slots", "Prescriptions", ]}
    />
  );
}
