import { createFileRoute } from "@tanstack/react-router";
import { FileBarChart } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/reports")({
  head: () => ({ meta: [{ title: "Reports — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Reports"
      description="Operational and financial reporting."
      icon={FileBarChart}
      features={["Daily", "Monthly", "Revenue", "Export", ]}
    />
  );
}
