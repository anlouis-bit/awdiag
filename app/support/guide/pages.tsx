import Link from "next/link";
import Card from "@/components/Card";

export default function UserGuide() {
  return (
    <div className="md:grid md:grid-cols-12 md:gap-6">
      {/* Sidebar TOC (desktop) */}
      <aside className="hidden md:block md:col-span-3">
        <div className="sticky top-4 space-y-4">
          <Card title="On this page">
            <ol className="list-decimal pl-6 text-sm text-slate-700 space-y-1">
              <li><a className="underline" href="#quick-start">Quick Start</a></li>
              <li><a className="underline" href="#tour">Interface Tour</a></li>
              <li><a className="underline" href="#create">Create a Draft</a></li>
              <li><a className="underline" href="#refine">Refine & Iterate</a></li>
              <li><a className="underline" href="#prompt-payload">Prompt & Payload</a></li>
              <li><a className="underline" href="#bundles">Bundled Outputs</a></li>
              <li><a className="underline" href="#tokens">Tokens & Length</a></li>
              <li><a className="underline" href="#drafts">Saving & Downloads</a></li>
              <li><a className="underline" href="#account">Account & Billing</a></li>
              <li><a className="underline" href="#troubleshooting">Troubleshooting</a></li>
              <li><a className="underline" href="#privacy">Privacy & Data</a></li>
              <li><a className="underline" href="#support">Getting Help</a></li>
            </ol>
          </Card>
        </div>
      </aside>

      {/* Main content */}
      <div className="md:col-span-9 space-y-6">
        <div>
          <h1 className="text-2xl font-semibold tracking-tight">AutoWriter User Guide</h1>
          <p className="mt-1 text-sm text-slate-600">
            A complete guide to getting productive fast with AutoWriter—from first draft to publish.
          </p>
        </div>

        {/* Mobile TOC */}
        <div className="md:hidden">
          <Card title="On this page">
            <ol className="list-decimal pl-6 text-sm text-slate-700 space-y-1">
              <li><a className="underline" href="#quick-start">Quick Start</a></li>
              <li><a className="underline" href="#tour">Interface Tour</a></li>
              <li><a className="underline" href="#create">Create a Draft</a></li>
              <li><a className="underline" href="#refine">Refine & Iterate</a></li>
              <li><a className="underline" href="#prompt-payload">Prompt & Payload</a></li>
              <li><a className="underline" href="#bundles">Bundled Outputs</a></li>
              <li><a className="underline" href="#tokens">Tokens & Length</a></li>
              <li><a className="underline" href="#drafts">Saving & Downloads</a></li>
              <li><a className="underline" href="#account">Account & Billing</a></li>
              <li><a className="underline" href="#troubleshooting">Troubleshooting</a></li>
              <li><a className="underline" href="#privacy">Privacy & Data</a></li>
              <li><a className="underline" href="#support">Getting Help</a></li>
            </ol>
          </Card>
        </div>

        <Card title="Quick Start" right={<span id="quick-start" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ol className="list-decimal pl-6 space-y-2">
            <li>Open <Link className="underline" href="/app/autowriter">AutoWriter</Link>.</li>
            <li>Select content type and title mode (AI-generated or your own).</li>
            <li>Fill the Brief: topic, audience, goal/CTA, tone, reading level, length, sources, notes.</li>
            <li>Click “Send to n8n” to run your configured workflow.</li>
            <li>Review the result, iterate, then save and download from <Link className="underline" href="/downloads">Downloads</Link>.</li>
          </ol>
          <p>Use the Prompt Preview and Payload JSON cards to verify exactly what is being sent.</p>
        </div>
      </Card>

        <Card title="Interface Tour" right={<span id="tour" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ol className="list-decimal pl-6 space-y-2">
            <li><span className="font-medium">Header actions:</span> Add bundles, then click “Send to n8n”.</li>
            <li><span className="font-medium">Content Type:</span> Choose Blog post or Newsletter and title mode.</li>
            <li><span className="font-medium">Brief:</span> Provide topic, audience, goal, tone, reading level, length, sources, brand voice, avoid list, notes, and tags.</li>
            <li><span className="font-medium">Previews (right panel):</span> Prompt Preview, Payload JSON, and Length & Tokens.</li>
            <li><span className="font-medium">Workflow response:</span> Shows result or errors from your n8n webhook.</li>
          </ol>
        </div>
      </Card>

      <Card title="Create a Draft (Step-by-step)" right={<span id="create" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ol className="list-decimal pl-6 space-y-2">
            <li><span className="font-medium">Choose type:</span> Blog post or Newsletter. Newsletter supports preview text for email.</li>
            <li><span className="font-medium">Set title mode:</span> Generate an SEO title or use your own.</li>
            <li><span className="font-medium">Define audience:</span> e.g., “ops leaders at B2B SaaS”.</li>
            <li><span className="font-medium">Goal/CTA:</span> e.g., “book a demo” or “subscribe”.</li>
            <li><span className="font-medium">Tone & reading level:</span> e.g., friendly, professional; professional reading level.</li>
            <li><span className="font-medium">Length target:</span> Short, Standard, Long, or Max.</li>
            <li><span className="font-medium">Sources & notes:</span> Add URLs, quotes, data points, or bullets.</li>
            <li><span className="font-medium">Brand & avoid:</span> Describe voice and constraints.</li>
            <li><span className="font-medium">Tags:</span> Comma-separated keywords for SEO.</li>
            <li><span className="font-medium">Verify & send:</span> Check previews and click “Send to n8n”.</li>
          </ol>
        </div>
      </Card>

      <Card title="Refine & Iterate" right={<span id="refine" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ul className="list-disc pl-6 space-y-1">
            <li>Adjust audience, tone, or goal to shift positioning and regenerate.</li>
            <li>Change length preset to alter depth and detail.</li>
            <li>Add concrete examples or references in Sources to improve specificity.</li>
            <li>Use the “Avoid” field to keep unwanted phrases out of outputs.</li>
            <li>Test multiple titles to compare hooks and subject lines.</li>
          </ul>
        </div>
      </Card>

      <Card title="Prompt & Payload" right={<span id="prompt-payload" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>The app builds a structured prompt and JSON payload for your n8n workflow.</p>
          <ul className="list-disc pl-6 space-y-1">
            <li><span className="font-medium">Prompt Preview:</span> See exactly what text is sent.</li>
            <li><span className="font-medium">Payload JSON:</span> Contains all fields, computed prompt, maxTokens, and upsell.</li>
            <li><span className="font-medium">Copy actions:</span> Use “Copy Prompt” or “Copy JSON”.</li>
          </ul>
        </div>
      </Card>

      <Card title="Bundled Outputs (Upsell)" right={<span id="bundles" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>Optionally request social and repurposing assets via the upsell modal.</p>
          <ul className="list-disc pl-6 space-y-1">
            <li>Click “Add bundles…” to choose reels, tweets, stories, and shorts.</li>
            <li>Values are sent under <code>upsell</code> for downstream branching in n8n.</li>
            <li>Start small to control token usage.</li>
          </ul>
        </div>
      </Card>

        <Card title="Tokens & Length" right={<span id="tokens" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>As a rough guide, ~1.35 tokens ≈ 1 word. Length presets set the maximum response tokens.</p>
          <ul className="list-disc pl-6 space-y-1">
            <li><span className="font-medium">Balance:</span> Track remaining tokens on your dashboard.</li>
            <li><span className="font-medium">Top-ups:</span> Purchase more on <Link className="underline" href="/pricing?buy=tokens">Buy Tokens</Link>.</li>
            <li><span className="font-medium">Control usage:</span> Explore with shorter presets; expand once direction is set.</li>
          </ul>
        </div>
      </Card>

        

        <Card title="Saving & Downloads" right={<span id="drafts" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ul className="list-disc pl-6 space-y-1">
            <li><span className="font-medium">Recent drafts:</span> Shown on the dashboard when storage is configured.</li>
            <li><span className="font-medium">Downloads:</span> Go to <Link className="underline" href="/downloads">Downloads</Link> for signed links to your files.</li>
            <li><span className="font-medium">Share:</span> Copy a signed URL to send a draft to collaborators.</li>
          </ul>
        </div>
      </Card>

        <Card title="Account & Billing" right={<span id="account" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ul className="list-disc pl-6 space-y-1">
            <li>Manage plan, payment method, and invoices on <Link className="underline" href="/account">Account</Link>.</li>
            <li>Upgrade or switch tiers anytime on <Link className="underline" href="/pricing">Pricing</Link>.</li>
            <li>Buy extra tokens via <Link className="underline" href="/pricing?buy=tokens">Buy Tokens</Link>.</li>
          </ul>
        </div>
      </Card>

        <Card title="Troubleshooting" right={<span id="troubleshooting" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <ul className="list-disc pl-6 space-y-1">
            <li><span className="font-medium">Empty or weak outputs:</span> Add more context, examples, and a clear CTA; regenerate.</li>
            <li><span className="font-medium">Draft won’t download:</span> Check the <Link className="underline" href="/downloads">Downloads</Link> list; refresh signed URL if expired.</li>
            <li><span className="font-medium">Token mismatch:</span> Large rewrites or multiple regenerations consume more tokens; see the dashboard balance.</li>
          </ul>
        </div>
      </Card>

        <Card title="Privacy & Data" right={<span id="privacy" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>
            We don’t sell your data. Content you generate is yours. For sensitive projects, avoid pasting secrets
            or PII. See our policy on <Link className="underline" href="/support">Support</Link> or contact us.
          </p>
        </div>
      </Card>

        <Card title="Getting Help" right={<span id="support" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>
            Need assistance? Visit <Link className="underline" href="/support">Support</Link> or email us. During trial,
            you receive Grow plan token discounts on top-ups.
          </p>
          <div className="flex items-center gap-3">
            <Link href="/pricing" className="btn-primary btn-sm">View Plans</Link>
            <Link href="/pricing?buy=tokens" className="btn-soft btn-sm">Buy Tokens</Link>
          </div>
          <p className="text-xs text-slate-500">Last updated: {new Date().toLocaleDateString()}</p>
        </div>
      </Card>

        <div className="text-sm">
          <Link className="underline" href="/support">← Back to Support</Link>
        </div>
      </div>
    </div>
  );
}


