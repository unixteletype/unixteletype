export const dynamic = "force-dynamic";
export function GET() {
  return Response.json(
    { status: "ok", site: "unixteletype.xyz" },
    { headers: { "Cache-Control": "no-store" } },
  );
}
