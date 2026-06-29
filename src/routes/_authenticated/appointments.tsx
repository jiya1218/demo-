import { createFileRoute } from "@tanstack/react-router";
import { CalendarClock } from "lucide-react";
import { ModulePlaceholder } from "@/components/modules/ModulePlaceholder";

export const Route = createFileRoute("/_authenticated/appointments")({
  head: () => ({ meta: [{ title: "Appointments — MediCare HMS" }] }),
  component: Page,
});

function Page() {
  return (
    <ModulePlaceholder
      title="Appointments"
      description="Book, reschedule and track appointments."
      icon={CalendarClock}
      features={["Booking", "Token Queue", "Reminders", "Statuses", ]}
    />
  );
}
