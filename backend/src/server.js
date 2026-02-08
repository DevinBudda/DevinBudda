import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import Stripe from "stripe";

dotenv.config();

const app = express();
const port = process.env.PORT || 4000;

app.use(cors());

const stripeSecretKey = process.env.STRIPE_SECRET_KEY;
const stripe = stripeSecretKey ? new Stripe(stripeSecretKey) : null;

const plans = [
  {
    id: "free",
    name: "Free",
    priceMonthly: 0,
    description: "Basic access with limited locations and speed."
  },
  {
    id: "pro-monthly",
    name: "Pro Monthly",
    priceMonthly: 9.99,
    description: "Unlimited bandwidth with premium locations."
  },
  {
    id: "pro-yearly",
    name: "Pro Yearly",
    priceMonthly: 5.99,
    description: "Best value for annual billing."
  }
];

app.post(
  "/webhooks/stripe",
  express.raw({ type: "application/json" }),
  (req, res) => {
    const signature = req.headers["stripe-signature"];

    if (!stripe || !process.env.STRIPE_WEBHOOK_SECRET) {
      return res.status(200).json({ received: true, mode: "mock" });
    }

    try {
      stripe.webhooks.constructEvent(
        req.body,
        signature,
        process.env.STRIPE_WEBHOOK_SECRET
      );
      return res.json({ received: true });
    } catch (error) {
      return res.status(400).json({ error: `Webhook Error: ${error.message}` });
    }
  }
);

app.use(express.json());

app.get("/health", (_req, res) => {
  res.json({ status: "ok", timestamp: new Date().toISOString() });
});

app.get("/plans", (_req, res) => {
  res.json({ plans });
});

app.post("/payments/intent", async (req, res) => {
  const { planId, currency = "usd" } = req.body;
  const plan = plans.find((item) => item.id === planId);

  if (!plan) {
    return res.status(400).json({ error: "Unknown plan" });
  }

  if (!stripe) {
    return res.json({
      mode: "mock",
      clientSecret: "mock_client_secret",
      amount: Math.round(plan.priceMonthly * 100),
      currency
    });
  }

  try {
    const paymentIntent = await stripe.paymentIntents.create({
      amount: Math.round(plan.priceMonthly * 100),
      currency,
      automatic_payment_methods: { enabled: true },
      metadata: { planId }
    });

    return res.json({
      mode: "stripe",
      clientSecret: paymentIntent.client_secret,
      amount: paymentIntent.amount,
      currency: paymentIntent.currency
    });
  } catch (error) {
    return res.status(500).json({ error: error.message });
  }
});

app.post("/subscriptions", (req, res) => {
  const { userId, planId } = req.body;

  if (!userId || !planId) {
    return res.status(400).json({ error: "userId and planId required" });
  }

  return res.json({
    id: `sub_${Math.random().toString(36).slice(2)}`,
    status: "active",
    userId,
    planId,
    createdAt: new Date().toISOString()
  });
});

app.listen(port, () => {
  // eslint-disable-next-line no-console
  console.log(`VPN backend running on port ${port}`);
});
