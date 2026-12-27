import './globals.css';
export const metadata = {
  title: 'unixteletype.xyz',
  metadataBase: new URL('https://www.unixteletype.xyz/'),
  alternates: { canonical: '/' },
};
export default function RootLayout({ children }) {
  return <html lang="en"><body>{children}</body></html>;
}
