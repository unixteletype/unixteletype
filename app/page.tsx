import type { Metadata } from "next";
export const metadata: Metadata = {
  title: "unixteletype.xyz",
  metadataBase: new URL("https://www.unixteletype.xyz/"),
  alternates: { canonical: "/" },
};

export default function Home() {
  return (
    <main>
      <h1>unixteletype.xyz</h1>
      <p>Something new is coming soon.</p>
    </main>
  );
}
