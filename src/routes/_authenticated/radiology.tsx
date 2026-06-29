import { createFileRoute } from "@tanstack/react-router";
import { ScanLine } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/radiology")({
  head: () => ({ meta: [{ title: "Radiology — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Radiology"
      description="X-Ray, MRI, CT and ultrasound reports."
      icon={ScanLine}
      features={["X-Ray", "MRI", "CT Scan", "Ultrasound", ]}
    />
  );
}
