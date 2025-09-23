"use client";
import Link from "next/link";
import Card from "@/components/Card";

export default function UserGuide() {
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-xl font-semibold tracking-tight">AutoWriter User Guide</h1>
        <p className="mt-1 text-sm text-slate-600">
          Learn how to create content, manage downloads, and handle your account.
        </p>
      </div>

      {/* Quick Navigation */}
      <Card title="Quick Navigation">
        <div className="grid grid-cols-2 md:grid-cols-4 gap-3 text-sm">
          <a href="#write-page" className="text-blue-600 hover:text-blue-800 underline">Creating Content</a>
          <a href="#downloads" className="text-blue-600 hover:text-blue-800 underline">Downloads</a>
          <a href="#tokens" className="text-blue-600 hover:text-blue-800 underline">Tokens & Billing</a>
          <a href="#account" className="text-blue-600 hover:text-blue-800 underline">Account Settings</a>
        </div>
      </Card>

      {/* Creating Content - The Main Feature */}
      <Card title="Creating Content" right={<span id="write-page" />}>
        <div className="space-y-4">
          <p className="text-sm text-slate-700">
            The Write page is where you create all your content. Here's how to use it effectively:
          </p>

          <div className="space-y-4">
            <div>
              <h3 className="font-medium text-slate-800 mb-2">1. Choose Your Content Type</h3>
              <div className="pl-4 space-y-2 text-sm text-slate-700">
                <p><strong>Blog post:</strong> Creates standard blog content with SEO optimization</p>
                <p><strong>Newsletter:</strong> Includes email preview text and email-friendly formatting</p>
                <p><strong>Title options:</strong> Let AI generate an SEO title, or provide your own</p>
              </div>
            </div>

            <div>
              <h3 className="font-medium text-slate-800 mb-2">2. Fill Out the Brief</h3>
              <div className="pl-4 space-y-2 text-sm text-slate-700">
                <p><strong>Topic:</strong> What your content is about (be specific)</p>
                <p><strong>Audience:</strong> Who you're writing for (e.g., "ops leaders at B2B SaaS companies")</p>
                <p><strong>Goal/CTA:</strong> What you want readers to do (e.g., "book a demo", "subscribe")</p>
                <p><strong>Tone:</strong> How it should sound (friendly, professional, persuasive, etc.)</p>
                <p><strong>Reading Level:</strong> 7th grade, 10th grade, or professional</p>
                <p><strong>Length:</strong> Short (400-600 words) to Max (1,800-2,200 words)</p>
              </div>
            </div>

            <div>
              <h3 className="font-medium text-slate-800 mb-2">3. Add Supporting Information</h3>
              <div className="pl-4 space-y-2 text-sm text-slate-700">
                <p><strong>Sources:</strong> URLs, quotes, or data points to reference</p>
                <p><strong>Brand voice:</strong> Describe your unique writing style</p>
                <p><strong>Avoid:</strong> Phrases or claims you don't want included</p>
                <p><strong>Extra notes:</strong> Any additional context or requirements</p>
                <p><strong>Tags:</strong> Comma-separated keywords for SEO</p>
              </div>
            </div>

            <div>
              <h3 className="font-medium text-slate-800 mb-2">4. Review and Generate</h3>
              <div className="pl-4 space-y-2 text-sm text-slate-700">
                <p>Before clicking "Send to n8n", check the preview panels on the right:</p>
                <p><strong>Prompt Preview:</strong> Shows exactly what will be sent to the AI</p>
                <p><strong>Payload JSON:</strong> Technical details of your request</p>
                <p><strong>Length & Tokens:</strong> Estimated token usage for your content</p>
              </div>
            </div>

            <div>
              <h3 className="font-medium text-slate-800 mb-2">5. Add Bundles (Optional)</h3>
              <div className="pl-4 space-y-2 text-sm text-slate-700">
                <p>Click "Add bundles..." to request additional content:</p>
                <p><strong>Reel scripts:</strong> Short video content (0-10)</p>
                <p><strong>Tweets/X posts:</strong> Social media posts (0-20)</p>
                <p><strong>IG stories:</strong> Instagram story content (0-10)</p>
                <p><strong>YouTube Shorts:</strong> Short video scripts (0-10)</p>
                <p className="text-xs text-slate-500">Note: Bundles use additional tokens</p>
              </div>
            </div>
          </div>

          <div className="bg-blue-50 border border-blue-200 rounded-lg p-4 mt-4">
            <h4 className="font-medium text-blue-800 mb-2">💡 Pro Tips</h4>
            <ul className="text-sm text-blue-700 space-y-1">
              <li>• Be specific with your audience - "marketing managers at SaaS startups" works better than "business people"</li>
              <li>• Start with shorter content to test your approach, then increase length</li>
              <li>• Use the "Avoid" field to prevent unwanted phrases or claims</li>
              <li>• Check token usage before generating to manage your balance</li>
            </ul>
          </div>
        </div>
      </Card>

      {/* Downloads */}
      <Card title="Managing Downloads" right={<span id="downloads" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <p>After creating content, you'll find it in the Downloads section.</p>
          
          <div className="space-y-3">
            <div>
              <h4 className="font-medium text-slate-800">Finding Your Content</h4>
              <p>Go to <Link href="/downloads" className="text-blue-600 hover:text-blue-800 underline">Downloads</Link> to see all your generated content.</p>
            </div>

            <div>
              <h4 className="font-medium text-slate-800">Download Options</h4>
              <p>Each file has a "Download" button and "Copy link" option for sharing.</p>
            </div>

            <div>
              <h4 className="font-medium text-slate-800">Recent Drafts</h4>
              <p>Your most recent content also appears on the Dashboard for quick access.</p>
            </div>

            <div>
              <h4 className="font-medium text-slate-800">Sharing Content</h4>
              <p>Use "Copy link" to share drafts with team members or clients. Links are secure and time-limited.</p>
            </div>
          </div>

          <div className="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
            <h4 className="font-medium text-yellow-800 mb-2">⚠️ Important</h4>
            <p className="text-sm text-yellow-700">
              Download links expire after a certain time for security. If a link doesn't work, go back to Downloads and generate a new one.
            </p>
          </div>
        </div>
      </Card>

      {/* Tokens and Billing */}
      <Card title="Tokens & Billing" right={<span id="tokens" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <div>
            <h4 className="font-medium text-slate-800 mb-2">Understanding Tokens</h4>
            <p>Tokens are used to generate content. Roughly 1.35 tokens = 1 word.</p>
            <div className="pl-4 mt-2 space-y-1">
              <p><strong>Short content (400-600 words):</strong> ~900 tokens</p>
              <p><strong>Standard content (800-1,000 words):</strong> ~1,500 tokens</p>
              <p><strong>Long content (1,200-1,500 words):</strong> ~2,100 tokens</p>
              <p><strong>Max content (1,800-2,200 words):</strong> ~2,800 tokens</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Checking Your Balance</h4>
            <p>Your token balance appears in the top-right corner of the dashboard.</p>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Buying More Tokens</h4>
            <p>When you're running low:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p>1. Click "Buy Tokens" in the sidebar or dashboard</p>
              <p>2. Choose from available token packages</p>
              <p>3. Complete payment through Stripe</p>
              <p>4. Tokens are added to your account immediately</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Managing Your Plan</h4>
            <p>To upgrade, downgrade, or change your subscription:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p>1. Go to <Link href="/pricing" className="text-blue-600 hover:text-blue-800 underline">Pricing</Link> to see available plans</p>
              <p>2. Click the plan you want to switch to</p>
              <p>3. Changes take effect at your next billing cycle</p>
              <p>4. Check <Link href="/account" className="text-blue-600 hover:text-blue-800 underline">Account</Link> for billing details</p>
            </div>
          </div>

          <div className="bg-green-50 border border-green-200 rounded-lg p-4">
            <h4 className="font-medium text-green-800 mb-2">💰 Save Money</h4>
            <p className="text-sm text-green-700">
              Higher-tier plans get better rates on extra token packages. Grow tier gets 20% off, Dominate tier gets 40% off compared to Launch pricing.
            </p>
          </div>
        </div>
      </Card>

      {/* Account Management */}
      <Card title="Account Settings" right={<span id="account" />}>
        <div className="space-y-4 text-sm text-slate-700">
          <div>
            <h4 className="font-medium text-slate-800 mb-2">Account Page</h4>
            <p>Visit <Link href="/account" className="text-blue-600 hover:text-blue-800 underline">Account</Link> to manage:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p>• Current subscription plan and status</p>
              <p>• Payment method and billing information</p>
              <p>• Invoice history and downloads</p>
              <p>• Account settings and preferences</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Updating Payment Info</h4>
            <p>To change your payment method:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p>1. Go to Account → Payment Method</p>
              <p>2. Add a new card or update existing details</p>
              <p>3. Set as default for future billing</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Plan Changes</h4>
            <p>Subscription changes:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p><strong>Upgrades:</strong> Take effect immediately with prorated billing</p>
              <p><strong>Downgrades:</strong> Take effect at next billing cycle</p>
              <p><strong>Cancellation:</strong> Access continues until period ends</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Getting Help</h4>
            <p>Need assistance? Visit <Link href="/support" className="text-blue-600 hover:text-blue-800 underline">Support</Link> for:</p>
            <div className="pl-4 mt-2 space-y-1">
              <p>• Frequently asked questions</p>
              <p>• Contact information</p>
              <p>• Troubleshooting guides</p>
              <p>• Feature requests</p>
            </div>
          </div>
        </div>
      </Card>

      {/* Troubleshooting */}
      <Card title="Common Issues">
        <div className="space-y-4 text-sm text-slate-700">
          <div>
            <h4 className="font-medium text-slate-800 mb-2">Content Generation Problems</h4>
            <div className="pl-4 space-y-2">
              <p><strong>Weak or generic output:</strong> Add more specific details in Topic, Audience, and Sources fields</p>
              <p><strong>Wrong tone:</strong> Be more descriptive in the Tone field (e.g., "conversational and encouraging" vs just "friendly")</p>
              <p><strong>Missing key points:</strong> Add important details in Sources or Extra notes</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Download Issues</h4>
            <div className="pl-4 space-y-2">
              <p><strong>Link expired:</strong> Go to Downloads and click "Copy link" again</p>
              <p><strong>File not found:</strong> Check if generation completed successfully</p>
              <p><strong>Can't access file:</strong> Try refreshing the Downloads page</p>
            </div>
          </div>

          <div>
            <h4 className="font-medium text-slate-800 mb-2">Token/Billing Issues</h4>
            <div className="pl-4 space-y-2">
              <p><strong>Tokens not added:</strong> Check Account page for payment status</p>
              <p><strong>Unexpected usage:</strong> Bundles and longer content use more tokens</p>
              <p><strong>Payment failed:</strong> Update payment method in Account settings</p>
            </div>
          </div>

          <div className="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <h4 className="font-medium text-blue-800 mb-2">Still Need Help?</h4>
            <p className="text-sm text-blue-700">
              Visit <Link href="/support" className="text-blue-600 hover:text-blue-800 underline">Support</Link> or contact us directly. We're here to help you succeed with AutoWriter.
            </p>
          </div>
        </div>
      </Card>

      <div className="text-sm text-center">
        <Link href="/support" className="text-blue-600 hover:text-blue-800 underline">← Back to Support</Link>
      </div>
    </div>
  );
}

