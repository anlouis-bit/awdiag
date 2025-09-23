import Link from "next/link";
import Card from "@/components/Card";

export default function FAQPage() {
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold tracking-tight">Frequently Asked Questions</h1>
        <p className="mt-1 text-sm text-slate-600">Answers to common questions about AutoWriter.</p>
      </div>

      <Card title="Access & Accounts">
        <div className="space-y-3 text-sm text-slate-700">
          <div>
            <div className="font-medium">How do I start writing?</div>
            <p>Go to <Link className="underline" href="/app/autowriter">AutoWriter</Link>, fill the brief, and click “Send to n8n”. See the <Link className="underline" href="/support/guide">User Guide</Link> for step-by-step instructions.</p>
          </div>
          <div>
            <div className="font-medium">Where do I manage my plan and invoices?</div>
            <p>Visit <Link className="underline" href="/account">Account</Link> to update plan, payment method, and download invoices.</p>
          </div>
        </div>
      </Card>

      <Card title="Writing & Quality">
        <div className="space-y-3 text-sm text-slate-700">
          <div>
            <div className="font-medium">How do I improve output quality?</div>
            <ul className="list-disc pl-6">
              <li>Be specific with audience and goal/CTA.</li>
              <li>Add examples, quotes, or links in Sources.</li>
              <li>Describe brand voice and list phrases to avoid.</li>
            </ul>
          </div>
          <div>
            <div className="font-medium">Can I use my own title?</div>
            <p>Yes. Switch title mode to “Use my title” and enter it in the field provided.</p>
          </div>
        </div>
      </Card>

      <Card title="Tokens & Billing">
        <div className="space-y-3 text-sm text-slate-700">
          <div>
            <div className="font-medium">How do tokens map to words?</div>
            <p>It varies by language and formatting. As a rough guide, ~1.35 tokens ≈ 1 word.</p>
          </div>
          <div>
            <div className="font-medium">Where can I buy more tokens?</div>
            <p>Go to <Link className="underline" href="/pricing?buy=tokens">Buy Tokens</Link> to purchase top-ups.</p>
          </div>
        </div>
      </Card>

      <Card title="Data & Privacy">
        <div className="space-y-3 text-sm text-slate-700">
          <div>
            <div className="font-medium">Who owns the content?</div>
            <p>You do. We don’t sell your data. Avoid pasting secrets or PII into prompts.</p>
          </div>
          <div>
            <div className="font-medium">Where can I read the policy?</div>
            <p>See <Link className="underline" href="/support">Support</Link> for data and support policies.</p>
          </div>
        </div>
      </Card>

      <div className="text-sm">
        <Link className="underline" href="/support">← Back to Support</Link>
      </div>
    </div>
  );
}


