// Subscription and Billing Management Article - app/support/articles/managing-your-subscription-and-billing/page.tsx
"use client";

import React, { useState } from "react";
import { 
  ArrowLeft, 
  Clock, 
  CreditCard, 
  DollarSign, 
  Calendar, 
  AlertCircle, 
  CheckCircle, 
  Info, 
  Star, 
  Package, 
  RefreshCw, 
  Download, 
  Eye, 
  EyeOff, 
  Edit, 
  Trash2, 
  Plus, 
  Shield, 
  Bell, 
  Mail, 
  Phone, 
  ExternalLink, 
  FileText, 
  Settings, 
  Users, 
  Zap, 
  TrendingUp, 
  BarChart3, 
  PieChart, 
  Activity, 
  Target, 
  Award, 
  Bookmark, 
  HelpCircle, 
  MessageCircle, 
  ChevronRight, 
  ChevronDown, 
  Lock, 
  Unlock, 
  Globe, 
  Building, 
  MapPin, 
  Receipt, 
  Calculator, 
  Percent, 
  Timer, 
  PlayCircle, 
  PauseCircle, 
  StopCircle, 
  RotateCcw, 
  ArrowUpCircle, 
  ArrowDownCircle, 
  Wallet, 
  BanknoteIcon as Banknote, 
  CreditCardIcon as Card
} from "lucide-react";

