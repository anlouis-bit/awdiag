import { NextRequest, NextResponse } from "next/server";
import Stripe from "stripe";

export async function POST(_req: NextRequest) {
  try {
    const stripe = new Stripe(process.env.STRIPE_SECRET_KEY!, { apiVersion: "2023-10-16" });
    // In real app, look up the Stripe customer ID for the logged-in user.
    // For demo, create a temp customer to enter portal in test mode.
    const customer = await stripe.customers.create({});
    const portal = await stripe.billingPortal.sessions.create({
      customer: customer.id,
      return_url: process.env.STRIPE_PORTAL_RETURN_URL || "http://localhost:3000/account",
    });
    return NextResponse.redirect(portal.url, { status: 303 });
  } catch (e:any) {
    return NextResponse.json({ error: e.message }, { status: 400 });
  }
}