import { createFileRoute } from "@tanstack/react-router";
import { Users } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/patients")({
  head: () => ({ meta: [{ title: "Patients — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Patients"
      description="Register, search and manage patient records."
      icon={Users}
      features={["Registration", "Medical History", "Documents", "Patient Card", ]}
    />
  );
}
