// app/app/autowriter/page.tsx - Dynamic Container Sizing
"use client";

import React, { useMemo, useState, useEffect, useCallback } from "react";
import Card from "@/components/Card";
import { 
  PenTool, 
  Target, 
  Users, 
  Zap, 
  FileText, 
  Settings, 
  Sparkles, 
  Clock, 
  BarChart3,
  Code,
  ChevronDown,
  Info,
  Lightbulb,
  CheckCircle,
  ArrowRight
} from "lucide-react";

const LENGTH = {
  short: { label: "Short (400–600 words)", maxTokens: 900, description: "Quick reads, social posts" },
  standard: { label: "Standard (800–1,000 words)", maxTokens: 1500, description: "Blog posts, articles" },
  long: { label: "Long (1,200–1,500 words)", maxTokens: 2100, description: "In-depth guides" },
  max: { label: "Max (1,800–2,200 words)", maxTokens: 2800, description: "Comprehensive content" },
  blog: { label: "Blog Post (1,800–2,200 words)", maxTokens: 2700, description: "Comprehensive blog posts" },
  newsletter: { label: "Newsletter (1,300–1,700 words)", maxTokens: 2000, description: "Email newsletters" },
};

const READING = [
  { value: "7th grade", label: "7th Grade", description: "Simple, accessible language" },
  { value: "10th grade", label: "10th Grade", description: "Clear, conversational tone" },
  { value: "professional", label: "Professional", description: "Business-appropriate language" }
];

const TARGETS = [
  { key: "newsletter", label: "Newsletter", icon: Target, description: "Email-ready content with subject lines" },
  { key: "blog", label: "Blog Post", icon: FileText, description: "SEO-optimized articles and posts" },
];

const TONES = [
  "Friendly", "Professional", "Persuasive", "Authoritative", "Conversational", 
  "Inspiring", "Educational", "Casual", "Formal", "Enthusiastic"
];

