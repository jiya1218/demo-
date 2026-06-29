import { createFileRoute } from "@tanstack/react-router";
import { BedDouble } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/beds")({
  head: () => ({ meta: [{ title: "IPD / Beds — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="IPD / Beds"
      description="Admissions, wards and bed allocation."
      icon={BedDouble}
      features={["Wards", "Bed Allocation", "Transfers", "Occupancy", ]}
    />
  );
}
