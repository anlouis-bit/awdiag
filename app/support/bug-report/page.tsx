// Bug Report Page - app/support/bug-report/page.tsx
"use client";

import React, { useState } from "react";
import Card from "@/components/Card";
import { 
  Bug, 
  AlertTriangle, 
  Send, 
  ArrowLeft, 
  CheckCircle,
  Upload,
  X,
  Info,
  Zap,
  Clock,
  AlertCircle
} from "lucide-react";

const SEVERITY_LEVELS = [
  { value: "low", label: "Low", description: "Minor issue, doesn't affect core functionality", color: "text-green-600 bg-green-50 border-green-200" },
  { value: "medium", label: "Medium", description: "Affects some functionality but has workarounds", color: "text-yellow-600 bg-yellow-50 border-yellow-200" },
  { value: "high", label: "High", description: "Significantly impacts functionality", color: "text-orange-600 bg-orange-50 border-orange-200" },
  { value: "critical", label: "Critical", description: "Blocks core functionality or causes data loss", color: "text-red-600 bg-red-50 border-red-200" }
];

const BUG_CATEGORIES = [
  "Content Generation",
  "User Interface",
  "Authentication",
  "File Downloads",
  "Payment/Billing",
  "Performance",
  "Mobile/Responsive",
  "Other"
];