export default function AutoWriterPage() {
  const [mode, setMode] = useState<"blog" | "newsletter">("newsletter");
  const [titleMode, setTitleMode] = useState<"ai" | "user">("ai");
  const [form, setForm] = useState({
    topic: "",
    title: "",
    audience: "",
    goal: "",
    tone: "friendly",
    length: "standard",
    readingLevel: "professional",
    format: { headings: true, bullets: true, tldr: true, faq: false, summaryBox: false },
    sources: "",
    brand: "",
    avoid: "",
    notes: "",
    tags: "",
    previewText: "",
    author: "",
  });

  const [upsell, setUpsell] = useState({
    reelsShorts: 0,
    tweets: 0,
    igStories: 0,
    redditPosts: 0,
    emailBlasts: 0,
    blogComments: 0,
  });
  const [showAdvanced, setShowAdvanced] = useState(false);

  const formatList = useMemo(
    () =>
      Object.entries(form.format)
        .filter(([, v]) => v)
        .map(([k]) => k)
        .join(", "),
    [form.format]
  );

  const prompt = useMemo(() => {
    return [
      `Write a ${mode} based on:`,
      `Topic: ${form.topic}`,
      titleMode === "user" ? `Title: ${form.title}` : `Title: (Generate an SEO-optimized title)`,
      `Audience: ${form.audience}`,
      `Goal/CTA: ${form.goal}`,
      `Tone: ${form.tone}, Reading level: ${form.readingLevel}`,
      `Length: ${LENGTH[form.length as keyof typeof LENGTH].label}`,
      `Format: ${formatList || "default web formatting"}`,
      `Sources: ${form.sources || "(none)"}`,
      `Brand voice: ${form.brand || "(none)"}`,
      `Avoid: ${form.avoid || "(none)"}`,
      `Notes: ${form.notes || "(none)"}`,
      mode === "newsletter" ? `Preview text: ${form.previewText || "(none)"}` : "",
      `Return two blocks:`,
      `1) MARKDOWN_BODY (fully formatted Markdown)`,
      `2) SEO: { "tags": ${JSON.stringify(
        (form.tags || "")
          .split(",")
          .map((t) => t.trim())
          .filter(Boolean)
      )} }`,
      mode === "newsletter"
        ? `3) BEEHIIV: { "subject": "${titleMode === "user" ? form.title : "AI Title"}", "preview_text": "${form.previewText}", "html": Markdown converted to clean HTML email }`
        : "",
    ]
      .filter(Boolean)
      .join("\n");
  }, [mode, form, titleMode, formatList]);

  // Move payload definition after state declarations

  const WEBHOOK_URL = process.env.NEXT_PUBLIC_N8N_WEBHOOK_URL || 'https://demo-webhook-url.com/webhook';
  
  // Debug logging
  console.log('🔍 Debug: WEBHOOK_URL =', WEBHOOK_URL);
  console.log('🔍 Debug: process.env.NEXT_PUBLIC_N8N_WEBHOOK_URL =', process.env.NEXT_PUBLIC_N8N_WEBHOOK_URL);

  const [sending, setSending] = useState(false);
  const [result, setResult] = useState<any>(null);
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState(false);
  const [contentResponse, setContentResponse] = useState<any>(null);
  const [pollingInterval, setPollingInterval] = useState<NodeJS.Timeout | null>(null);
  const [currentContentId, setCurrentContentId] = useState<string | null>(null);

  // Define payload with contentId
  const payload = useMemo(
    () => ({
      mode,
      titleMode,
      ...form,
      prompt,
      maxTokens: LENGTH[form.length as keyof typeof LENGTH].maxTokens,
      upsell,
      timestamp: new Date().toISOString(),
      contentId: currentContentId // Include the content ID for n8n to send back
    }),
    [mode, form, prompt, titleMode, upsell, currentContentId]
  );

  // Function to poll for content response
  const pollForContentResponse = useCallback(async (contentId: string) => {
    try {
      console.log(`🔍 Polling for content ID: ${contentId}`);
      const response = await fetch(`/api/n8n/response?contentId=${contentId}`);
      const data = await response.json();
      
      console.log(`📡 Poll response for ${contentId}:`, data);
      
      if (data.success && data.status === 'completed') {
        // Content is ready!
        setContentResponse(data);
        setSuccess(true);
        setSending(false);
        
        // Clear polling
        if (pollingInterval) {
          clearInterval(pollingInterval);
          setPollingInterval(null);
        }
        
        console.log('Content response received:', data);
        
      } else if (data.status === 'failed') {
        setError(data.error || 'Content generation failed');
        setSending(false);
        
        // Clear polling
        if (pollingInterval) {
          clearInterval(pollingInterval);
          setPollingInterval(null);
        }
      }
      // If still pending, continue polling
    } catch (error) {
      console.error('Polling error:', error);
    }
  }, [pollingInterval]);

  async function submitToWebhook() {
    setSending(true);
    setResult(null);
    setError(null);
    setSuccess(false);
    
    // Debug logging
    console.log('🚀 Debug: Submitting to webhook:', WEBHOOK_URL);
    console.log('📦 Debug: Payload:', payload);
    
    try {
      // Send request to n8n webhook
      const res = await fetch(WEBHOOK_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      
      const data = await res.json().catch(() => ({}));
      
      if (!res.ok) {
        throw new Error(data?.message || `HTTP ${res.status}`);
      }
      
      setResult(data);
      
      // Generate a unique content ID for this request
      const contentId = crypto.randomUUID();
      setCurrentContentId(contentId);
      
      // Start polling for content response
      const interval = setInterval(() => {
        pollForContentResponse(contentId); // Use the same content ID
      }, 3000); // Poll every 3 seconds
      
      setPollingInterval(interval);
      
      // Set a timeout to stop polling after 5 minutes
      setTimeout(() => {
        if (interval) {
          clearInterval(interval);
          setPollingInterval(null);
          if (sending) {
            setError('Content generation timed out. Please try again.');
            setSending(false);
          }
        }
      }, 5 * 60 * 1000);
      
      // Show success message
      console.log('Content generation request sent to n8n successfully:', data);
      
    } catch (e: any) {
      setError(e.message || String(e));
      console.error('Error sending to n8n:', e);
    } finally {
      setSending(false);
    }
  }

  const estimatedTokens = LENGTH[form.length as keyof typeof LENGTH].maxTokens;
  const estimatedWords = Math.floor(estimatedTokens / 1.35);
  const isFormReady = form.topic && form.audience && form.goal;

  // Cleanup polling interval on unmount
  useEffect(() => {
    return () => {
      if (pollingInterval) {
        clearInterval(pollingInterval);
      }
    };
  }, [pollingInterval]);

  return (
    <div className="max-w-7xl mx-auto space-y-4">
      {/* Compact Header */}
      <div className="text-center space-y-2">
        <div className="inline-flex items-center gap-2 bg-blue-50 text-blue-700 px-4 py-2 rounded-full">
          <Sparkles className="w-4 h-4" />
          <span className="font-semibold">AI Content Creation</span>
        </div>
        <h1 className="text-3xl font-bold text-gray-900">Create Amazing Content</h1>
        <p className="text-lg text-gray-600 max-w-2xl mx-auto">
          Tell us what you want to write about, and our AI will create professional, 
          engaging content tailored to your audience in minutes.
        </p>
        
        {/* Debug: Show webhook URL */}
        <div className="bg-yellow-50 border border-yellow-200 rounded-lg p-3 max-w-2xl mx-auto">
          <p className="text-sm text-yellow-800">
            <strong>Debug Info:</strong> Webhook URL: {WEBHOOK_URL || 'NOT SET'}
          </p>
        </div>
      </div>

      {/* Row 1: Choose Content Type + Preview */}
      <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 items-stretch">
        <div className="lg:col-span-3">
          {/* Step 1 */}
          <Card className="border-2 border-blue-100 bg-gradient-to-br from-blue-50 to-white h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-blue-600 text-white rounded-full flex items-center justify-center font-bold text-sm">1</div>
                <h2 className="text-xl font-semibold text-gray-900">Choose Content Type</h2>
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-2">
                {TARGETS.map((target) => {
                  const Icon = target.icon;
                  return (
                    <button
                      key={target.key}
                      onClick={() => {
                        setMode(target.key as any);
                        // Automatically set appropriate length based on content type
                        if (target.key === 'blog') {
                          setForm(prev => ({ ...prev, length: 'blog' }));
                        } else if (target.key === 'newsletter') {
                          setForm(prev => ({ ...prev, length: 'newsletter' }));
                        }
                      }}
                      className={`p-3 rounded-lg border-2 transition-all duration-200 text-left ${
                        mode === target.key ? "border-blue-500 bg-blue-50 shadow-md" : "border-gray-200 hover:border-blue-300 hover:bg-blue-50"
                      }`}
                    >
                      <div className="flex items-center gap-2 mb-2">
                        <Icon className={`w-5 h-5 ${mode === target.key ? "text-blue-600" : "text-gray-600"}`} />
                        <h3 className="font-semibold text-gray-900">{target.label}</h3>
                      </div>
                      <p className="text-sm text-gray-600">{target.description}</p>
                    </button>
                  );
                })}
              </div>
              <div className="space-y-2">
                <h4 className="font-medium text-gray-900">Title Generation</h4>
                <div className="grid grid-cols-1 md:grid-cols-2 gap-2">
                  <button onClick={() => setTitleMode("ai")} className={`p-2 rounded-lg border-2 transition-all duration-200 text-left ${titleMode === "ai" ? "border-green-500 bg-green-50" : "border-gray-200 hover:border-green-300"}`}>
                    <div className="flex items-center gap-2 mb-1"><Sparkles className="w-4 h-4 text-green-600" /><span className="font-medium text-sm">AI-Generated Title</span></div>
                    <p className="text-xs text-gray-600">Let AI create an SEO-optimized title</p>
                  </button>
                  <button onClick={() => setTitleMode("user")} className={`p-2 rounded-lg border-2 transition-all duration-200 text-left ${titleMode === "user" ? "border-purple-500 bg-purple-50" : "border-gray-200 hover:border-purple-300"}`}>
                    <div className="flex items-center gap-2 mb-1"><PenTool className="w-4 h-4 text-purple-600" /><span className="font-medium text-sm">Custom Title</span></div>
                    <p className="text-xs text-gray-600">Use your own title</p>
                  </button>
                </div>
                {titleMode === "user" && (
                  <div className="mt-2">
                    <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} placeholder="Enter your compelling title here..." />
                  </div>
                )}
              </div>
            </div>
          </Card>
        </div>
        <div className="lg:col-span-1 space-y-3">
          <Card className="bg-gradient-to-br from-blue-50 to-purple-50 border-blue-200 h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <h3 className="font-semibold text-gray-900 flex items-center gap-2"><BarChart3 className="w-4 h-4" />Content Preview</h3>
              <div className="space-y-2 text-sm">
                <div className="flex justify-between"><span className="text-gray-600">Type:</span><span className="font-medium">{TARGETS.find(t => t.key === mode)?.label}</span></div>
                <div className="flex justify-between"><span className="text-gray-600">Length:</span><span className="font-medium">{LENGTH[form.length as keyof typeof LENGTH].label.split('(')[0]}</span></div>
                <div className="flex justify-between"><span className="text-gray-600">Est. Tokens:</span><span className="font-medium">{estimatedTokens.toLocaleString()}</span></div>
                <div className="flex justify-between"><span className="text-gray-600">Est. Words:</span><span className="font-medium">{estimatedWords.toLocaleString()}</span></div>
              </div>
              <div className="pt-2 border-t border-blue-200"><div className="flex items-center gap-2 text-xs text-gray-600"><Clock className="w-3 h-3" /><span>Generation time: ~30-60 seconds</span></div></div>
            </div>
          </Card>
        </div>
      </div>

      {/* Row 2: Community & Outreach Bundles */}
      <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 items-stretch">
        <div className="lg:col-span-3">
          <Card className="border-2 border-indigo-100 bg-gradient-to-br from-indigo-50 to-white h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-indigo-600 text-white rounded-full flex items-center justify-center font-bold text-sm">2</div>
                <h2 className="text-xl font-semibold text-gray-900">Community & Outreach Bundles</h2>
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-sm">
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Instagram Reels & Shorts (0–10)</span>
                  <input type="number" min={0} max={10} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.reelsShorts} onChange={e => setUpsell({ ...upsell, reelsShorts: Number(e.target.value) || 0 })} />
                </label>
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Twitter/X Posts (0–20)</span>
                  <input type="number" min={0} max={20} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.tweets} onChange={e => setUpsell({ ...upsell, tweets: Number(e.target.value) || 0 })} />
                </label>
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Instagram Stories (0–10)</span>
                  <input type="number" min={0} max={10} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.igStories} onChange={e => setUpsell({ ...upsell, igStories: Number(e.target.value) || 0 })} />
                </label>
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Reddit Posts (0–5)</span>
                  <input type="number" min={0} max={5} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.redditPosts} onChange={e => setUpsell({ ...upsell, redditPosts: Number(e.target.value) || 0 })} />
                </label>
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Email Blasts (0–3)</span>
                  <input type="number" min={0} max={3} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.emailBlasts} onChange={e => setUpsell({ ...upsell, emailBlasts: Number(e.target.value) || 0 })} />
                </label>
                <label className="flex items-center justify-between gap-3 p-2 rounded-lg border-2 border-gray-200">
                  <span className="text-gray-800">Blog Comments (0–10)</span>
                  <input type="number" min={0} max={10} className="w-20 px-2 py-1 border border-gray-300 rounded-md text-right" value={upsell.blogComments} onChange={e => setUpsell({ ...upsell, blogComments: Number(e.target.value) || 0 })} />
                </label>
              </div>
            </div>
          </Card>
        </div>
        <div className="lg:col-span-1">
          <Card className="bg-gradient-to-br from-indigo-50 to-purple-50 border-indigo-200 h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <h3 className="font-semibold text-gray-900 flex items-center gap-2"><Users className="w-4 h-4" />Bundle Summary</h3>
              <div className="space-y-1 text-sm">
                {Object.entries(upsell).map(([key, value]) => value > 0 && (
                  <div key={key} className="flex justify-between">
                    <span className="text-gray-600 capitalize">{key.replace(/([A-Z])/g, ' $1').trim()}:</span>
                    <span className="font-medium">{value}</span>
                  </div>
                ))}
                {Object.values(upsell).every(v => v === 0) && (
                  <p className="text-gray-500 text-xs">No additional content selected</p>
                )}
              </div>
            </div>
          </Card>
        </div>
      </div>

      {/* Row 3: Core Content Details */}
      <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 items-stretch">
        <div className="lg:col-span-3">
          <Card className="border-2 border-green-100 bg-gradient-to-br from-green-50 to-white h-full" bodyClassName="py-2">
            <div className="space-y-3">
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-green-600 text-white rounded-full flex items-center justify-center font-bold text-sm">3</div>
                <h2 className="text-xl font-semibold text-gray-900">Core Content Details</h2>
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                <div className="space-y-2">
                  <label className="block text-sm font-medium text-gray-700">Topic/Subject *</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.topic} onChange={(e) => setForm({ ...form, topic: e.target.value })} placeholder="What do you want to write about?" />
                </div>
                <div className="space-y-2">
                  <label className="block text-sm font-medium text-gray-700">Target Audience *</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.audience} onChange={(e) => setForm({ ...form, audience: e.target.value })} placeholder="Who are you writing for?" />
                </div>
                <div className="space-y-2">
                  <label className="block text-sm font-medium text-gray-700">Goal/Call-to-Action *</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.goal} onChange={(e) => setForm({ ...form, goal: e.target.value })} placeholder="What should readers do after reading?" />
                </div>
                <div className="space-y-2">
                  <label className="block text-sm font-medium text-gray-700">Tone</label>
                  <select className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.tone} onChange={(e) => setForm({ ...form, tone: e.target.value })}>
                    {TONES.map(tone => <option key={tone} value={tone.toLowerCase()}>{tone}</option>)}
                  </select>
                </div>
              </div>
              {mode === "newsletter" && (
                <div className="space-y-2">
                  <label className="block text-sm font-medium text-gray-700">Preview Text (Email)</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.previewText} onChange={(e) => setForm({ ...form, previewText: e.target.value })} placeholder="Brief preview text for email clients..." />
                </div>
              )}
            </div>
          </Card>
        </div>
        <div className="lg:col-span-1">
          <Card className="bg-gradient-to-br from-green-50 to-blue-50 border-green-200 h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <h3 className="font-semibold text-gray-900 flex items-center gap-2"><Target className="w-4 h-4" />Content Settings</h3>
              <div className="space-y-2">
                <div>
                  <label className="block text-xs font-medium text-gray-700 mb-1">Length</label>
                  <select className="w-full px-2 py-1 text-sm border border-gray-300 rounded-md focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.length} onChange={(e) => setForm({ ...form, length: e.target.value })}>
                    {Object.entries(LENGTH).map(([key, config]) => <option key={key} value={key}>{config.label}</option>)}
                  </select>
                </div>
                <div>
                  <label className="block text-xs font-medium text-gray-700 mb-1">Reading Level</label>
                  <select className="w-full px-2 py-1 text-sm border border-gray-300 rounded-md focus:ring-2 focus:ring-green-500 focus:border-green-500" value={form.readingLevel} onChange={(e) => setForm({ ...form, readingLevel: e.target.value })}>
                    {READING.map(level => <option key={level.value} value={level.value}>{level.label}</option>)}
                  </select>
                </div>
              </div>
            </div>
          </Card>
        </div>
      </div>

      {/* Row 4: Format & Structure */}
      <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 items-stretch">
        <div className="lg:col-span-3">
          <Card className="border-2 border-purple-100 bg-gradient-to-br from-purple-50 to-white h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-purple-600 text-white rounded-full flex items-center justify-center font-bold text-sm">4</div>
                <h2 className="text-xl font-semibold text-gray-900">Format & Structure</h2>
              </div>
              <div className="grid grid-cols-2 md:grid-cols-3 gap-2 text-sm">
                {Object.entries(form.format).map(([key, checked]) => (
                  <label key={key} className="flex items-center gap-2 p-2 rounded-lg border-2 border-gray-200 hover:border-purple-300 cursor-pointer">
                    <input type="checkbox" checked={checked} onChange={(e) => setForm({ ...form, format: { ...form.format, [key]: e.target.checked } })} className="rounded border-gray-300 text-purple-600 focus:ring-purple-500" />
                    <span className="text-gray-800 capitalize">{key.replace(/([A-Z])/g, ' $1').trim()}</span>
                  </label>
                ))}
              </div>
            </div>
          </Card>
        </div>
        <div className="lg:col-span-1">
          <Card className="bg-gradient-to-br from-purple-50 to-pink-50 border-purple-200 h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <h3 className="font-semibold text-gray-900 flex items-center gap-2"><Code className="w-4 h-4" />Format Preview</h3>
              <div className="text-xs text-gray-600">
                <p><strong>Selected:</strong> {formatList || "Default formatting"}</p>
                <div className="mt-2 space-y-1">
                  {form.format.headings && <div className="flex items-center gap-1"><span className="w-2 h-2 bg-purple-400 rounded-full"></span><span>Clear headings</span></div>}
                  {form.format.bullets && <div className="flex items-center gap-1"><span className="w-2 h-2 bg-purple-400 rounded-full"></span><span>Bullet points</span></div>}
                  {form.format.tldr && <div className="flex items-center gap-1"><span className="w-2 h-2 bg-purple-400 rounded-full"></span><span>TL;DR summary</span></div>}
                  {form.format.faq && <div className="flex items-center gap-1"><span className="w-2 h-2 bg-purple-400 rounded-full"></span><span>FAQ section</span></div>}
                  {form.format.summaryBox && <div className="flex items-center gap-1"><span className="w-2 h-2 bg-purple-400 rounded-full"></span><span>Summary box</span></div>}
                </div>
              </div>
            </div>
          </Card>
        </div>
      </div>

      {/* Row 5: Advanced Options (Collapsible) */}
      <Card className="border-2 border-gray-100">
        <div className="space-y-3">
          <button onClick={() => setShowAdvanced(!showAdvanced)} className="flex items-center justify-between w-full text-left">
            <div className="flex items-center gap-3">
              <div className="w-8 h-8 bg-gray-600 text-white rounded-full flex items-center justify-center font-bold text-sm">5</div>
              <h2 className="text-xl font-semibold text-gray-900">Advanced Options</h2>
            </div>
            <ChevronDown className={`w-5 h-5 text-gray-500 transition-transform duration-200 ${showAdvanced ? 'rotate-180' : ''}`} />
          </button>
          {showAdvanced && (
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4 pt-2">
              <div className="space-y-3">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Sources/References</label>
                  <textarea className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" rows={2} value={form.sources} onChange={(e) => setForm({ ...form, sources: e.target.value })} placeholder="URLs, studies, or sources to reference..." />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Brand Voice/Style</label>
                  <textarea className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" rows={2} value={form.brand} onChange={(e) => setForm({ ...form, brand: e.target.value })} placeholder="Describe your brand's voice and style..." />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">SEO Tags</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" value={form.tags} onChange={(e) => setForm({ ...form, tags: e.target.value })} placeholder="tag1, tag2, tag3..." />
                </div>
              </div>
              <div className="space-y-3">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Avoid/Exclude</label>
                  <textarea className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" rows={2} value={form.avoid} onChange={(e) => setForm({ ...form, avoid: e.target.value })} placeholder="Topics, words, or approaches to avoid..." />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Additional Notes</label>
                  <textarea className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" rows={2} value={form.notes} onChange={(e) => setForm({ ...form, notes: e.target.value })} placeholder="Any specific requirements or instructions..." />
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Author Name</label>
                  <input className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-gray-500 focus:border-gray-500 text-sm" value={form.author} onChange={(e) => setForm({ ...form, author: e.target.value })} placeholder="Author byline..." />
                </div>
              </div>
            </div>
          )}
        </div>
      </Card>

      {/* Row 6: Tips & Guidance */}
      <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 items-stretch">
        <div className="lg:col-span-3">
          <Card className="border-2 border-amber-100 bg-gradient-to-br from-amber-50 to-white h-full" bodyClassName="py-2">
            <div className="space-y-2">
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-amber-600 text-white rounded-full flex items-center justify-center font-bold text-sm"><Lightbulb className="w-4 h-4" /></div>
                <h2 className="text-xl font-semibold text-gray-900">Pro Tips for Better Results</h2>
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-sm">
                <div className="space-y-2">
                  <h4 className="font-medium text-gray-900">Topic & Audience</h4>
                  <ul className="space-y-1 text-gray-700">
                    <li>• Be specific about your topic and angle</li>
                    <li>• Define your audience demographics and interests</li>
                    <li>• Include the main benefit or value proposition</li>
                  </ul>
                </div>
                <div className="space-y-2">
                  <h4 className="font-medium text-gray-900">Goals & CTAs</h4>
                  <ul className="space-y-1 text-gray-700">
                    <li>• Specify the exact action you want readers to take</li>
                    <li>• Include links or contact information if relevant</li>
                    <li>• Consider multiple CTAs for different reader types</li>
                  </ul>
                </div>
              </div>
            </div>
          </Card>
        </div>
        <div className="lg:col-span-1">
          <Card className="bg-gradient-to-br from-amber-50 to-orange-50 border-amber-200 h-full" bodyClassName="py-2">
            <div className="space-y-2 text-sm text-gray-700">
              <div className="font-semibold">Advanced tips</div>
              <p>Provide examples, constraints, and desired structure for best results.</p>
            </div>
          </Card>
        </div>
      </div>

      {/* Actions & Results */}
      <div className="flex flex-col sm:flex-row gap-3">
        <button onClick={submitToWebhook} disabled={sending || !isFormReady} className={`flex-1 flex items-center justify-center gap-2 px-6 py-3 rounded-lg font-semibold transition-all duration-200 ${isFormReady && !sending ? "bg-blue-600 hover:bg-blue-700 text-white shadow-lg hover:shadow-xl" : "bg-gray-300 text-gray-500 cursor-not-allowed"}`}>
          {sending ? (<><div className="w-4 h-4 border-2 border-white border-t-transparent rounded-full animate-spin"></div>Creating Content...</>) : (<><Sparkles className="w-4 h-4" />Generate Content</>)}
        </button>
        
        {success && contentResponse && (
          <Card className="border-green-200 bg-green-50">
            <div className="flex items-start gap-3">
              <CheckCircle className="w-5 h-5 text-green-600 flex-shrink-0 mt-0.5" />
              <div className="flex-1">
                <h4 className="font-semibold text-green-800 mb-2">Content Generated Successfully! 🎉</h4>
                <p className="text-green-700 mb-3 text-sm">
                  Your content has been created and is ready for editing.
                </p>
                
                {/* File Details */}
                <div className="bg-white rounded-lg p-3 border border-green-200 mb-3">
                  <h5 className="font-medium text-gray-800 mb-2">Generated Content:</h5>
                  <div className="space-y-2 text-sm">
                    <div><strong>Title:</strong> {contentResponse.title}</div>
                    <div><strong>File:</strong> {contentResponse.fileName}</div>
                    <div><strong>Status:</strong> <span className="text-green-600">{contentResponse.status}</span></div>
                  </div>
                </div>
                
                {/* Action Buttons */}
                <div className="flex gap-3">
                  <button
                    onClick={() => {
                      // Open content in editor
                      const encodedTitle = encodeURIComponent(contentResponse.title);
                      const encodedFileUrl = encodeURIComponent(contentResponse.fileUrl);
                      window.open(`/app/editor?title=${encodedTitle}&fileUrl=${encodedFileUrl}`, '_blank');
                    }}
                    className="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg font-medium transition-colors"
                  >
                    📝 Open in Editor
                  </button>
                  
                  <a
                    href={contentResponse.fileUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg font-medium transition-colors inline-block"
                  >
                    📥 Download File
                  </a>
                </div>
              </div>
            </div>
          </Card>
        )}
        
        {success && !contentResponse && (
          <Card className="border-blue-200 bg-blue-50">
            <div className="flex items-start gap-3">
              <div className="w-5 h-5 bg-blue-500 rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                <span className="text-white text-xs">⏳</span>
              </div>
              <div className="flex-1">
                <h4 className="font-semibold text-blue-800 mb-2">Request Sent Successfully!</h4>
                <p className="text-blue-700 mb-3 text-sm">
                  Your content generation request has been sent to n8n. 
                  Waiting for content to be generated...
                </p>
                <div className="bg-white rounded-lg p-3 border border-blue-200">
                  <p className="text-xs text-gray-600 mb-2">n8n Response:</p>
                  <pre className="text-xs text-gray-800 whitespace-pre-wrap overflow-auto max-h-32">
                    {JSON.stringify(result, null, 2)}
                  </pre>
                </div>
              </div>
            </div>
          </Card>
        )}

        {error && (
          <Card className="border-red-200 bg-red-50">
            <div className="flex items-start gap-3"><div className="w-5 h-5 bg-red-500 rounded-full flex items-center justify-center flex-shrink-0 mt-0.5"><span className="text-white text-xs">!</span></div><div><h4 className="font-semibold text-red-800 mb-1">Generation Failed</h4><p className="text-red-700 text-sm">{error}</p></div></div>
          </Card>
        )}
      </div>

      {/* Removed modal-based bundles in favor of inline Community & Outreach Bundles */}
    </div>
  );
}

