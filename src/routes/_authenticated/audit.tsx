import { createFileRoute } from "@tanstack/react-router";
import { ShieldCheck } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/audit")({
  head: () => ({ meta: [{ title: "Audit Log — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Audit Log"
      description="Login history and record change tracking."
      icon={ShieldCheck}
      features={["Logins", "Activity", "Updates", "Deletions", ]}
    />
  );
}
