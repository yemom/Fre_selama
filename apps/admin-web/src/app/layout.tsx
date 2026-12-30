import type { Metadata } from "next";
import { Inter, Noto_Sans_Ethiopic, Noto_Serif_Ethiopic } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter" });
const notoEthiopic = Noto_Sans_Ethiopic({
  subsets: ["ethiopic"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-noto-ethiopic",
});
const notoSerifEthiopic = Noto_Serif_Ethiopic({
  subsets: ["ethiopic"],
  weight: ["500", "700"],
  variable: "--font-noto-serif-ethiopic",
});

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
    <html
      lang="en"
      className={`${inter.variable} ${notoEthiopic.variable} ${notoSerifEthiopic.variable}`}
    >
      <body className="antialiased">{children}</body>
    </html>
  );
}


