"use client";
import Card from "@/components/Card";
import { useState } from "react";
import { 
  MessageCircle, 
  Mail, 
  Clock, 
  CheckCircle, 
  AlertCircle,
  Send,
  User,
  HelpCircle
} from "lucide-react";

interface ContactForm {
  name: string;
  email: string;
  subject: string;
  category: string;
  priority: string;
  message: string;
}

export default function SupportContact() {
  const [formData, setFormData] = useState<ContactForm>({
    name: "",
    email: "",
    subject: "",
    category: "general",
    priority: "normal",
    message: ""
  });
  
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isSubmitted, setIsSubmitted] = useState(false);

  const categories = [
    { value: "general", label: "General Question" },
    { value: "technical", label: "Technical Issue" },
    { value: "billing", label: "Billing & Account" },
    { value: "feature", label: "Feature Request" },
    { value: "bug", label: "Bug Report" },
    { value: "content", label: "Content Quality" }
  ];

  const priorities = [
    { value: "low", label: "Low - General inquiry", color: "text-green-600" },
    { value: "normal", label: "Normal - Standard support", color: "text-blue-600" },
    { value: "high", label: "High - Urgent issue", color: "text-orange-600" },
    { value: "critical", label: "Critical - Service down", color: "text-red-600" }
  ];

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsSubmitting(true);

    try {
      // Simulate API call
      await new Promise(resolve => setTimeout(resolve, 2000));
      
      // In real implementation, send to your support system
      console.log("Support ticket submitted:", formData);
      
      setIsSubmitted(true);
    } catch (error) {
      console.error("Failed to submit support ticket:", error);
      alert("Failed to submit your request. Please try again.");
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleInputChange = (field: keyof ContactForm, value: string) => {
    setFormData(prev => ({ ...prev, [field]: value }));
  };

  if (isSubmitted) {
    return (
      <div className="space-y-6">
        <Card className="text-center py-12">
          <div className="bg-green-100 rounded-full p-4 w-20 h-20 mx-auto mb-6">
            <CheckCircle className="h-12 w-12 text-green-600" />
          </div>
          <h1 className="text-2xl font-bold text-gray-900 mb-2">Message Sent Successfully!</h1>
          <p className="text-gray-600 mb-6 max-w-md mx-auto">
            Thank you for contacting us. We've received your message and will get back to you within 24 hours.
          </p>
          <div className="space-y-3">
            <p className="text-sm text-gray-600">
              <strong>Ticket ID:</strong> #AW-{Math.random().toString(36).substr(2, 9).toUpperCase()}
            </p>
            <div className="flex justify-center space-x-4">
              <button
                onClick={() => {
                  setIsSubmitted(false);
                  setFormData({
                    name: "",
                    email: "",
                    subject: "",
                    category: "general",
                    priority: "normal",
                    message: ""
                  });
                }}
                className="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition-colors"
              >
                Send Another Message
              </button>
              <a
                href="/support"
                className="bg-gray-100 text-gray-900 px-6 py-2 rounded-lg hover:bg-gray-200 transition-colors"
              >
                Back to Support
              </a>
            </div>
          </div>
        </Card>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="text-center">
        <h1 className="text-3xl font-bold text-gray-900 mb-2">Contact Support</h1>
        <p className="text-lg text-gray-600">
          Get personalized help from our support team
        </p>
      </div>

      {/* Response Time Info */}
      <div className="grid md:grid-cols-3 gap-4">
        <Card className="text-center bg-green-50 border-green-200">
          <Clock className="h-8 w-8 text-green-600 mx-auto mb-2" />
          <div className="text-lg font-semibold text-gray-900">&lt; 2 hours</div>
          <div className="text-sm text-gray-600">Critical Issues</div>
        </Card>
        <Card className="text-center bg-blue-50 border-blue-200">
          <MessageCircle className="h-8 w-8 text-blue-600 mx-auto mb-2" />
          <div className="text-lg font-semibold text-gray-900">&lt; 24 hours</div>
          <div className="text-sm text-gray-600">General Support</div>
        </Card>
        <Card className="text-center bg-purple-50 border-purple-200">
          <HelpCircle className="h-8 w-8 text-purple-600 mx-auto mb-2" />
          <div className="text-lg font-semibold text-gray-900">&lt; 48 hours</div>
          <div className="text-sm text-gray-600">Feature Requests</div>
        </Card>
      </div>

      {/* Contact Form */}
      <Card title="Send us a message">
        <form onSubmit={handleSubmit} className="space-y-6">
          {/* Name and Email */}
          <div className="grid md:grid-cols-2 gap-4">
            <div>
              <label htmlFor="name" className="block text-sm font-medium text-gray-700 mb-2">
                Your Name *
              </label>
              <div className="relative">
                <User className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 h-5 w-5" />
                <input
                  type="text"
                  id="name"
                  required
                  value={formData.name}
                  onChange={(e) => handleInputChange("name", e.target.value)}
                  className="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="Enter your full name"
                />
              </div>
            </div>
            <div>
              <label htmlFor="email" className="block text-sm font-medium text-gray-700 mb-2">
                Email Address *
              </label>
              <div className="relative">
                <Mail className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 h-5 w-5" />
                <input
                  type="email"
                  id="email"
                  required
                  value={formData.email}
                  onChange={(e) => handleInputChange("email", e.target.value)}
                  className="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="your@email.com"
                />
              </div>
            </div>
          </div>

          {/* Subject */}
          <div>
            <label htmlFor="subject" className="block text-sm font-medium text-gray-700 mb-2">
              Subject *
            </label>
            <input
              type="text"
              id="subject"
              required
              value={formData.subject}
              onChange={(e) => handleInputChange("subject", e.target.value)}
              className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              placeholder="Brief description of your issue or question"
            />
          </div>

          {/* Category and Priority */}
          <div className="grid md:grid-cols-2 gap-4">
            <div>
              <label htmlFor="category" className="block text-sm font-medium text-gray-700 mb-2">
                Category
              </label>
              <select
                id="category"
                value={formData.category}
                onChange={(e) => handleInputChange("category", e.target.value)}
                className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                {categories.map((category) => (
                  <option key={category.value} value={category.value}>
                    {category.label}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label htmlFor="priority" className="block text-sm font-medium text-gray-700 mb-2">
                Priority
              </label>
              <select
                id="priority"
                value={formData.priority}
                onChange={(e) => handleInputChange("priority", e.target.value)}
                className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                {priorities.map((priority) => (
                  <option key={priority.value} value={priority.value}>
                    {priority.label}
                  </option>
                ))}
              </select>
              <p className={`text-xs mt-1 ${priorities.find(p => p.value === formData.priority)?.color || "text-gray-600"}`}>
                {priorities.find(p => p.value === formData.priority)?.label}
              </p>
            </div>
          </div>

          {/* Message */}
          <div>
            <label htmlFor="message" className="block text-sm font-medium text-gray-700 mb-2">
              Message *
            </label>
            <textarea
              id="message"
              required
              rows={6}
              value={formData.message}
              onChange={(e) => handleInputChange("message", e.target.value)}
              className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent resize-none"
              placeholder="Please provide as much detail as possible about your issue or question. Include any error messages, steps you've taken, or specific examples."
            />
            <p className="text-xs text-gray-600 mt-1">
              {formData.message.length}/1000 characters
            </p>
          </div>

          {/* Submit Button */}
          <div className="flex justify-end">
            <button
              type="submit"
              disabled={isSubmitting}
              className="bg-blue-600 text-white px-8 py-3 rounded-lg hover:bg-blue-700 transition-colors duration-200 font-medium disabled:opacity-50 disabled:cursor-not-allowed flex items-center space-x-2"
            >
              {isSubmitting ? (
                <>
                  <div className="animate-spin rounded-full h-4 w-4 border-2 border-white border-t-transparent"></div>
                  <span>Sending...</span>
                </>
              ) : (
                <>
                  <Send className="h-4 w-4" />
                  <span>Send Message</span>
                </>
              )}
            </button>
          </div>
        </form>
      </Card>

      {/* Alternative Contact Methods */}
      <Card title="Other ways to reach us">
        <div className="grid md:grid-cols-2 gap-6">
          <div className="text-center">
            <div className="bg-blue-100 rounded-full p-3 w-16 h-16 mx-auto mb-4">
              <Mail className="h-10 w-10 text-blue-600" />
            </div>
            <h3 className="font-semibold text-gray-900 mb-2">Email Support</h3>
            <p className="text-gray-600 text-sm mb-3">
              Send us an email directly for non-urgent matters
            </p>
            <a
              href="mailto:support@pilotstack.ai"
              className="text-blue-600 hover:text-blue-700 font-medium"
            >
              support@pilotstack.ai
            </a>
          </div>
          <div className="text-center">
            <div className="bg-green-100 rounded-full p-3 w-16 h-16 mx-auto mb-4">
              <MessageCircle className="h-10 w-10 text-green-600" />
            </div>
            <h3 className="font-semibold text-gray-900 mb-2">Live Chat</h3>
            <p className="text-gray-600 text-sm mb-3">
              Chat with our support bot for instant help
            </p>
            <button className="text-green-600 hover:text-green-700 font-medium">
              Start Chat
            </button>
          </div>
        </div>
      </Card>

      {/* Tips for Better Support */}
      <Card className="bg-yellow-50 border-yellow-200">
        <div className="flex items-start space-x-3">
          <AlertCircle className="h-6 w-6 text-yellow-600 mt-0.5" />
          <div>
            <h3 className="font-semibold text-gray-900 mb-2">Tips for faster support</h3>
            <ul className="text-sm text-gray-700 space-y-1">
              <li>• Include your account email and any relevant error messages</li>
              <li>• Describe the steps you took before encountering the issue</li>
              <li>• Mention your browser and device type for technical issues</li>
              <li>• Check our FAQ first - many questions are answered there</li>
            </ul>
          </div>
        </div>
      </Card>
    </div>
  );
}