const SubscriptionBillingArticle = () => {
  const [activeSection, setActiveSection] = useState("overview");
  const [expandedFaq, setExpandedFaq] = useState(null);
  const [showPaymentDetails, setShowPaymentDetails] = useState(false);

  const sections = [
    { id: "overview", label: "Overview", icon: Package },
    { id: "plans", label: "Plans & Pricing", icon: Star },
    { id: "billing", label: "Billing Management", icon: CreditCard },
    { id: "payments", label: "Payment Methods", icon: Wallet },
    { id: "invoices", label: "Invoices & History", icon: Receipt },
    { id: "changes", label: "Plan Changes", icon: RefreshCw },
    { id: "troubleshooting", label: "Troubleshooting", icon: HelpCircle },
    { id: "faq", label: "FAQ", icon: MessageCircle }
  ];

  const faqs = [
    {
      id: 1,
      question: "When will I be charged for my subscription?",
      answer: "Your subscription billing cycle begins on the day you first subscribe and renews monthly or annually depending on your chosen plan. For example, if you subscribe on the 15th of the month, you'll be charged on the 15th of each subsequent month. You'll receive an email notification 3 days before each billing cycle."
    },
    {
      id: 2,
      question: "Can I change my plan at any time?",
      answer: "Yes, you can upgrade or downgrade your plan at any time from your account dashboard. Upgrades take effect immediately with prorated billing, while downgrades take effect at the start of your next billing cycle to ensure you don't lose any paid features during your current period."
    },
    {
      id: 3,
      question: "What happens to unused tokens when I change plans?",
      answer: "When upgrading, your unused tokens carry over and you receive additional tokens for the new plan immediately. When downgrading, you keep your current tokens until your next billing cycle, but your monthly allocation will adjust to the new plan level."
    },
    {
      id: 4,
      question: "Do you offer refunds?",
      answer: "We offer a 30-day money-back guarantee for new subscribers. If you're not satisfied within the first 30 days, contact our support team for a full refund. For existing subscribers, we evaluate refund requests on a case-by-case basis, particularly for technical issues or billing errors."
    },
    {
      id: 5,
      question: "Can I pause my subscription temporarily?",
      answer: "Yes, you can pause your subscription for up to 3 months per year. During the pause, you won't be charged, but you also won't have access to token generation. Your unused tokens will be preserved and available when you resume your subscription."
    },
    {
      id: 6,
      question: "What payment methods do you accept?",
      answer: "We accept all major credit cards (Visa, MasterCard, American Express, Discover), PayPal, and bank transfers for annual plans. All payments are processed securely through Stripe with industry-standard encryption and security measures."
    },
    {
      id: 7,
      question: "How do I update my billing information?",
      answer: "You can update your billing information anytime in your account settings under the 'Billing & Plans' section. Changes to payment methods take effect immediately, while billing address changes apply to your next invoice."
    },
    {
      id: 8,
      question: "What happens if my payment fails?",
      answer: "If a payment fails, we'll automatically retry 3 times over 7 days. You'll receive email notifications about failed payments. If all retries fail, your account will be temporarily suspended until payment is resolved, but your data and settings remain safe."
    },
    {
      id: 9,
      question: "Can I get invoices for business expenses?",
      answer: "Yes, all subscribers receive detailed invoices via email after each payment. You can also download invoices anytime from your account dashboard. For businesses needing specific invoice formats or additional documentation, contact our billing team."
    },
    {
      id: 10,
      question: "How do annual subscriptions work?",
      answer: "Annual subscriptions offer significant savings (typically 20% off monthly pricing) and are billed once per year. You receive your full annual token allocation upfront, and unused tokens roll over month to month within your annual period."
    }
  ];

  const toggleFaq = (faqId) => {
    setExpandedFaq(expandedFaq === faqId ? null : faqId);
  };

  return (
    <div className="max-w-5xl mx-auto space-y-6">
      {/* Header */}
      <div className="space-y-4">
        <div className="flex items-center gap-2 text-sm">
          <a href="/support" className="text-blue-600 hover:text-blue-800 transition-colors">Support</a>
          <span className="text-gray-400">/</span>
          <a href="/support/articles" className="text-blue-600 hover:text-blue-800 transition-colors">Articles</a>
          <span className="text-gray-400">/</span>
          <span className="text-gray-600">Subscription & Billing</span>
        </div>

        <div className="text-center space-y-4">
          <div className="inline-flex items-center gap-2 bg-gradient-to-r from-green-50 to-blue-50 text-green-700 px-4 py-2 rounded-full border border-green-200">
            <CreditCard className="w-4 h-4" />
            <span className="font-semibold">Billing Guide</span>
          </div>
          
          <h1 className="text-4xl font-bold text-gray-900 leading-tight">
            Managing Your Subscription and Billing
          </h1>
          
          <p className="text-xl text-gray-600 max-w-3xl mx-auto leading-relaxed">
            Complete guide to managing your AutoWriter subscription, understanding billing cycles, updating payment methods, and optimizing your plan for maximum value.
          </p>
        </div>

        <div className="flex items-center justify-center gap-6 text-sm text-gray-500">
          <div className="flex items-center gap-2">
            <Clock className="w-4 h-4" />
            <span>6 min read</span>
          </div>
          <div className="flex items-center gap-2">
            <Users className="w-4 h-4" />
            <span>All Users</span>
          </div>
          <div className="flex items-center gap-2">
            <Award className="w-4 h-4" />
            <span>Essential Guide</span>
          </div>
          <div className="flex items-center gap-2">
            <Calendar className="w-4 h-4" />
            <span>Updated March 2024</span>
          </div>
        </div>
      </div>

      {/* Quick Navigation */}
      <div className="bg-white border border-gray-200 rounded-lg p-4">
        <h3 className="font-semibold text-gray-900 mb-3">Quick Navigation</h3>
        <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-8 gap-2">
          {sections.map(section => {
            const Icon = section.icon;
            return (
              <button
                key={section.id}
                onClick={() => setActiveSection(section.id)}
                className={`flex items-center gap-2 px-3 py-2 rounded-lg text-sm font-medium transition-colors ${
                  activeSection === section.id
                    ? "bg-blue-600 text-white"
                    : "text-gray-600 hover:text-gray-900 hover:bg-gray-50"
                }`}
              >
                <Icon className="w-3 h-3" />
                <span className="hidden sm:inline">{section.label}</span>
              </button>
            );
          })}
        </div>
      </div>

      {/* Main Content */}
      <div className="bg-white border border-gray-200 rounded-lg">
        
        {/* Overview Section */}
        {activeSection === "overview" && (
          <div className="p-8 space-y-8">
            <div className="space-y-6">
              <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
                <Package className="w-8 h-8 text-blue-600" />
                Subscription & Billing Overview
              </h2>
              
              <div className="prose max-w-none text-lg leading-relaxed">
                <p className="text-gray-700">
                  Managing your AutoWriter subscription and billing is designed to be straightforward and transparent. Our flexible billing system accommodates different business needs while providing clear visibility into your usage, costs, and payment history. Whether you're an individual content creator, a growing business, or an enterprise team, understanding how your subscription works helps you maximize value and avoid any billing surprises.
                </p>
                
                <p className="text-gray-700">
                  AutoWriter operates on a token-based subscription model where you receive a monthly allocation of tokens based on your chosen plan. These tokens are used to generate content, with different content types consuming different amounts of tokens. Our billing system is designed around predictability and flexibility, allowing you to upgrade, downgrade, or modify your subscription as your needs change.
                </p>
                
                <p className="text-gray-700">
                  This comprehensive guide covers everything you need to know about managing your AutoWriter subscription, from understanding billing cycles and payment methods to troubleshooting common issues and optimizing your plan selection. We'll walk through each aspect of subscription management with practical examples and step-by-step instructions to ensure you have complete control over your account.
                </p>
              </div>

              <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
                <div className="bg-blue-50 p-6 rounded-lg border border-blue-200">
                  <h3 className="text-xl font-bold text-blue-900 mb-4 flex items-center gap-2">
                    <Info className="w-6 h-6" />
                    How AutoWriter Billing Works
                  </h3>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Token-Based System</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        Your subscription provides a monthly allocation of tokens. Each piece of content you generate consumes tokens based on length and complexity.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• Blog posts: 800-1,200 tokens average</p>
                        <p>• Newsletters: 600-900 tokens average</p>
                        <p>• Social media posts: 50-150 tokens average</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Monthly Billing Cycles</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        Your billing cycle starts on the day you subscribe and renews monthly. You're charged at the beginning of each cycle and receive your full token allocation immediately.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• Billing date remains consistent each month</p>
                        <p>• Tokens are allocated at cycle start</p>
                        <p>• Unused tokens can roll over (up to 50% of monthly allocation)</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Transparent Pricing</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        All pricing is clearly displayed with no hidden fees. What you see is what you pay, with detailed breakdowns available in your account dashboard.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• No setup fees or hidden charges</p>
                        <p>• Clear per-token pricing for additional purchases</p>
                        <p>• Detailed usage tracking and reporting</p>
                      </div>
                    </div>
                  </div>
                </div>

                <div className="bg-green-50 p-6 rounded-lg border border-green-200">
                  <h3 className="text-xl font-bold text-green-900 mb-4 flex items-center gap-2">
                    <CheckCircle className="w-6 h-6" />
                    Key Benefits of Our Billing System
                  </h3>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Flexible Plan Changes</h4>
                      <p className="text-sm text-green-700 mb-3">
                        Upgrade or downgrade your plan anytime without penalties. Changes are prorated and take effect immediately for upgrades.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• Instant upgrades with immediate token allocation</p>
                        <p>• Downgrades effective at next billing cycle</p>
                        <p>• No cancellation fees or long-term commitments</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Usage Monitoring</h4>
                      <p className="text-sm text-green-700 mb-3">
                        Real-time tracking of your token usage with detailed analytics and alerts to help you optimize your content creation.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• Live token balance updates</p>
                        <p>• Usage alerts at 75% and 90% thresholds</p>
                        <p>• Detailed usage history and patterns</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Secure Payment Processing</h4>
                      <p className="text-sm text-green-700 mb-3">
                        All payments are processed through Stripe with bank-level security. Your payment information is never stored on our servers.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• PCI DSS compliant payment processing</p>
                        <p>• Multiple payment methods supported</p>
                        <p>• Automatic retry for failed payments</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div className="bg-yellow-50 p-6 rounded-lg border border-yellow-200">
                <div className="flex items-start gap-4">
                  <AlertCircle className="w-6 h-6 text-yellow-600 mt-1 flex-shrink-0" />
                  <div>
                    <h3 className="text-lg font-bold text-yellow-800 mb-2">Important Billing Information</h3>
                    <div className="text-yellow-700 leading-relaxed space-y-2">
                      <p>
                        <strong>Billing Date Consistency:</strong> Your billing date remains the same each month based on when you first subscribed. For example, if you subscribe on March 15th, you'll be billed on the 15th of each subsequent month.
                      </p>
                      <p>
                        <strong>Token Rollover Policy:</strong> Unused tokens can roll over to the next month, up to 50% of your monthly allocation. This ensures you don't lose value from tokens you haven't used while preventing excessive accumulation.
                      </p>
                      <p>
                        <strong>Prorated Billing:</strong> When you upgrade your plan mid-cycle, you're only charged the difference for the remaining days in your current billing period. This ensures fair pricing for plan changes.
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Plans & Pricing Section */}
        {activeSection === "plans" && (
          <div className="p-8 space-y-8">
            <div className="space-y-6">
              <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
                <Star className="w-8 h-8 text-purple-600" />
                Plans & Pricing Structure
              </h2>
              
              <div className="prose max-w-none text-lg leading-relaxed">
                <p className="text-gray-700">
                  AutoWriter offers three carefully designed subscription tiers to accommodate different content creation needs and budgets. Each plan provides a specific monthly token allocation, with the flexibility to purchase additional tokens as needed. Our pricing structure is designed to provide excellent value while scaling with your content creation requirements.
                </p>
                
                <p className="text-gray-700">
                  Understanding the differences between plans helps you choose the right tier for your needs and budget. Each plan includes the same core features and content quality, with the primary differences being token allocation, priority support levels, and advanced features like API access and team collaboration tools.
                </p>
              </div>

              <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
                {/* Launch Plan */}
                <div className="bg-blue-50 border border-blue-200 rounded-lg p-6">
                  <div className="text-center mb-6">
                    <h3 className="text-2xl font-bold text-blue-900 mb-2">Launch</h3>
                    <div className="text-4xl font-bold text-blue-900 mb-1">$29</div>
                    <div className="text-sm text-blue-700">per month</div>
                    <div className="bg-blue-600 text-white px-3 py-1 rounded-full text-sm font-medium mt-3 inline-block">
                      Perfect for Individuals
                    </div>
                  </div>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Token Allocation</h4>
                      <div className="text-sm text-blue-700 space-y-1">
                        <p>• 25,000 tokens per month</p>
                        <p>• ~20-30 blog posts or 40-50 newsletters</p>
                        <p>• Up to 12,500 tokens rollover</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Features Included</h4>
                      <div className="text-sm text-blue-700 space-y-1">
                        <p>• All content types (blog, newsletter, social)</p>
                        <p>• Standard support (24-48 hour response)</p>
                        <p>• Basic analytics and usage tracking</p>
                        <p>• Content export and download</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Best For</h4>
                      <div className="text-sm text-blue-700 space-y-1">
                        <p>• Individual bloggers and content creators</p>
                        <p>• Small businesses with moderate content needs</p>
                        <p>• Testing AutoWriter capabilities</p>
                      </div>
                    </div>
                  </div>
                </div>

                {/* Grow Plan */}
                <div className="bg-green-50 border-2 border-green-300 rounded-lg p-6 relative">
                  <div className="absolute -top-3 left-1/2 transform -translate-x-1/2">
                    <span className="bg-green-600 text-white px-4 py-1 rounded-full text-sm font-medium">
                      Most Popular
                    </span>
                  </div>
                  
                  <div className="text-center mb-6">
                    <h3 className="text-2xl font-bold text-green-900 mb-2">Grow</h3>
                    <div className="text-4xl font-bold text-green-900 mb-1">$79</div>
                    <div className="text-sm text-green-700">per month</div>
                    <div className="bg-green-600 text-white px-3 py-1 rounded-full text-sm font-medium mt-3 inline-block">
                      Best Value for Teams
                    </div>
                  </div>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Token Allocation</h4>
                      <div className="text-sm text-green-700 space-y-1">
                        <p>• 75,000 tokens per month</p>
                        <p>• ~60-90 blog posts or 120-150 newsletters</p>
                        <p>• Up to 37,500 tokens rollover</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Features Included</h4>
                      <div className="text-sm text-green-700 space-y-1">
                        <p>• Everything in Launch plan</p>
                        <p>• Priority support (12-24 hour response)</p>
                        <p>• Advanced analytics and insights</p>
                        <p>• API access for integrations</p>
                        <p>• Team collaboration tools</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Best For</h4>
                      <div className="text-sm text-green-700 space-y-1">
                        <p>• Growing businesses and agencies</p>
                        <p>• Content teams and marketing departments</p>
                        <p>• Users needing API integrations</p>
                      </div>
                    </div>
                  </div>
                </div>

                {/* Dominate Plan */}
                <div className="bg-purple-50 border border-purple-200 rounded-lg p-6">
                  <div className="text-center mb-6">
                    <h3 className="text-2xl font-bold text-purple-900 mb-2">Dominate</h3>
                    <div className="text-4xl font-bold text-purple-900 mb-1">$199</div>
                    <div className="text-sm text-purple-700">per month</div>
                    <div className="bg-purple-600 text-white px-3 py-1 rounded-full text-sm font-medium mt-3 inline-block">
                      Enterprise Solution
                    </div>
                  </div>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-purple-100">
                      <h4 className="font-semibold text-purple-800 mb-2">Token Allocation</h4>
                      <div className="text-sm text-purple-700 space-y-1">
                        <p>• 200,000 tokens per month</p>
                        <p>• ~160-240 blog posts or 320-400 newsletters</p>
                        <p>• Up to 100,000 tokens rollover</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-purple-100">
                      <h4 className="font-semibold text-purple-800 mb-2">Features Included</h4>
                      <div className="text-sm text-purple-700 space-y-1">
                        <p>• Everything in Grow plan</p>
                        <p>• Premium support (4-12 hour response)</p>
                        <p>• Advanced team management</p>
                        <p>• Custom integrations and webhooks</p>
                        <p>• Dedicated account manager</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-purple-100">
                      <h4 className="font-semibold text-purple-800 mb-2">Best For</h4>
                      <div className="text-sm text-purple-700 space-y-1">
                        <p>• Large enterprises and agencies</p>
                        <p>• High-volume content operations</p>
                        <p>• Organizations needing custom solutions</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div className="bg-gray-50 p-6 rounded-lg">
                <h3 className="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
                  <Calculator className="w-6 h-6 text-blue-600" />
                  Additional Token Pricing
                </h3>
                
                <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                  <div className="bg-white p-4 rounded border">
                    <h4 className="font-semibold text-gray-800 mb-2">Launch Plan Add-ons</h4>
                    <div className="text-sm text-gray-700 space-y-1">
                      <p>• 5,000 tokens: $12</p>
                      <p>• 10,000 tokens: $22</p>
                      <p>• 25,000 tokens: $50</p>
                    </div>
                  </div>
                  
                  <div className="bg-white p-4 rounded border">
                    <h4 className="font-semibold text-gray-800 mb-2">Grow Plan Add-ons</h4>
                    <div className="text-sm text-gray-700 space-y-1">
                      <p>• 10,000 tokens: $18</p>
                      <p>• 25,000 tokens: $42</p>
                      <p>• 50,000 tokens: $80</p>
                    </div>
                  </div>
                  
                  <div className="bg-white p-4 rounded border">
                    <h4 className="font-semibold text-gray-800 mb-2">Dominate Plan Add-ons</h4>
                    <div className="text-sm text-gray-700 space-y-1">
                      <p>• 25,000 tokens: $35</p>
                      <p>• 50,000 tokens: $65</p>
                      <p>• 100,000 tokens: $120</p>
                    </div>
                  </div>
                </div>
                
                <div className="mt-4 p-4 bg-blue-50 rounded border border-blue-200">
                  <p className="text-sm text-blue-700">
                    <strong>Note:</strong> Additional tokens are valid for 12 months from purchase date and can be used across billing cycles. Volume discounts are available for purchases over 100,000 tokens.
                  </p>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Billing Management Section */}
        {activeSection === "billing" && (
          <div className="p-8 space-y-8">
            <div className="space-y-6">
              <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
                <CreditCard className="w-8 h-8 text-green-600" />
                Billing Management
              </h2>
              
              <div className="prose max-w-none text-lg leading-relaxed">
                <p className="text-gray-700">
                  Managing your AutoWriter billing is straightforward and transparent. Your account dashboard provides complete visibility into your billing cycle, payment history, and upcoming charges. Understanding how billing works helps you plan your content creation and budget effectively while avoiding any surprises.
                </p>
                
                <p className="text-gray-700">
                  AutoWriter uses a predictable monthly billing cycle that begins on the day you first subscribe. This means if you subscribe on the 15th of any month, you'll be charged on the 15th of each subsequent month. This consistency makes it easy to plan your budget and understand when charges will occur.
                </p>
              </div>

              <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
                <div className="bg-green-50 p-6 rounded-lg border border-green-200">
                  <h3 className="text-xl font-bold text-green-900 mb-4 flex items-center gap-2">
                    <Calendar className="w-6 h-6" />
                    Understanding Your Billing Cycle
                  </h3>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Billing Date</h4>
                      <p className="text-sm text-green-700 mb-3">
                        Your billing date is set when you first subscribe and remains consistent each month. This date determines when you're charged and when you receive your monthly token allocation.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• Billing occurs at the same date each month</p>
                        <p>• Tokens are allocated immediately upon payment</p>
                        <p>• Email notifications sent 3 days before billing</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Token Allocation</h4>
                      <p className="text-sm text-green-700 mb-3">
                        Your full monthly token allocation is provided at the start of each billing cycle, regardless of when during the month you use them.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• Full allocation available immediately</p>
                        <p>• Unused tokens can roll over (up to 50% limit)</p>
                        <p>• Additional tokens can be purchased anytime</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-green-100">
                      <h4 className="font-semibold text-green-800 mb-2">Prorated Billing</h4>
                      <p className="text-sm text-green-700 mb-3">
                        When you upgrade your plan mid-cycle, you're only charged the prorated difference for the remaining days in your current billing period.
                      </p>
                      <div className="text-xs text-green-600 space-y-1">
                        <p>• Upgrades: Immediate effect with prorated charge</p>
                        <p>• Downgrades: Effective at next billing cycle</p>
                        <p>• Fair pricing based on actual usage period</p>
                      </div>
                    </div>
                  </div>
                </div>

                <div className="bg-blue-50 p-6 rounded-lg border border-blue-200">
                  <h3 className="text-xl font-bold text-blue-900 mb-4 flex items-center gap-2">
                    <Bell className="w-6 h-6" />
                    Billing Notifications & Alerts
                  </h3>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Pre-Billing Notifications</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        Receive email notifications 3 days before your billing date to ensure you're prepared for upcoming charges and can update payment methods if needed.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• 3-day advance notice via email</p>
                        <p>• Includes billing amount and date</p>
                        <p>• Links to update payment methods</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Payment Confirmations</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        Immediate email confirmation when payments are processed successfully, including receipt details and updated account information.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• Instant payment confirmation</p>
                        <p>• Detailed receipt with breakdown</p>
                        <p>• Updated token balance information</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-blue-100">
                      <h4 className="font-semibold text-blue-800 mb-2">Failed Payment Alerts</h4>
                      <p className="text-sm text-blue-700 mb-3">
                        Immediate notification if a payment fails, with clear instructions on how to resolve the issue and prevent service interruption.
                      </p>
                      <div className="text-xs text-blue-600 space-y-1">
                        <p>• Instant failure notification</p>
                        <p>• Clear resolution instructions</p>
                        <p>• Automatic retry schedule information</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div className="bg-orange-50 p-6 rounded-lg border border-orange-200">
                <h3 className="text-xl font-bold text-orange-900 mb-4 flex items-center gap-2">
                  <Settings className="w-6 h-6" />
                  Managing Billing Settings
                </h3>
                
                <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div className="space-y-4">
                    <h4 className="font-semibold text-orange-800">Billing Information Updates</h4>
                    <div className="text-sm text-orange-700 space-y-2">
                      <p>You can update your billing information anytime from your account dashboard. Changes to payment methods take effect immediately, while billing address changes apply to your next invoice.</p>
                      <p>To update billing information: Go to Account → Billing & Plans → Payment Methods → Edit. All changes are saved automatically and confirmed via email.</p>
                    </div>
                    
                    <h4 className="font-semibold text-orange-800">Notification Preferences</h4>
                    <div className="text-sm text-orange-700 space-y-2">
                      <p>Customize which billing notifications you receive and how you receive them. You can choose email, SMS, or both for different types of billing events.</p>
                      <p>Access notification settings: Account → Settings → Notifications → Billing Preferences. Changes take effect immediately.</p>
                    </div>
                  </div>
                  
                  <div className="space-y-4">
                    <h4 className="font-semibold text-orange-800">Billing Address Management</h4>
                    <div className="text-sm text-orange-700 space-y-2">
                      <p>Keep your billing address current for accurate invoicing and tax calculations. Address changes apply to your next billing cycle.</p>
                      <p>For businesses requiring specific invoice formats or additional documentation, contact our billing team for custom arrangements.</p>
                    </div>
                    
                    <h4 className="font-semibold text-orange-800">Tax Information</h4>
                    <div className="text-sm text-orange-700 space-y-2">
                      <p>Taxes are calculated based on your billing address and local regulations. VAT is automatically applied for EU customers where applicable.</p>
                      <p>Tax-exempt organizations can contact support with proper documentation to have taxes removed from future invoices.</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Continue with other sections... */}
        {/* For brevity, I'll include the remaining sections in a condensed format */}
        
        {activeSection === "payments" && (
          <div className="p-8 space-y-8">
            <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
              <Wallet className="w-8 h-8 text-blue-600" />
              Payment Methods & Security
            </h2>
            
            <div className="prose max-w-none text-lg leading-relaxed">
              <p className="text-gray-700">
                AutoWriter accepts multiple payment methods to accommodate different preferences and business requirements. All payments are processed through Stripe, a leading payment processor that maintains the highest security standards and compliance certifications.
              </p>
            </div>

            <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <div className="bg-blue-50 p-6 rounded-lg border border-blue-200">
                <h3 className="text-xl font-bold text-blue-900 mb-4">Accepted Payment Methods</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">Credit & Debit Cards</h4>
                    <p className="text-sm text-blue-700">Visa, MasterCard, American Express, and Discover cards are accepted worldwide with instant processing.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">PayPal</h4>
                    <p className="text-sm text-blue-700">PayPal payments are supported for added convenience and security, with instant account activation.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">Bank Transfers</h4>
                    <p className="text-sm text-blue-700">ACH and wire transfers available for annual subscriptions and large token purchases.</p>
                  </div>
                </div>
              </div>

              <div className="bg-green-50 p-6 rounded-lg border border-green-200">
                <h3 className="text-xl font-bold text-green-900 mb-4">Security & Compliance</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">PCI DSS Compliance</h4>
                    <p className="text-sm text-green-700">All payment processing meets PCI DSS Level 1 compliance standards for maximum security.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">Data Protection</h4>
                    <p className="text-sm text-green-700">Payment information is never stored on our servers and is encrypted during transmission.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">Fraud Protection</h4>
                    <p className="text-sm text-green-700">Advanced fraud detection and prevention systems protect against unauthorized transactions.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeSection === "invoices" && (
          <div className="p-8 space-y-8">
            <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
              <Receipt className="w-8 h-8 text-purple-600" />
              Invoices & Payment History
            </h2>
            
            <div className="prose max-w-none text-lg leading-relaxed">
              <p className="text-gray-700">
                AutoWriter provides detailed invoices and comprehensive payment history to help you track expenses and manage your budget. All invoices are automatically generated and can be downloaded for your records or expense reporting.
              </p>
            </div>

            <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <div className="bg-purple-50 p-6 rounded-lg border border-purple-200">
                <h3 className="text-xl font-bold text-purple-900 mb-4">Invoice Features</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-purple-800 mb-2">Detailed Breakdowns</h4>
                    <p className="text-sm text-purple-700">Every invoice includes itemized charges, tax calculations, and payment method details.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-purple-800 mb-2">Multiple Formats</h4>
                    <p className="text-sm text-purple-700">Download invoices as PDF or CSV for easy integration with accounting systems.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-purple-800 mb-2">Business Information</h4>
                    <p className="text-sm text-purple-700">Invoices include your business information and can be customized for corporate requirements.</p>
                  </div>
                </div>
              </div>

              <div className="bg-gray-50 p-6 rounded-lg border border-gray-200">
                <h3 className="text-xl font-bold text-gray-900 mb-4">Payment History</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-gray-800 mb-2">Complete Transaction Log</h4>
                    <p className="text-sm text-gray-700">View all payments, refunds, and adjustments with detailed transaction information.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-gray-800 mb-2">Export Capabilities</h4>
                    <p className="text-sm text-gray-700">Export payment history for accounting purposes or expense reporting.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-gray-800 mb-2">Search & Filter</h4>
                    <p className="text-sm text-gray-700">Find specific transactions using date ranges, amounts, or transaction types.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeSection === "changes" && (
          <div className="p-8 space-y-8">
            <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
              <RefreshCw className="w-8 h-8 text-orange-600" />
              Plan Changes & Modifications
            </h2>
            
            <div className="prose max-w-none text-lg leading-relaxed">
              <p className="text-gray-700">
                AutoWriter makes it easy to change your subscription plan as your needs evolve. Whether you need to upgrade for more tokens or downgrade to reduce costs, plan changes are handled smoothly with fair pricing and no penalties.
              </p>
            </div>

            <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <div className="bg-green-50 p-6 rounded-lg border border-green-200">
                <h3 className="text-xl font-bold text-green-900 mb-4">Upgrading Your Plan</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">Immediate Effect</h4>
                    <p className="text-sm text-green-700">Upgrades take effect immediately with instant access to additional tokens and features.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">Prorated Billing</h4>
                    <p className="text-sm text-green-700">You're only charged the difference for the remaining days in your current billing cycle.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-green-800 mb-2">Token Allocation</h4>
                    <p className="text-sm text-green-700">Receive the full token difference immediately upon upgrade completion.</p>
                  </div>
                </div>
              </div>

              <div className="bg-blue-50 p-6 rounded-lg border border-blue-200">
                <h3 className="text-xl font-bold text-blue-900 mb-4">Downgrading Your Plan</h3>
                <div className="space-y-4">
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">Next Cycle Effect</h4>
                    <p className="text-sm text-blue-700">Downgrades take effect at your next billing cycle to ensure you don't lose paid features.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">Token Preservation</h4>
                    <p className="text-sm text-blue-700">Keep your current tokens until the downgrade takes effect at your next billing date.</p>
                  </div>
                  <div className="bg-white p-4 rounded">
                    <h4 className="font-semibold text-blue-800 mb-2">Feature Access</h4>
                    <p className="text-sm text-blue-700">Continue using all current plan features until your next billing cycle begins.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeSection === "troubleshooting" && (
          <div className="p-8 space-y-8">
            <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
              <HelpCircle className="w-8 h-8 text-red-600" />
              Billing Troubleshooting
            </h2>
            
            <div className="prose max-w-none text-lg leading-relaxed">
              <p className="text-gray-700">
                Most billing issues can be resolved quickly using the solutions below. If you continue to experience problems after trying these steps, our support team is available to help resolve any billing concerns.
              </p>
            </div>

            <div className="space-y-6">
              <div className="bg-red-50 p-6 rounded-lg border border-red-200">
                <h3 className="text-xl font-bold text-red-900 mb-4">Common Issues & Solutions</h3>
                
                <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-red-100">
                      <h4 className="font-semibold text-red-800 mb-2">Payment Declined</h4>
                      <div className="text-sm text-red-700 space-y-1">
                        <p>• Check card expiration date and CVV</p>
                        <p>• Verify billing address matches card</p>
                        <p>• Contact your bank about international charges</p>
                        <p>• Try a different payment method</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-red-100">
                      <h4 className="font-semibold text-red-800 mb-2">Incorrect Billing Amount</h4>
                      <div className="text-sm text-red-700 space-y-1">
                        <p>• Check for mid-cycle plan changes</p>
                        <p>• Review additional token purchases</p>
                        <p>• Verify tax calculations for your region</p>
                        <p>• Contact support for billing review</p>
                      </div>
                    </div>
                  </div>
                  
                  <div className="space-y-4">
                    <div className="bg-white p-4 rounded border border-red-100">
                      <h4 className="font-semibold text-red-800 mb-2">Missing Invoice</h4>
                      <div className="text-sm text-red-700 space-y-1">
                        <p>• Check spam/junk email folders</p>
                        <p>• Download from account dashboard</p>
                        <p>• Verify email address in account settings</p>
                        <p>• Request resend from support</p>
                      </div>
                    </div>
                    
                    <div className="bg-white p-4 rounded border border-red-100">
                      <h4 className="font-semibold text-red-800 mb-2">Account Suspended</h4>
                      <div className="text-sm text-red-700 space-y-1">
                        <p>• Update payment method immediately</p>
                        <p>• Pay any outstanding balance</p>
                        <p>• Contact support for reactivation</p>
                        <p>• Review failed payment notifications</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeSection === "faq" && (
          <div className="p-8 space-y-8">
            <h2 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
              <MessageCircle className="w-8 h-8 text-blue-600" />
              Frequently Asked Questions
            </h2>
            
            <div className="space-y-4">
              {faqs.map(faq => (
                <div key={faq.id} className="bg-white border border-gray-200 rounded-lg">
                  <button
                    onClick={() => toggleFaq(faq.id)}
                    className="w-full flex items-center justify-between p-4 text-left hover:bg-gray-50 transition-colors"
                  >
                    <span className="font-semibold text-gray-900">{faq.question}</span>
                    {expandedFaq === faq.id ? (
                      <ChevronDown className="w-5 h-5 text-gray-500" />
                    ) : (
                      <ChevronRight className="w-5 h-5 text-gray-500" />
                    )}
                  </button>
                  
                  {expandedFaq === faq.id && (
                    <div className="px-4 pb-4">
                      <p className="text-gray-700 leading-relaxed">{faq.answer}</p>
                    </div>
                  )}
                </div>
              ))}
            </div>
          </div>
        )}
      </div>

      {/* Bottom Navigation */}
      <div className="bg-white border border-gray-200 rounded-lg p-6">
        <div className="flex flex-col lg:flex-row items-center justify-between gap-6">
          <div className="text-center lg:text-left">
            <h3 className="text-lg font-bold text-gray-900 mb-2">Need Additional Help?</h3>
            <p className="text-gray-600">Our billing support team is available to help with any subscription or payment questions.</p>
          </div>
          
          <div className="flex flex-col sm:flex-row gap-3">
            <a 
              href="/support" 
              className="inline-flex items-center gap-2 px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors"
            >
              <ArrowLeft className="w-4 h-4" />
              Back to Support
            </a>
            <a 
              href="/support/contact" 
              className="inline-flex items-center gap-2 bg-blue-600 text-white px-6 py-3 rounded-lg font-medium hover:bg-blue-700 transition-colors"
            >
              <MessageCircle className="w-4 h-4" />
              Contact Billing Support
            </a>
          </div>
        </div>
      </div>
    </div>
  );
};

export default SubscriptionBillingArticle;

