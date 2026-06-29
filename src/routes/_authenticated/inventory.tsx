import { createFileRoute } from "@tanstack/react-router";
import { Boxes } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/inventory")({
  head: () => ({ meta: [{ title: "Inventory — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Inventory"
      description="Equipment, consumables, assets and suppliers."
      icon={Boxes}
      features={["Equipment", "Consumables", "Suppliers", "Alerts", ]}
    />
  );
}
