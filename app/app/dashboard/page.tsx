// app/app/dashboard/page.tsx
// Corrected dashboard with proper server-side data fetching

import Link from "next/link";
import Card from "@/components/Card";
import DraftList from "@/components/DraftList";
import { PenTool, FileText, HelpCircle, Zap, TrendingUp, Clock, Download, Sparkles, ArrowRight, BarChart3, Target, Rocket, BookOpen, CircleHelp, CheckCircle } from "lucide-react";
import DashboardFeatureCards from "@/components/DashboardFeatureCards";

export default async function Dashboard() {

  // Get user plan data from our API endpoint (with proper error handling)
  let tokenBalance: number = 12000;
  let periodLabel: string = 'Current Period';
  let monthlyAllocation: number = 12000;
  let planName: string = "Launch";
  let planKey: string = 'Launch';

  try {
    // Use absolute URL for server-side fetch
    const baseUrl = process.env.NEXT_PUBLIC_SITE_URL || 'http://localhost:3000';
    const response = await fetch(`${baseUrl}/api/user/plan`, {
      cache: 'no-store',
      headers: {
        'Content-Type': 'application/json',
      }
    });
    
    if (response.ok) {
      const data = await response.json();
      tokenBalance = data.tokenBalance ?? 12000;
      periodLabel = data.periodLabel ?? 'Current Period';
      monthlyAllocation = data.monthlyAllocation ?? 12000;
      planName = data.planName ?? "Launch";
      planKey = data.planKey ?? 'Launch';
    } else {
      console.warn('API response not OK:', response.status, response.statusText);
    }
  } catch (error) {
    console.error('Failed to fetch user plan:', error);
    // Use defaults if API call fails
  }

  const bucket = process.env.STORAGE_BUCKET || "autowriter-drafts";
  const prefix = process.env.STORAGE_PREFIX || "";

  let recent: { name: string; signedUrl: string; createdAt?: string; content?: string }[] = [];
  let listError: unknown = null;
  
  // Try to fetch recent drafts from API
  try {
    const baseUrl = process.env.NEXT_PUBLIC_SITE_URL || 'http://localhost:3000';
    const response = await fetch(`${baseUrl}/api/content/recent?limit=5`, {
      cache: 'no-store',
      headers: {
        'Content-Type': 'application/json',
      }
    });
    
    if (response.ok) {
      const data = await response.json();
      if (data?.success && Array.isArray(data.items)) {
        recent = data.items.map((item: any) => ({
          name: item.title || 'Untitled',
          signedUrl: '#', // TODO: Implement proper URLs
          createdAt: item.created_at,
          content: item.content || ''
        }));
      }
    }
  } catch (error) {
    console.error('Failed to fetch recent drafts:', error);
    listError = error;
  }
  
  // Add placeholder data if no real drafts found
  if (recent.length === 0 && !listError) {
    recent = [
      { 
        name: 'Sample Blog Post.md', 
        signedUrl: '#', 
        createdAt: new Date().toISOString(),
        content: `# How to Write Engaging Blog Posts

Writing engaging blog posts is an art that combines creativity with strategy. Here are some key tips:

## 1. Start with a Compelling Hook
Your opening sentence should grab the reader's attention immediately.

## 2. Use Clear Headings
Break up your content with descriptive headings that guide the reader.

## 3. Include Actionable Tips
Give your readers something they can implement right away.

## 4. End with a Call to Action
Encourage engagement and further reading.`
      },
      { 
        name: 'Newsletter Template.md', 
        signedUrl: '#', 
        createdAt: new Date(Date.now() - 24 * 60 * 60 * 1000).toISOString(), // 1 day ago
        content: `# Weekly Newsletter Template

## This Week's Highlights
- Key updates and announcements
- Featured content and resources
- Community highlights

## What's Coming Next
- Upcoming events and deadlines
- New features and improvements
- Opportunities for involvement

## Quick Tips
Share valuable insights and actionable advice.

---
*Stay connected with our community!*`
      }
    ];
  }

  const allocationFromPlan = planName === "Launch" ? 12000 : planName === "Grow" ? 60000 : planName === "Dominate" ? 300000 : null;
  const maxTokens = monthlyAllocation ?? allocationFromPlan ?? 12000;
  const remainingPct = tokenBalance != null ? Math.max(0, Math.min(100, (tokenBalance / maxTokens) * 100)) : 0;
  const usedPct = 100 - remainingPct;
  const at75 = usedPct >= 75 && usedPct < 90;
  const at90 = usedPct >= 90;

  return (
    <div className="space-y-8">
      {/* Welcome Section */}
      <div className="relative">
        <div className="absolute inset-0 bg-gradient-to-r from-blue-50 to-purple-50 rounded-2xl -z-10"></div>

        <div className="p-8 rounded-2xl">
          <div className="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-6">
            <div className="space-y-2">
              <div className="flex items-center gap-3">
                <div className="p-2 bg-blue-600 rounded-lg">
                  <Sparkles className="h-6 w-6 text-white" />
                </div>
                <h1 className="text-3xl font-bold text-gray-900">Welcome to AutoWriter</h1>
              </div>
              <p className="text-lg text-gray-600 max-w-2xl">
                Create professional content in minutes. Start with a blog post, newsletter, or explore our templates.
              </p>
            </div>
            <div className="lg:min-w-[280px]">
              <Card className="bg-white border-2 border-blue-100 shadow-lg">
                <div className="space-y-4">
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-3">
                      <div className="p-2 bg-gradient-to-r from-amber-400 to-orange-500 rounded-lg">
                        <Zap className="h-5 w-5 text-white" />
                      </div>
                      <span className="font-semibold text-gray-900">Token Balance</span>
                    </div>
                    <Link href="/buy-tokens" className="text-sm text-blue-600 hover:text-blue-700 font-medium flex items-center gap-1">
                      Buy More <ArrowRight className="h-3 w-3" />
                    </Link>
                  </div>
                  <div className="space-y-3">
                    <div className="text-center">
                      <div className="text-4xl font-bold text-gray-900">{tokenBalance?.toLocaleString() ?? "—"}</div>
                      {periodLabel && <div className="text-xs text-gray-500 mt-1">{periodLabel}</div>}
                      {maxTokens && (
                        <div className="text-xs text-gray-500 mt-1">Monthly allocation: {maxTokens.toLocaleString()} tokens{planName ? ` (${planName})` : ""}</div>
                      )}
                    </div>
                    {tokenBalance != null && (
                      <div className="space-y-2">
                        {(at75 || at90) && (
                          <div className={`text-xs font-medium inline-flex items-center gap-2 px-2.5 py-1 rounded-full ${at90 ? "bg-red-50 text-red-700 border border-red-200" : "bg-amber-50 text-amber-700 border border-amber-200"}`}>
                            {at90 ? "Heads up: 90% used" : "Notice: 75% used"}
                          </div>
                        )}
                        <div className="flex justify-between text-sm"><span className="text-gray-600">Remaining</span><span className="text-gray-600">{remainingPct.toFixed(0)}%</span></div>
                        <div className="w-full bg-gray-200 rounded-full h-2"><div className="bg-gradient-to-r from-green-500 to-blue-500 h-2 rounded-full transition-all duration-500" style={{ width: `${remainingPct}%` }}></div></div>
                        <p className="text-xs text-gray-500">~{Math.floor((tokenBalance || 0) / 1.35).toLocaleString()} words remaining</p>
                      </div>
                    )}
                  </div>
                </div>
              </Card>
            </div>
          </div>
        </div>
      </div>

      {/* Action Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-blue-200 bg-gradient-to-br from-blue-50 to-blue-100 h-full">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3"><div className="p-3 bg-blue-600 rounded-xl group-hover:scale-110 transition-transform duration-300"><PenTool className="h-6 w-6 text-white" /></div><h3 className="text-xl font-semibold text-gray-900">Create Content</h3></div>
            <p className="text-gray-600 leading-relaxed min-h-[72px]">Start writing your next blog post, newsletter, or social media content with AI assistance.</p>
            <div className="mt-auto pt-2">
              <div className="flex h-28 flex-col gap-3">
                <div className="flex items-center gap-4 text-sm text-gray-600"><div className="flex items-center gap-1"><Clock className="h-4 w-4" /><span>~2 min setup</span></div><div className="flex items-center gap-1"><Target className="h-4 w-4" /><span>AI-powered</span></div></div>
                <div className="mt-auto">
                  <Link href="/app/autowriter" className="w-full bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group"><Rocket className="h-4 w-4 group-hover:translate-x-1 transition-transform duration-200" />Start Writing</Link>
                </div>
              </div>
            </div>
          </div>
        </Card>

        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-blue-200 bg-gradient-to-br from-blue-50 to-blue-100 h-full">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3"><div className="p-3 bg-blue-600 rounded-xl group-hover:scale-110 transition-transform duration-300"><FileText className="h-6 w-6 text-white" /></div><h3 className="text-xl font-semibold text-gray-900">Templates</h3></div>
            <p className="text-gray-600 leading-relaxed min-h-[72px]">Jumpstart your content with proven templates for blogs, newsletters, and marketing copy.</p>
            <div className="mt-auto pt-2">
              <div className="flex h-28 flex-col gap-3">
                <div className="flex items-center gap-4 text-sm text-gray-600"><div className="flex items-center gap-1"><BarChart3 className="h-4 w-4" /><span>Proven formats</span></div><div className="flex items-center gap-1"><TrendingUp className="h-4 w-4" /><span>High-converting</span></div></div>
                <div className="mt-auto"><Link href="/templates" className="w-full bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group"><FileText className="h-4 w-4 group-hover:scale-110 transition-transform duration-200" />Browse Templates</Link></div>
              </div>
            </div>
          </div>
        </Card>

        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-blue-200 bg-gradient-to-br from-blue-50 to-blue-100 md:col-span-2 lg:col-span-1 h-full">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3"><div className="p-3 bg-blue-600 rounded-xl group-hover:scale-110 transition-transform duration-300"><HelpCircle className="h-6 w-6 text-white" /></div><h3 className="text-xl font-semibold text-gray-900">Get Support</h3></div>
            <p className="text-gray-600 leading-relaxed min-h-[72px]">Access guides, tutorials, and get help from our support team whenever you need it.</p>
            <div className="mt-auto pt-2">
              <div className="flex h-28 flex-col gap-3">
                <div className="flex items-center gap-4 text-sm text-gray-600"><Link href="/support/guide" className="flex items-center gap-1 text-blue-600 hover:text-blue-700 font-medium"><BookOpen className="h-4 w-4" /><span>User Guide</span></Link><Link href="/support/faq" className="flex items-center gap-1 text-blue-600 hover:text-blue-700 font-medium"><CircleHelp className="h-4 w-4" /><span>FAQ</span></Link></div>
                <div className="mt-auto"><Link href="/support" className="w-full bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group"><HelpCircle className="h-4 w-4 group-hover:rotate-12 transition-transform duration-200" />Get Help</Link></div>
              </div>
            </div>
          </div>
        </Card>
      </div>

      {/* Recent Drafts */}
      <Card className="overflow-hidden">
        <div className="space-y-6">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-3">
              <div className="p-2 bg-gray-100 rounded-lg"><Download className="h-5 w-5 text-gray-600" /></div>
              <div>
                <h2 className="text-xl font-semibold text-gray-900">{recent.length > 0 ? "Your Recent Drafts" : "Ready to Create?"}</h2>
                <p className="text-sm text-gray-600">{recent.length > 0 ? "Access your recently created content" : "Your drafts will appear here once you start creating"}</p>
              </div>
            </div>
            {recent.length > 0 && (<Link href="/downloads" className="text-blue-600 hover:text-blue-700 font-medium text-sm flex items-center gap-1">View All <ArrowRight className="h-3 w-3" /></Link>)}
          </div>
          {listError && (<div className="p-4 bg-red-50 border border-red-200 rounded-lg"><div className="flex items-center gap-2 text-red-700"><div className="w-2 h-2 bg-red-500 rounded-full"></div><span className="text-sm font-medium">Unable to load drafts from storage</span></div></div>)}
          {!listError && recent.length === 0 && (
            <div className="text-center py-12">
              <div className="space-y-4">
                <div className="mx-auto w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center"><PenTool className="h-8 w-8 text-gray-400" /></div>
                <div className="space-y-2"><h3 className="text-lg font-medium text-gray-900">No drafts yet</h3><p className="text-gray-600 max-w-md mx-auto">Start creating your first piece of content. It only takes a few minutes to generate professional-quality writing.</p></div>
                <Link href="/app/autowriter/" className="inline-flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200"><Sparkles className="h-4 w-4" />Create Your First Draft</Link>
              </div>
            </div>
          )}
          {recent.length > 0 && (
            <div className="space-y-4">
              <DraftList items={recent} />
              <div className="pt-4 border-t border-gray-100">
                <div className="flex items-center justify-between">
                  <p className="text-sm text-gray-600">
                    Showing {recent.length} most recent drafts
                    {recent.length > 2 && (
                      <span className="text-xs text-gray-400 ml-2">
                        (configurable in settings)
                      </span>
                    )}
                  </p>
                  <Link href="/downloads" className="text-sm text-blue-600 hover:text-blue-700 font-medium">
                    View all downloads →
                  </Link>
                </div>
              </div>
            </div>
          )}
        </div>
      </Card>

      {/* Feature Cards */}
      <DashboardFeatureCards
        tokenBalance={tokenBalance}
        periodLabel={periodLabel}
        monthlyAllocation={monthlyAllocation}
        planName={planName}
        planKey={planKey}
      />
    </div>
  );
}

