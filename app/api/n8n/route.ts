// app/api/n8n/route.ts
import { NextResponse } from 'next/server';

// Use the secret (server-only) or keep using your current public URL — either works here.
// Prefer a server-only env like N8N_WEBHOOK_URL if you have it.
const N8N_URL =
  process.env.N8N_WEBHOOK_URL ||
  process.env.NEXT_PUBLIC_N8N_WEBHOOK_URL!; // keep fallback to your existing var

export const runtime = 'nodejs'; // ensure edge/runtime quirks don’t block fetch

export async function POST(req: Request) {
  try {
    if (!N8N_URL) {
      return NextResponse.json({ error: 'N8N webhook URL not configured' }, { status: 500 });
    }

    const body = await req.text(); // forward exactly what client sends
    const res = await fetch(N8N_URL, {
      method: 'POST',
      headers: {
        'content-type': req.headers.get('content-type') || 'application/json',
      },
      body,
      // If your n8n needs auth headers, add them here.
      // headers: { Authorization: `Bearer ${process.env.N8N_TOKEN}` , ...}
    });

    const text = await res.text();
    return new NextResponse(text, {
      status: res.status,
      headers: { 'content-type': res.headers.get('content-type') || 'text/plain' },
    });
  } catch (err: any) {
    console.error('n8n proxy error:', err);
    return NextResponse.json({ error: 'Proxy to n8n failed', detail: String(err) }, { status: 502 });
  }
}
