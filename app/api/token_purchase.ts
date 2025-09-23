// pages/api/tokens/purchase.ts
import { NextApiRequest, NextApiResponse } from 'next';
import Stripe from 'stripe';

const stripe = new Stripe(process.env.STRIPE_SECRET_KEY!, {
  apiVersion: '2023-10-16',
});

interface TokenPackage {
  tokens: number;
  price: number;
  name: string;
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  if (req.method !== 'POST') {
    return res.status(405).json({ error: 'Method not allowed' });
  }

  try {
    const { tokens, userTier, userId, successUrl, cancelUrl } = req.body;

    // Validate input
    if (!tokens || !userTier || !userId) {
      return res.status(400).json({ error: 'Missing required fields' });
    }

    // Get token package details with tier-specific pricing
    const tokenPackage = getTokenPackage(tokens, userTier);
    
    if (!tokenPackage) {
      return res.status(400).json({ error: 'Invalid token package' });
    }

    // Create Stripe checkout session
    const session = await stripe.checkout.sessions.create({
      payment_method_types: ['card'],
      line_items: [
        {
          price_data: {
            currency: 'usd',
            product_data: {
              name: `${tokenPackage.tokens.toLocaleString()} AutoWriter Tokens`,
              description: `Approximately ${Math.floor(tokenPackage.tokens * 0.75).toLocaleString()} words of content generation`,
              images: ['https://your-domain.com/token-icon.png'], // Add your token icon
            },
            unit_amount: Math.round(tokenPackage.price * 100), // Convert to cents
          },
          quantity: 1,
        },
      ],
      mode: 'payment',
      success_url: successUrl || `${process.env.NEXT_PUBLIC_BASE_URL}/tokens/success?session_id={CHECKOUT_SESSION_ID}`,
      cancel_url: cancelUrl || `${process.env.NEXT_PUBLIC_BASE_URL}/tokens`,
      metadata: {
        userId,
        tokens: tokens.toString(),
        userTier,
        type: 'token_purchase'
      },
      customer_email: req.body.email, // If you have user email
    });

    res.status(200).json({ 
      sessionId: session.id,
      url: session.url 
    });

  } catch (error) {
    console.error('Token purchase error:', error);
    res.status(500).json({ 
      error: 'Failed to create checkout session',
      details: error instanceof Error ? error.message : 'Unknown error'
    });
  }
}

function getTokenPackage(tokens: number, userTier: string): TokenPackage | null {
  const packages: Record<number, { base: number, grow: number, dominate: number }> = {
    10000: { base: 9.99, grow: 7.99, dominate: 5.99 },
    30000: { base: 24.99, grow: 19.99, dominate: 14.99 },
    60000: { base: 44.99, grow: 34.99, dominate: 24.99 }
  };

  const packagePricing = packages[tokens];
  if (!packagePricing) return null;

  let price: number;
  switch (userTier.toLowerCase()) {
    case 'grow':
      price = packagePricing.grow;
      break;
    case 'dominate':
      price = packagePricing.dominate;
      break;
    default:
      price = packagePricing.base;
  }

  return {
    tokens,
    price,
    name: `${tokens.toLocaleString()} Tokens`
  };
}

// Webhook handler for successful payments
// pages/api/webhooks/stripe.ts
export async function handleStripeWebhook(req: NextApiRequest, res: NextApiResponse) {
  const sig = req.headers['stripe-signature'] as string;
  const endpointSecret = process.env.STRIPE_WEBHOOK_SECRET!;

  let event: Stripe.Event;

  try {
    event = stripe.webhooks.constructEvent(req.body, sig, endpointSecret);
  } catch (err) {
    console.error('Webhook signature verification failed:', err);
    return res.status(400).send('Webhook signature verification failed');
  }

  if (event.type === 'checkout.session.completed') {
    const session = event.data.object as Stripe.Checkout.Session;
    
    // Extract metadata
    const { userId, tokens, userTier } = session.metadata!;
    
    try {
      // Add tokens to user account (implement when Supabase is ready)
      await addTokensToUser(userId, parseInt(tokens));
      
      // Send confirmation email (optional)
      await sendPurchaseConfirmation(userId, parseInt(tokens), session.amount_total! / 100);
      
      console.log(`Successfully added ${tokens} tokens to user ${userId}`);
    } catch (error) {
      console.error('Failed to process token purchase:', error);
      // You might want to implement retry logic or manual processing
    }
  }

  res.status(200).json({ received: true });
}

// Helper functions for when Supabase is ready
async function addTokensToUser(userId: string, tokens: number) {
  // This will be implemented when your Supabase structure is ready
  console.log(`Adding ${tokens} tokens to user ${userId}`);
  
  // Future implementation:
  /*
  const { updateTokenBalance } = await import('./balance');
  await updateTokenBalance(userId, tokens, 'purchase', `Purchased ${tokens.toLocaleString()} tokens`);
  */
}

async function sendPurchaseConfirmation(userId: string, tokens: number, amount: number) {
  // Optional: Send confirmation email
  console.log(`Sending confirmation for ${tokens} tokens purchase ($${amount}) to user ${userId}`);
  
  // You can integrate with your email service here
}

