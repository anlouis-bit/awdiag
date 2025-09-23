// Feature Request Page - app/support/feature-request/page.tsx
"use client";

import React, { useState } from "react";
import Card from "@/components/Card";
import { 
  Lightbulb, 
  Send, 
  ArrowLeft, 
  CheckCircle,
  Star,
  Users,
  Target,
  Zap,
  TrendingUp,
  Clock,
  Info
} from "lucide-react";

const PRIORITY_LEVELS = [
  { value: "low", label: "Nice to Have", description: "Would be helpful but not essential", color: "text-gray-600 bg-gray-50 border-gray-200", icon: Clock },
  { value: "medium", label: "Important", description: "Would significantly improve my workflow", color: "text-blue-600 bg-blue-50 border-blue-200", icon: TrendingUp },
  { value: "high", label: "Critical", description: "Essential for my use case", color: "text-orange-600 bg-orange-50 border-orange-200", icon: Zap },
  { value: "urgent", label: "Blocking", description: "Prevents me from using AutoWriter effectively", color: "text-red-600 bg-red-50 border-red-200", icon: Target }
];

const FEATURE_CATEGORIES = [
  "Content Generation",
  "User Interface",
  "Templates & Formats",
  "Integrations",
  "Analytics & Reporting",
  "Collaboration",
  "Mobile Experience",
  "API & Automation",
  "Other"
];

const USE_CASES = [
  "Personal Blogging",
  "Business Marketing",
  "Content Agency",
  "E-commerce",
  "Education",
  "Non-profit",
  "Enterprise",
  "Other"
];

