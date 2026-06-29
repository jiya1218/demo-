import { createFileRoute } from "@tanstack/react-router";
import { Syringe } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/nursing")({
  head: () => ({ meta: [{ title: "Nursing — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Nursing"
      description="Patient assignment, vitals and shift reports."
      icon={Syringe}
      features={["Vitals", "Medicine Admin", "Daily Notes", "Shifts", ]}
    />
  );
}