export default function BugReportPage() {
  const [form, setForm] = useState({
    title: "",
    category: "",
    severity: "",
    description: "",
    stepsToReproduce: "",
    expectedBehavior: "",
    actualBehavior: "",
    browserInfo: "",
    additionalInfo: "",
    email: "",
    name: ""
  });

  const [attachments, setAttachments] = useState<File[]>([]);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isSubmitted, setIsSubmitted] = useState(false);

  const handleInputChange = (field: string, value: string) => {
    setForm(prev => ({ ...prev, [field]: value }));
  };

  const handleFileUpload = (event: React.ChangeEvent<HTMLInputElement>) => {
    const files = Array.from(event.target.files || []);
    setAttachments(prev => [...prev, ...files].slice(0, 5)); // Max 5 files
  };

  const removeAttachment = (index: number) => {
    setAttachments(prev => prev.filter((_, i) => i !== index));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsSubmitting(true);
    
    // Simulate API call
    await new Promise(resolve => setTimeout(resolve, 2000));
    
    setIsSubmitting(false);
    setIsSubmitted(true);
  };

  const isFormValid = form.title && form.category && form.severity && form.description && form.email;

  if (isSubmitted) {
    return (
      <div className="max-w-4xl mx-auto space-y-6">
        <Card className="border-green-200 bg-green-50">
          <div className="text-center py-12">
            <div className="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-6">
              <CheckCircle className="w-8 h-8 text-green-600" />
            </div>
            <h2 className="text-2xl font-bold text-green-800 mb-4">Bug Report Submitted!</h2>
            <p className="text-green-700 mb-6 max-w-md mx-auto">
              Thank you for helping us improve AutoWriter. We've received your bug report and will investigate it promptly.
            </p>
            <div className="bg-green-100 p-4 rounded-lg mb-6 text-left max-w-md mx-auto">
              <p className="text-sm text-green-800 font-medium mb-2">What happens next:</p>
              <ul className="text-sm text-green-700 space-y-1">
                <li>• We'll review your report within 24 hours</li>
                <li>• You'll receive email updates on progress</li>
                <li>• Critical bugs get priority attention</li>
                <li>• We may contact you for additional details</li>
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
                    title: "", category: "", severity: "", description: "", stepsToReproduce: "",
                    expectedBehavior: "", actualBehavior: "", browserInfo: "", additionalInfo: "",
                    email: "", name: ""
                  });
                  setAttachments([]);
                }}
                className="inline-flex items-center gap-2 border-2 border-green-300 text-green-700 px-6 py-3 rounded-lg font-semibold hover:bg-green-50 transition-colors"
              >
                <Bug className="w-4 h-4" />
                Report Another Bug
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
        <div className="inline-flex items-center gap-2 bg-red-50 text-red-700 px-4 py-2 rounded-full">
          <Bug className="w-4 h-4" />
          <span className="font-semibold">Bug Report</span>
        </div>
        <h1 className="text-3xl font-bold text-gray-900">Report a Bug</h1>
        <p className="text-lg text-gray-600 max-w-2xl mx-auto">
          Help us improve AutoWriter by reporting any issues you encounter. 
          The more details you provide, the faster we can fix it.
        </p>
      </div>

      {/* Navigation */}
      <div className="flex items-center gap-2 text-sm">
        <a href="/support" className="text-blue-600 hover:text-blue-800 transition-colors">Support</a>
        <span className="text-gray-400">/</span>
        <span className="text-gray-600">Bug Report</span>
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
              <label className="text-sm font-medium text-gray-700">Bug Title *</label>
              <input 
                type="text"
                required
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                value={form.title} 
                onChange={(e) => handleInputChange('title', e.target.value)} 
                placeholder="Brief, descriptive title of the bug"
              />
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Category *</label>
                <select 
                  required
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  value={form.category} 
                  onChange={(e) => handleInputChange('category', e.target.value)}
                >
                  <option value="">Select category</option>
                  {BUG_CATEGORIES.map(category => (
                    <option key={category} value={category}>{category}</option>
                  ))}
                </select>
              </div>

              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Severity *</label>
                <select 
                  required
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  value={form.severity} 
                  onChange={(e) => handleInputChange('severity', e.target.value)}
                >
                  <option value="">Select severity</option>
                  {SEVERITY_LEVELS.map(level => (
                    <option key={level.value} value={level.value}>{level.label}</option>
                  ))}
                </select>
              </div>
            </div>

            {form.severity && (
              <div className={`p-3 rounded-lg border ${SEVERITY_LEVELS.find(l => l.value === form.severity)?.color}`}>
                <p className="text-sm font-medium">
                  {SEVERITY_LEVELS.find(l => l.value === form.severity)?.label} Priority
                </p>
                <p className="text-xs mt-1">
                  {SEVERITY_LEVELS.find(l => l.value === form.severity)?.description}
                </p>
              </div>
            )}
          </div>
        </Card>

        {/* Bug Details */}
        <Card>
          <div className="space-y-4">
            <h3 className="text-lg font-semibold text-gray-900 flex items-center gap-2">
              <AlertTriangle className="w-5 h-5 text-orange-600" />
              Bug Details
            </h3>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Description *</label>
              <textarea 
                required
                rows={4}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.description} 
                onChange={(e) => handleInputChange('description', e.target.value)} 
                placeholder="Describe the bug in detail. What happened? When did it occur?"
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Steps to Reproduce</label>
              <textarea 
                rows={4}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.stepsToReproduce} 
                onChange={(e) => handleInputChange('stepsToReproduce', e.target.value)} 
                placeholder="1. Go to...&#10;2. Click on...&#10;3. Enter...&#10;4. See error"
              />
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Expected Behavior</label>
                <textarea 
                  rows={3}
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                  value={form.expectedBehavior} 
                  onChange={(e) => handleInputChange('expectedBehavior', e.target.value)} 
                  placeholder="What should have happened?"
                />
              </div>

              <div className="space-y-1">
                <label className="text-sm font-medium text-gray-700">Actual Behavior</label>
                <textarea 
                  rows={3}
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                  value={form.actualBehavior} 
                  onChange={(e) => handleInputChange('actualBehavior', e.target.value)} 
                  placeholder="What actually happened?"
                />
              </div>
            </div>
          </div>
        </Card>

        {/* Technical Information */}
        <Card>
          <div className="space-y-4">
            <h3 className="text-lg font-semibold text-gray-900 flex items-center gap-2">
              <Zap className="w-5 h-5 text-purple-600" />
              Technical Information
            </h3>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Browser & Device Info</label>
              <textarea 
                rows={2}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.browserInfo} 
                onChange={(e) => handleInputChange('browserInfo', e.target.value)} 
                placeholder="e.g., Chrome 120 on Windows 11, Safari on iPhone 15"
              />
            </div>

            <div className="space-y-1">
              <label className="text-sm font-medium text-gray-700">Additional Information</label>
              <textarea 
                rows={3}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-y" 
                value={form.additionalInfo} 
                onChange={(e) => handleInputChange('additionalInfo', e.target.value)} 
                placeholder="Any other relevant details, error messages, or context"
              />
            </div>

            {/* File Attachments */}
            <div className="space-y-2">
              <label className="text-sm font-medium text-gray-700">Screenshots or Files</label>
              <div className="border-2 border-dashed border-gray-300 rounded-lg p-4 text-center">
                <input 
                  type="file" 
                  multiple 
                  accept="image/*,.pdf,.txt,.log"
                  onChange={handleFileUpload}
                  className="hidden" 
                  id="file-upload"
                />
                <label htmlFor="file-upload" className="cursor-pointer">
                  <Upload className="w-8 h-8 text-gray-400 mx-auto mb-2" />
                  <p className="text-sm text-gray-600">Click to upload screenshots or files</p>
                  <p className="text-xs text-gray-500 mt-1">PNG, JPG, PDF, TXT, LOG (max 5 files, 10MB each)</p>
                </label>
              </div>

              {attachments.length > 0 && (
                <div className="space-y-2">
                  {attachments.map((file, index) => (
                    <div key={index} className="flex items-center justify-between bg-gray-50 p-2 rounded">
                      <span className="text-sm text-gray-700">{file.name}</span>
                      <button 
                        type="button"
                        onClick={() => removeAttachment(index)}
                        className="text-red-500 hover:text-red-700"
                      >
                        <X className="w-4 h-4" />
                      </button>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        </Card>

        {/* Submit */}
        <Card>
          <div className="flex flex-col sm:flex-row gap-4 items-center justify-between">
            <div className="flex items-start gap-2">
              <AlertCircle className="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" />
              <div className="text-sm text-gray-600">
                <p className="font-medium mb-1">Before submitting:</p>
                <ul className="space-y-1 text-xs">
                  <li>• Check if this bug has already been reported</li>
                  <li>• Provide as much detail as possible</li>
                  <li>• Include screenshots if relevant</li>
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
                    ? "bg-red-600 hover:bg-red-700 text-white"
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
                    Submit Bug Report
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