export default function FeatureRequestPage() {
  const [form, setForm] = useState({
    title: "",
    category: "",
    priority: "",
    useCase: "",
    description: "",
    problemStatement: "",
    proposedSolution: "",
    alternatives: "",
    additionalContext: "",
    email: "",
    name: "",
    userCount: ""
  });

  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isSubmitted, setIsSubmitted] = useState(false);

  const handleInputChange = (field: string, value: string) => {
    setForm(prev => ({ ...prev, [field]: value }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsSubmitting(true);
    
    // Simulate API call
    await new Promise(resolve => setTimeout(resolve, 2000));
    
    setIsSubmitting(false);
    setIsSubmitted(true);
  };

  const isFormValid = form.title && form.category && form.priority && form.description && form.email;

  if (isSubmitted) {
    return (
      <div className="max-w-4xl mx-auto space-y-6">
        <Card className="border-green-200 bg-green-50">
          <div className="text-center py-12">
            <div className="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-6">
              <CheckCircle className="w-8 h-8 text-green-600" />
            </div>
            <h2 className="text-2xl font-bold text-green-800 mb-4">Feature Request Submitted!</h2>
            <p className="text-green-700 mb-6 max-w-md mx-auto">
              Thank you for helping shape the future of AutoWriter. We've received your feature request and will review it carefully.
            </p>
            <div className="bg-green-100 p-4 rounded-lg mb-6 text-left max-w-md mx-auto">
              <p className="text-sm text-green-800 font-medium mb-2">What happens next:</p>
              <ul className="text-sm text-green-700 space-y-1">
                <li>• Our team will review your request</li>
                <li>• Popular requests get prioritized</li>
                <li>• You'll be notified of status updates</li>
                <li>• We may reach out for clarification</li>
              </ul>
            </div>
            <div className="flex flex-col sm:flex-row gap-3 justify-center">
              <a 
                href="/support" 
                className="inline-flex items-center gap-2 bg-green-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-green-700 transition-colors"
              >
                <ArrowLeft className="w-4 h-4" />
                Back to Support
              </a>
              <button 
                onClick={() => {
                  setIsSubmitted(false);
                  setForm({
                    title: "", category: "", priority: "", useCase: "", description: "",
                    problemStatement: "", proposedSolution: "", alternatives: "", additionalContext: "",
                    email: "", name: "", userCount: ""
                  });
                }}
                className="inline-flex items-center gap-2 border-2 border-green-300 text-green-700 px-6 py-3 rounded-lg font-semibold hover:bg-green-50 transition-colors"
              >
                <Lightbulb className="w-4 h-4" />
                Submit Another Request
              </button>
            </div>
          </div>
        </Card>
      </div>
    );
  }

  return (
    <div className="max-w-4xl mx-auto space-y-6">
      {/* Header */}
      <div className="text-center space-y-3">
        <div className="inline-flex items-center gap-2 bg-blue-50 text-blue-700 px-4 py-2 rounded-full">
          <Lightbulb className="w-4 h-4" />
          <span className="font-semibold">Feature Request</span>
        </div>
        <h1 className="text-3xl font-bold text-gray-900">Request a Feature</h1>
        <p className="text-lg text-gray-600 max-w-2xl mx-auto">
          Have an idea to make AutoWriter even better? We'd love to hear it! 
          Your feedback helps us build features that matter most to our users.
        </p>
      </div>

      {/* Navigation */}
      <div className="flex items-center gap-2 text-sm">
        <a href="/support" className="text-blue-600 hover:text-blue-800 transition-colors">Support</a>
        <span className="text-gray-400">/</span>
        <span className="text-gray-600">Feature Request</span>
      </div>

      <form onSubmit={handleSubmit} className="space-y-6">
        {/* Basic Information */}
        <Card>
          <div className="space-y-4">
            <h3 className="text-lg font-semibold text-gray-900 flex items-center gap-2">
              <Info className="w-5 h-5 text-blue-600" />
              Basic Information
            </h3>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Your Name</label>
                <input 
                  type="text"
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                  value={form.name} 
                  onChange={(e) => handleInputChange('name', e.target.value)} 
                  placeholder="Your full name"
                />
              </div>

              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Email Address *</label>
                <input 
                  type="email"
                  required
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                  value={form.email} 
                  onChange={(e) => handleInputChange('email', e.target.value)} 
                  placeholder="your@email.com"
                />
              </div>
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Feature Title *</label>
              <input 
                type="text"
                required
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                value={form.title} 
                onChange={(e) => handleInputChange('title', e.target.value)} 
                placeholder="Brief, descriptive title of the feature"
              />
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Category *</label>
                <select 
                  required
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  value={form.category} 
                  onChange={(e) => handleInputChange('category', e.target.value)}
                >
                  <option value="">Select category</option>
                  {FEATURE_CATEGORIES.map(category => (
                    <option key={category} value={category}>{category}</option>
                  ))}
                </select>
              </div>

              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Priority *</label>
                <select 
                  required
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  value={form.priority} 
                  onChange={(e) => handleInputChange('priority', e.target.value)}
                >
                  <option value="">Select priority</option>
                  {PRIORITY_LEVELS.map(level => (
                    <option key={level.value} value={level.value}>{level.label}</option>
                  ))}
                </select>
              </div>

              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Use Case</label>
                <select 
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  value={form.useCase} 
                  onChange={(e) => handleInputChange('useCase', e.target.value)}
                >
                  <option value="">Select use case</option>
                  {USE_CASES.map(useCase => (
                    <option key={useCase} value={useCase}>{useCase}</option>
                  ))}
                </select>
              </div>
            </div>

            {form.priority && (
              <div className={`p-3 rounded-lg border ${PRIORITY_LEVELS.find(l => l.value === form.priority)?.color}`}>
                <div className="flex items-center gap-2">
                  {React.createElement(PRIORITY_LEVELS.find(l => l.value === form.priority)?.icon || Clock, { className: "w-4 h-4" })}
                  <p className="text-sm font-medium">
                    {PRIORITY_LEVELS.find(l => l.value === form.priority)?.label} Priority
                  </p>
                </div>
                <p className="text-xs mt-1">
                  {PRIORITY_LEVELS.find(l => l.value === form.priority)?.description}
                </p>
              </div>
            )}
          </div>
        </Card>

        {/* Feature Details */}
        <Card>
          <div className="space-y-4">
            <h3 className="text-lg font-semibold text-gray-900 flex items-center gap-2">
              <Lightbulb className="w-5 h-5 text-yellow-600" />
              Feature Details
            </h3>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Feature Description *</label>
              <textarea 
                required
                rows={4}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.description} 
                onChange={(e) => handleInputChange('description', e.target.value)} 
                placeholder="Describe the feature you'd like to see. What should it do? How should it work?"
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Problem Statement</label>
              <textarea 
                rows={3}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.problemStatement} 
                onChange={(e) => handleInputChange('problemStatement', e.target.value)} 
                placeholder="What problem does this feature solve? What pain point are you experiencing?"
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Proposed Solution</label>
              <textarea 
                rows={4}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.proposedSolution} 
                onChange={(e) => handleInputChange('proposedSolution', e.target.value)} 
                placeholder="How do you envision this feature working? Include specific details about functionality, UI, or workflow."
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Current Alternatives</label>
              <textarea 
                rows={2}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.alternatives} 
                onChange={(e) => handleInputChange('alternatives', e.target.value)} 
                placeholder="How do you currently work around this limitation? What tools do you use instead?"
              />
            </div>
          </div>
        </Card>

        {/* Impact & Context */}
        <Card>
          <div className="space-y-4">
            <h3 className="text-lg font-semibold text-gray-900 flex items-center gap-2">
              <Users className="w-5 h-5 text-green-600" />
              Impact & Context
            </h3>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Who Would Benefit?</label>
              <input 
                type="text"
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                value={form.userCount} 
                onChange={(e) => handleInputChange('userCount', e.target.value)} 
                placeholder="e.g., All users, Content creators, Enterprise customers, etc."
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Additional Context</label>
              <textarea 
                rows={3}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.additionalContext} 
                onChange={(e) => handleInputChange('additionalContext', e.target.value)} 
                placeholder="Any other relevant information, examples, or references that might help us understand your request better."
              />
            </div>

            <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
              <div className="flex items-start gap-2">
                <Star className="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" />
                <div className="text-sm text-blue-800">
                  <p className="font-medium mb-1">Pro Tips for Better Feature Requests:</p>
                  <ul className="space-y-1 text-blue-700 text-xs">
                    <li>• Focus on the problem, not just the solution</li>
                    <li>• Include specific use cases and examples</li>
                    <li>• Explain how it would improve your workflow</li>
                    <li>• Consider how other users might benefit</li>
                  </ul>
                </div>
              </div>
            </div>
          </div>
        </Card>

        {/* Submit */}
        <Card>
          <div className="flex flex-col sm:flex-row gap-4 items-center justify-between">
            <div className="flex items-start gap-2">
              <Info className="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" />
              <div className="text-sm text-gray-600">
                <p className="font-medium mb-1">Before submitting:</p>
                <ul className="space-y-1 text-xs">
                  <li>• Check if this feature already exists</li>
                  <li>• Be specific about your use case and workflow</li>
                  <li>• Provide clear use cases and benefits</li>
                </ul>
              </div>
            </div>

            <div className="flex gap-3">
              <a 
                href="/support" 
                className="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-semibold hover:bg-gray-50 transition-colors"
              >
                Cancel
              </a>
              <button
                type="submit"
                disabled={!isFormValid || isSubmitting}
                className={`flex items-center gap-2 px-6 py-3 rounded-lg font-semibold transition-colors ${
                  isFormValid && !isSubmitting
                    ? "bg-blue-600 hover:bg-blue-700 text-white"
                    : "bg-gray-300 text-gray-500 cursor-not-allowed"
                }`}
              >
                {isSubmitting ? (
                  <>
                    <div className="w-4 h-4 border-2 border-white border-t-transparent rounded-full animate-spin"></div>
                    Submitting...
                  </>
                ) : (
                  <>
                    <Send className="w-4 h-4" />
                    Submit Feature Request
                  </>
                )}
              </button>
            </div>
          </div>
        </Card>
      </form>
    </div>
  );
}

