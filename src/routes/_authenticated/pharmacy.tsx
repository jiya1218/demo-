import { createFileRoute } from "@tanstack/react-router";
import { Pill } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/pharmacy")({
  head: () => ({ meta: [{ title: "Pharmacy — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Pharmacy"
      description="Medicine inventory, sales and alerts."
      icon={Pill}
      features={["Inventory", "Sales", "Low Stock", "Expiry Alerts", ]}
    />
  );
}
