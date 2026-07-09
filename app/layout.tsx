import type { Metadata } from "next";
import { Source_Serif_4, Special_Elite } from "next/font/google";
import "./globals.css";

const sourceSerif = Source_Serif_4({
  variable: "--font-source-serif",
  subsets: ["latin"],
  weight: ["500", "600", "700"],
});

const specialElite = Special_Elite({
  variable: "--font-special-elite",
  subsets: ["latin"],
  weight: ["400"],
});

export const metadata: Metadata = {
  title: "estoff — kunnskap om mat og tilsetningsstoffer",
  description:
    "Faktabasert oversikt over omdiskuterte tilsetningsstoffer og matspørsmål: biologisk nedbrytning, hvor stoffene ellers finnes, hvor mye som skal til, og referanser til forskning.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="nb"
      className={`${sourceSerif.variable} ${specialElite.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col">{children}</body>
    </html>
  );
}
