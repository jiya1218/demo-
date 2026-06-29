import { createFileRoute } from "@tanstack/react-router";
import { FlaskConical } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/laboratory")({
  head: () => ({ meta: [{ title: "Laboratory — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Laboratory"
      description="Test requests, samples and reports."
      icon={FlaskConical}
      features={["Test Catalog", "Samples", "Reports", "PDF Export", ]}
    />
  );
}
