import { createFileRoute } from "@tanstack/react-router";
import { Wallet } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/accounts")({
  head: () => ({ meta: [{ title: "Accounts — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Accounts"
      description="Income, expenses, payroll and P&L."
      icon={Wallet}
      features={["Income", "Expenses", "Payroll", "Reports", ]}
    />
  );
}
