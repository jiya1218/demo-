import { type LucideIcon, Hammer } from "lucide-react";
import { PageHeader } from "@/components/layout/PageHeader";
import { Card, CardContent } from "@/components/ui/card";

export function ModulePlaceholder({
  title,
  description,
  icon: Icon,
  features,
}: {
  title: string;
  description: string;
  icon: LucideIcon;
  features?: string[];
}) {
  return (
    <div className="mx-auto max-w-5xl space-y-6">
      <PageHeader title={title} description={description} icon={Icon} />
      <Card className="border-dashed">
        <CardContent className="flex flex-col items-center gap-4 py-14 text-center">
          <div className="grid h-14 w-14 place-items-center rounded-2xl bg-accent text-primary">
            <Hammer className="h-6 w-6" />
          </div>
          <div>
            <h3 className="font-display text-lg font-semibold">Module coming soon</h3>
            <p className="mx-auto mt-1 max-w-md text-sm text-muted-foreground">
              The {title} module is part of the phased rollout. The foundation,
              navigation and access control are ready — functionality lands next.
            </p>
          </div>
          {features && features.length > 0 && (
            <div className="mt-2 flex flex-wrap justify-center gap-2">
              {features.map((f) => (
                <span
                  key={f}
                  className="rounded-full border border-border bg-card px-3 py-1 text-xs font-medium text-muted-foreground"
                >
                  {f}
                </span>
              ))}
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
