import type { Metadata } from "next";
import "@fontsource/inter/400.css";
import "@fontsource/inter/500.css";
import "@fontsource/inter/600.css";
import "@fontsource/inter/700.css";
import "@fontsource/noto-sans-ethiopic/400.css";
import "@fontsource/noto-sans-ethiopic/500.css";
import "@fontsource/noto-sans-ethiopic/600.css";
import "@fontsource/noto-sans-ethiopic/700.css";
import "@fontsource/noto-serif-ethiopic/500.css";
import "@fontsource/noto-serif-ethiopic/700.css";
import "./globals.css";

export const metadata: Metadata = {
  title: "ፍሬ ሰላማ ሰ/ት ቤት | Fre Selama Sunday School",
  description: "Ethiopian Orthodox Tewahedo Mezmur Library Administration",
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className="antialiased">{children}</body>
    </html>
  );
}
