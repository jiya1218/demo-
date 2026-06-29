import { HeartPulse } from "lucide-react";
import { cn } from "@/lib/utils";

export function Logo({
  className,
  showText = true,
  size = "md",
}: {
  className?: string;
  showText?: boolean;
  size?: "sm" | "md" | "lg";
}) {
  const box =
    size === "lg" ? "h-11 w-11" : size === "sm" ? "h-8 w-8" : "h-9 w-9";
  const icon = size === "lg" ? "h-6 w-6" : size === "sm" ? "h-4 w-4" : "h-5 w-5";
  const text =
    size === "lg" ? "text-2xl" : size === "sm" ? "text-base" : "text-lg";

  return (
    <div className={cn("flex items-center gap-2.5", className)}>
      <div
        className={cn(
          "grid place-items-center rounded-xl bg-gradient-brand text-primary-foreground shadow-elevated",
          box,
        )}
      >
        <HeartPulse className={icon} />
      </div>
      {showText && (
        <div className="leading-none">
          <span className={cn("font-display font-bold tracking-tight", text)}>
            MediCare
          </span>
          <span className="ml-1 font-display text-xs font-semibold text-muted-foreground">
            HMS
          </span>
        </div>
      )}
    </div>
  );
}
