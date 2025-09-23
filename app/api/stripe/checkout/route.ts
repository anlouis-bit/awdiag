import { NextRequest, NextResponse } from "next/server";
import Stripe from "stripe";

export async function POST(req: NextRequest) {
  try {
    const stripe = new Stripe(process.env.STRIPE_SECRET_KEY!, { apiVersion: "2023-10-16" });
    const form = await req.formData();
    const plan = String(form.get("plan") || "");

    const priceMap: Record<string, { mode: "subscription" | "payment"; price: string }> = {
      launch: { mode: "subscription", price: process.env.STRIPE_PRICE_ID_LAUNCH! },
      grow: { mode: "subscription", price: process.env.STRIPE_PRICE_ID_GROW! },
      dominate: { mode: "subscription", price: process.env.STRIPE_PRICE_ID_DOMINATE! },
      topup_10k: { mode: "payment", price: process.env.STRIPE_PRICE_ID_TOPUP_10K! },
    };

    if (!plan || !priceMap[plan]?.price) {
      throw new Error("Invalid plan selection");
    }

    const entry = priceMap[plan];

    const session = await stripe.checkout.sessions.create({
      mode: entry.mode,
      line_items: [{ price: entry.price, quantity: 1 }],
      success_url: process.env.STRIPE_PORTAL_RETURN_URL || "http://localhost:3000/account",
      cancel_url: process.env.STRIPE_PORTAL_RETURN_URL || "http://localhost:3000/account",
    });
    return NextResponse.redirect(session.url!, { status: 303 });
  } catch (e:any) {
    return NextResponse.json({ error: e.message }, { status: 400 });
  }
}