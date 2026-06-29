import { createFileRoute } from "@tanstack/react-router";
import { Ambulance } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/emergency")({
  head: () => ({ meta: [{ title: "Emergency — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Emergency"
      description="Emergency registration and triage tracking."
      icon={Ambulance}
      features={["Triage", "Critical Level", "Assignment", "Admission", ]}
    />
  );
}
