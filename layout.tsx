import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Belazzoug Education & Services",
  description: "Education, international exams, study abroad and digital services.",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="ar" dir="rtl"><body>{children}</body></html>;
}
