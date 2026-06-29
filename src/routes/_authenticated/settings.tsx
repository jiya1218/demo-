import { createFileRoute } from "@tanstack/react-router";
import { Settings as SettingsIcon, Moon, Sun, Building2, Bell, Shield, Palette } from "lucide-react";
import { useTheme } from "@/hooks/use-theme";
import { useAuth } from "@/hooks/use-auth";
import { PageHeader } from "@/components/layout/PageHeader";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Switch } from "@/components/ui/switch";
import { Label } from "@/components/ui/label";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";

export const Route = createFileRoute("/_authenticated/settings")({
  head: () => ({ meta: [{ title: "Settings — MediCare HMS" }] }),
  component: SettingsPage,
});

function SettingsPage() {
  const { theme, toggleTheme } = useTheme();
  const { isAdmin } = useAuth();

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <PageHeader title="Settings" description="Configure your workspace preferences." icon={SettingsIcon} />

      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Palette className="h-4 w-4" /> Appearance
          </CardTitle>
          <CardDescription>Choose how MediCare HMS looks for you.</CardDescription>
        </CardHeader>
        <CardContent>
          <div className="flex items-center justify-between rounded-lg border border-border p-4">
            <div className="flex items-center gap-3">
              {theme === "dark" ? <Moon className="h-5 w-5" /> : <Sun className="h-5 w-5" />}
              <div>
                <p className="font-medium">Dark mode</p>
                <p className="text-sm text-muted-foreground">Toggle between light and dark themes.</p>
              </div>
            </div>
            <Switch checked={theme === "dark"} onCheckedChange={toggleTheme} />
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Bell className="h-4 w-4" /> Notifications
          </CardTitle>
          <CardDescription>Control which alerts you receive.</CardDescription>
        </CardHeader>
        <CardContent className="space-y-3">
          {[
            "Appointment reminders",
            "Bill due alerts",
            "Low stock & expiry alerts",
            "Lab report ready",
          ].map((n, i) => (
            <div key={n} className="flex items-center justify-between rounded-lg border border-border p-3">
              <Label className="font-normal">{n}</Label>
              <Switch defaultChecked={i < 3} />
            </div>
          ))}
        </CardContent>
      </Card>

      {isAdmin && (
        <Card>
          <CardHeader>
            <div className="flex items-center justify-between">
              <div>
                <CardTitle className="flex items-center gap-2">
                  <Building2 className="h-4 w-4" /> Hospital profile
                </CardTitle>
                <CardDescription>Organisation details used on invoices and reports.</CardDescription>
              </div>
              <Badge variant="outline" className="gap-1">
                <Shield className="h-3 w-3" /> Admin
              </Badge>
            </div>
          </CardHeader>
          <CardContent className="space-y-4">
            <div className="grid gap-4 sm:grid-cols-2">
              <div className="space-y-1.5">
                <Label>Hospital name</Label>
                <Input defaultValue="MediCare General Hospital" />
              </div>
              <div className="space-y-1.5">
                <Label>Contact number</Label>
                <Input defaultValue="+91 80000 00000" />
              </div>
              <div className="space-y-1.5">
                <Label>GST number</Label>
                <Input placeholder="22AAAAA0000A1Z5" />
              </div>
              <div className="space-y-1.5">
                <Label>Default consultation fee</Label>
                <Input defaultValue="₹500" />
              </div>
            </div>
            <div className="flex justify-end">
              <Button>Save hospital profile</Button>
            </div>
          </CardContent>
        </Card>
      )}
    </div>
  );
}
