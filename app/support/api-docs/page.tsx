// API Documentation Page - app/api-docs/page.tsx (Fixed Navigation)
"use client";

import React, { useState, useEffect } from "react";
import Card from "@/components/Card";
import { 
  Code, 
  Book, 
  Key, 
  Zap, 
  Shield, 
  Copy, 
  Check, 
  ExternalLink,
  ChevronDown,
  ChevronRight,
  Play,
  Terminal,
  Globe,
  Lock,
  Clock,
  AlertCircle,
  CheckCircle,
  Info,
  Lightbulb,
  ArrowRight,
  FileText,
  Settings,
  Download,
  Github,
  Package
} from "lucide-react";

const API_ENDPOINTS = [
  {
    id: "generate-content",
    method: "POST",
    path: "/api/v1/generate",
    title: "Generate Content",
    description: "Generate blog posts, newsletters, and other content using AI",
    category: "Content Generation"
  },
  {
    id: "get-templates",
    method: "GET", 
    path: "/api/v1/templates",
    title: "Get Templates",
    description: "Retrieve available content templates",
    category: "Templates"
  },
  {
    id: "user-profile",
    method: "GET",
    path: "/api/v1/user/profile",
    title: "Get User Profile",
    description: "Get current user information and preferences",
    category: "User Management"
  },
  {
    id: "token-usage",
    method: "GET",
    path: "/api/v1/user/tokens",
    title: "Get Token Usage",
    description: "Check current token balance and usage statistics",
    category: "User Management"
  },
  {
    id: "content-history",
    method: "GET",
    path: "/api/v1/content/history",
    title: "Get Content History",
    description: "Retrieve previously generated content",
    category: "Content Management"
  }
];

const CODE_EXAMPLES = {
  javascript: {
    name: "JavaScript",
    install: "npm install axios",
    example: `// Initialize AutoWriter API client
const axios = require('axios');

const autowriter = axios.create({
  baseURL: 'https://api.autowriter.com/v1',
  headers: {
    'Authorization': 'Bearer YOUR_API_KEY',
    'Content-Type': 'application/json'
  }
});

// Generate content
async function generateContent() {
  try {
    const response = await autowriter.post('/generate', {
      type: 'blog_post',
      topic: 'Remote team productivity',
      audience: 'Business leaders',
      tone: 'professional',
      length: 'standard'
    });
    
    console.log('Generated content:', response.data);
    return response.data;
  } catch (error) {
    console.error('Error:', error.response.data);
  }
}`
  },
  python: {
    name: "Python",
    install: "pip install requests",
    example: `import requests
import json

class AutoWriterAPI:
    def __init__(self, api_key):
        self.api_key = api_key
        self.base_url = "https://api.autowriter.com/v1"
        self.headers = {
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json"
        }
    
    def generate_content(self, **kwargs):
        """Generate content using AutoWriter API"""
        url = f"{self.base_url}/generate"
        
        payload = {
            "type": kwargs.get("type", "blog_post"),
            "topic": kwargs.get("topic"),
            "audience": kwargs.get("audience"),
            "tone": kwargs.get("tone", "professional"),
            "length": kwargs.get("length", "standard")
        }
        
        try:
            response = requests.post(url, headers=self.headers, json=payload)
            response.raise_for_status()
            return response.json()
        except requests.exceptions.RequestException as e:
            print(f"Error: {e}")
            return None

# Usage example
api = AutoWriterAPI("YOUR_API_KEY")
result = api.generate_content(
    topic="Remote team productivity",
    audience="Business leaders"
)`
  },
  curl: {
    name: "cURL",
    install: "Available on most systems",
    example: `# Generate content with AutoWriter API
curl -X POST https://api.autowriter.com/v1/generate \\
  -H "Authorization: Bearer YOUR_API_KEY" \\
  -H "Content-Type: application/json" \\
  -d '{
    "type": "blog_post",
    "topic": "Remote team productivity",
    "audience": "Business leaders",
    "tone": "professional",
    "length": "standard",
    "format": {
      "headings": true,
      "bullets": true,
      "tldr": true
    }
  }'

# Get user token balance
curl -X GET https://api.autowriter.com/v1/user/tokens \\
  -H "Authorization: Bearer YOUR_API_KEY"

# Get content history
curl -X GET https://api.autowriter.com/v1/content/history?limit=10 \\
  -H "Authorization: Bearer YOUR_API_KEY"`
  }
};

export default function APIDocumentationPage() {
  const [selectedLanguage, setSelectedLanguage] = useState("javascript");
  const [copiedCode, setCopiedCode] = useState<string | null>(null);
  const [expandedSections, setExpandedSections] = useState<string[]>(["getting-started"]);
  const [selectedEndpoint, setSelectedEndpoint] = useState("generate-content");

  const copyToClipboard = (text: string, id: string) => {
    navigator.clipboard.writeText(text);
    setCopiedCode(id);
    setTimeout(() => setCopiedCode(null), 2000);
  };

  const scrollToSection = (sectionId: string) => {
    // Toggle section expansion
    setExpandedSections(prev => 
      prev.includes(sectionId) 
        ? prev.filter(id => id !== sectionId)
        : [...prev, sectionId]
    );

    // Smooth scroll to section
    setTimeout(() => {
      const element = document.getElementById(sectionId);
      if (element) {
        element.scrollIntoView({ 
          behavior: 'smooth',
          block: 'start'
        });
      }
    }, 100);
  };

  const isExpanded = (sectionId: string) => expandedSections.includes(sectionId);

  return (
    <div className="max-w-7xl mx-auto space-y-6">
      {/* Header */}
      <div className="text-center space-y-3">
        <div className="inline-flex items-center gap-2 bg-purple-50 text-purple-700 px-4 py-2 rounded-full">
          <Code className="w-4 h-4" />
          <span className="font-semibold">Developer API</span>
        </div>
        <h1 className="text-3xl font-bold text-gray-900">AutoWriter API Documentation</h1>
        <p className="text-lg text-gray-600 max-w-3xl mx-auto">
          Integrate AutoWriter's powerful AI content generation into your applications. 
          Create blog posts, newsletters, and more with simple REST API calls.
        </p>
      </div>

      {/* Quick Stats */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card className="bg-gradient-to-br from-blue-50 to-blue-100 border-blue-200">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 bg-blue-600 rounded-lg flex items-center justify-center">
              <Zap className="w-5 h-5 text-white" />
            </div>
            <div>
              <p className="text-lg font-bold text-gray-900">REST API</p>
              <p className="text-xs text-gray-600">JSON over HTTPS</p>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-green-50 to-green-100 border-green-200">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 bg-green-600 rounded-lg flex items-center justify-center">
              <Shield className="w-5 h-5 text-white" />
            </div>
            <div>
              <p className="text-lg font-bold text-gray-900">Secure</p>
              <p className="text-xs text-gray-600">API Key Authentication</p>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-purple-50 to-purple-100 border-purple-200">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 bg-purple-600 rounded-lg flex items-center justify-center">
              <Globe className="w-5 h-5 text-white" />
            </div>
            <div>
              <p className="text-lg font-bold text-gray-900">Global</p>
              <p className="text-xs text-gray-600">99.9% Uptime SLA</p>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-orange-50 to-orange-100 border-orange-200">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 bg-orange-600 rounded-lg flex items-center justify-center">
              <Clock className="w-5 h-5 text-white" />
            </div>
            <div>
              <p className="text-lg font-bold text-gray-900">Fast</p>
              <p className="text-xs text-gray-600">~30s Response Time</p>
            </div>
          </div>
        </Card>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-4 gap-6">
        {/* Sidebar Navigation */}
        <div className="lg:col-span-1">
          <Card className="sticky top-6">
            <div className="space-y-1">
              <h3 className="font-semibold text-gray-900 mb-3">Documentation</h3>
              
              {[
                { id: "getting-started", title: "Getting Started", icon: Play },
                { id: "authentication", title: "Authentication", icon: Key },
                { id: "endpoints", title: "API Endpoints", icon: Terminal },
                { id: "examples", title: "Code Examples", icon: Code },
                { id: "rate-limits", title: "Rate Limits", icon: Clock },
                { id: "errors", title: "Error Handling", icon: AlertCircle },
                { id: "webhooks", title: "Webhooks", icon: Zap },
                { id: "sdks", title: "SDKs & Libraries", icon: Book }
              ].map(item => {
                const Icon = item.icon;
                return (
                  <button
                    key={item.id}
                    onClick={() => scrollToSection(item.id)}
                    className={`w-full flex items-center gap-2 px-3 py-2 rounded-lg text-left transition-colors ${
                      isExpanded(item.id) 
                        ? "bg-blue-50 text-blue-700 border border-blue-200" 
                        : "hover:bg-gray-50 text-gray-700"
                    }`}
                  >
                    <Icon className="w-4 h-4" />
                    <span className="text-sm font-medium">{item.title}</span>
                    {isExpanded(item.id) ? 
                      <ChevronDown className="w-3 h-3 ml-auto" /> : 
                      <ChevronRight className="w-3 h-3 ml-auto" />
                    }
                  </button>
                );
              })}
            </div>
          </Card>
        </div>

        {/* Main Content */}
        <div className="lg:col-span-3 space-y-6">
          
          {/* Getting Started */}
          {isExpanded("getting-started") && (
            <Card id="getting-started">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Play className="w-6 h-6 text-blue-600" />
                  Getting Started
                </h2>
                
                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    The AutoWriter API allows you to integrate our AI-powered content generation 
                    directly into your applications. Generate high-quality blog posts, newsletters, 
                    and marketing content programmatically.
                  </p>
                </div>

                <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
                  <div className="flex items-start gap-2">
                    <Info className="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" />
                    <div>
                      <h4 className="font-semibold text-blue-800 mb-1">Base URL</h4>
                      <code className="text-sm bg-blue-100 px-2 py-1 rounded text-blue-800">
                        https://api.autowriter.com/v1
                      </code>
                    </div>
                  </div>
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="bg-green-50 p-4 rounded-lg border border-green-200">
                    <h4 className="font-semibold text-green-800 mb-2 flex items-center gap-2">
                      <CheckCircle className="w-4 h-4" />
                      What You Can Do
                    </h4>
                    <ul className="text-sm text-green-700 space-y-1">
                      <li>• Generate blog posts and articles</li>
                      <li>• Create email newsletters</li>
                      <li>• Manage content templates</li>
                      <li>• Track token usage</li>
                      <li>• Access content history</li>
                    </ul>
                  </div>

                  <div className="bg-yellow-50 p-4 rounded-lg border border-yellow-200">
                    <h4 className="font-semibold text-yellow-800 mb-2 flex items-center gap-2">
                      <Lightbulb className="w-4 h-4" />
                      Prerequisites
                    </h4>
                    <ul className="text-sm text-yellow-700 space-y-1">
                      <li>• AutoWriter account</li>
                      <li>• Valid API key</li>
                      <li>• Available token balance</li>
                      <li>• HTTPS-enabled application</li>
                    </ul>
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* Authentication */}
          {isExpanded("authentication") && (
            <Card id="authentication">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Key className="w-6 h-6 text-green-600" />
                  Authentication
                </h2>

                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    AutoWriter API uses API key authentication. Include your API key in the 
                    Authorization header of every request using Bearer token format.
                  </p>
                </div>

                <div className="bg-gray-50 p-4 rounded-lg">
                  <div className="flex items-center justify-between mb-2">
                    <h4 className="font-semibold text-gray-800">Authorization Header</h4>
                    <button
                      onClick={() => copyToClipboard('Authorization: Bearer YOUR_API_KEY', 'auth-header')}
                      className="flex items-center gap-1 text-sm text-blue-600 hover:text-blue-800"
                    >
                      {copiedCode === 'auth-header' ? <Check className="w-3 h-3" /> : <Copy className="w-3 h-3" />}
                      Copy
                    </button>
                  </div>
                  <code className="text-sm text-gray-800">
                    Authorization: Bearer YOUR_API_KEY
                  </code>
                </div>

                <div className="space-y-3">
                  <h4 className="font-semibold text-gray-800">Getting Your API Key</h4>
                  <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
                    <ol className="text-sm text-blue-800 space-y-2">
                      <li className="flex items-start gap-2">
                        <span className="bg-blue-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">1</span>
                        <span>Log in to your AutoWriter dashboard</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-blue-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">2</span>
                        <span>Navigate to Account → API Keys</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-blue-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">3</span>
                        <span>Click "Generate New API Key"</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-blue-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">4</span>
                        <span>Copy and securely store your key</span>
                      </li>
                    </ol>
                  </div>
                </div>

                <div className="bg-red-50 p-4 rounded-lg border border-red-200">
                  <div className="flex items-start gap-2">
                    <Lock className="w-5 h-5 text-red-600 mt-0.5 flex-shrink-0" />
                    <div>
                      <h4 className="font-semibold text-red-800 mb-1">Security Best Practices</h4>
                      <ul className="text-sm text-red-700 space-y-1">
                        <li>• Never expose API keys in client-side code</li>
                        <li>• Store keys securely using environment variables</li>
                        <li>• Rotate keys regularly</li>
                        <li>• Use different keys for different environments</li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* API Endpoints */}
          {isExpanded("endpoints") && (
            <Card id="endpoints">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Terminal className="w-6 h-6 text-purple-600" />
                  API Endpoints
                </h2>

                <div className="space-y-4">
                  {API_ENDPOINTS.map(endpoint => (
                    <div 
                      key={endpoint.id}
                      className={`border rounded-lg p-4 cursor-pointer transition-all ${
                        selectedEndpoint === endpoint.id 
                          ? "border-blue-500 bg-blue-50" 
                          : "border-gray-200 hover:border-gray-300"
                      }`}
                      onClick={() => setSelectedEndpoint(endpoint.id)}
                    >
                      <div className="flex items-center justify-between mb-2">
                        <div className="flex items-center gap-3">
                          <span className={`px-2 py-1 rounded text-xs font-bold ${
                            endpoint.method === 'GET' ? 'bg-green-100 text-green-800' :
                            endpoint.method === 'POST' ? 'bg-blue-100 text-blue-800' :
                            'bg-gray-100 text-gray-800'
                          }`}>
                            {endpoint.method}
                          </span>
                          <code className="text-sm font-mono text-gray-800">{endpoint.path}</code>
                        </div>
                        <span className="text-xs text-gray-500 bg-gray-100 px-2 py-1 rounded">
                          {endpoint.category}
                        </span>
                      </div>
                      <h4 className="font-semibold text-gray-900 mb-1">{endpoint.title}</h4>
                      <p className="text-sm text-gray-600">{endpoint.description}</p>
                    </div>
                  ))}
                </div>

                {/* Detailed Endpoint Documentation */}
                {selectedEndpoint === "generate-content" && (
                  <div className="mt-6 p-4 bg-gray-50 rounded-lg">
                    <h4 className="font-semibold text-gray-900 mb-3">Generate Content - Detailed Documentation</h4>
                    
                    <div className="space-y-4">
                      <div>
                        <h5 className="font-medium text-gray-800 mb-2">Request Body Parameters</h5>
                        <div className="overflow-x-auto">
                          <table className="w-full text-sm">
                            <thead>
                              <tr className="border-b border-gray-200">
                                <th className="text-left py-2 font-medium text-gray-700">Parameter</th>
                                <th className="text-left py-2 font-medium text-gray-700">Type</th>
                                <th className="text-left py-2 font-medium text-gray-700">Required</th>
                                <th className="text-left py-2 font-medium text-gray-700">Description</th>
                              </tr>
                            </thead>
                            <tbody className="text-gray-600">
                              <tr className="border-b border-gray-100">
                                <td className="py-2 font-mono">type</td>
                                <td className="py-2">string</td>
                                <td className="py-2">Yes</td>
                                <td className="py-2">"blog_post" or "newsletter"</td>
                              </tr>
                              <tr className="border-b border-gray-100">
                                <td className="py-2 font-mono">topic</td>
                                <td className="py-2">string</td>
                                <td className="py-2">Yes</td>
                                <td className="py-2">Main topic or subject</td>
                              </tr>
                              <tr className="border-b border-gray-100">
                                <td className="py-2 font-mono">audience</td>
                                <td className="py-2">string</td>
                                <td className="py-2">Yes</td>
                                <td className="py-2">Target audience description</td>
                              </tr>
                              <tr className="border-b border-gray-100">
                                <td className="py-2 font-mono">tone</td>
                                <td className="py-2">string</td>
                                <td className="py-2">No</td>
                                <td className="py-2">Writing tone (default: "professional")</td>
                              </tr>
                              <tr className="border-b border-gray-100">
                                <td className="py-2 font-mono">length</td>
                                <td className="py-2">string</td>
                                <td className="py-2">No</td>
                                <td className="py-2">"short", "standard", "long", or "max"</td>
                              </tr>
                            </tbody>
                          </table>
                        </div>
                      </div>

                      <div>
                        <h5 className="font-medium text-gray-800 mb-2">Response Format</h5>
                        <div className="bg-gray-800 text-gray-100 p-3 rounded text-sm font-mono overflow-x-auto">
{`{
  "success": true,
  "data": {
    "content": "Generated content in markdown format...",
    "title": "AI-generated title",
    "seo": {
      "tags": ["productivity", "remote-work"],
      "meta_description": "Brief description..."
    },
    "tokens_used": 1250,
    "generation_time": 32.5
  }
}`}
                        </div>
                      </div>
                    </div>
                  </div>
                )}
              </div>
            </Card>
          )}

          {/* Code Examples */}
          {isExpanded("examples") && (
            <Card id="examples">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Code className="w-6 h-6 text-orange-600" />
                  Code Examples
                </h2>

                <div className="flex gap-2 mb-4">
                  {Object.entries(CODE_EXAMPLES).map(([key, lang]) => (
                    <button
                      key={key}
                      onClick={() => setSelectedLanguage(key)}
                      className={`px-3 py-2 rounded-lg text-sm font-medium transition-colors ${
                        selectedLanguage === key
                          ? "bg-blue-600 text-white"
                          : "bg-gray-100 text-gray-700 hover:bg-gray-200"
                      }`}
                    >
                      {lang.name}
                    </button>
                  ))}
                </div>

                <div className="space-y-4">
                  <div className="bg-gray-50 p-3 rounded-lg">
                    <div className="flex items-center justify-between mb-2">
                      <h4 className="font-semibold text-gray-800">Installation</h4>
                    </div>
                    <code className="text-sm text-gray-700">
                      {CODE_EXAMPLES[selectedLanguage as keyof typeof CODE_EXAMPLES].install}
                    </code>
                  </div>

                  <div className="relative">
                    <div className="flex items-center justify-between mb-2">
                      <h4 className="font-semibold text-gray-800">Example Code</h4>
                      <button
                        onClick={() => copyToClipboard(
                          CODE_EXAMPLES[selectedLanguage as keyof typeof CODE_EXAMPLES].example,
                          `example-${selectedLanguage}`
                        )}
                        className="flex items-center gap-1 text-sm text-blue-600 hover:text-blue-800"
                      >
                        {copiedCode === `example-${selectedLanguage}` ? 
                          <Check className="w-3 h-3" /> : 
                          <Copy className="w-3 h-3" />
                        }
                        Copy
                      </button>
                    </div>
                    <div className="bg-gray-900 text-gray-100 p-4 rounded-lg overflow-x-auto">
                      <pre className="text-sm">
                        <code>{CODE_EXAMPLES[selectedLanguage as keyof typeof CODE_EXAMPLES].example}</code>
                      </pre>
                    </div>
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* Rate Limits */}
          {isExpanded("rate-limits") && (
            <Card id="rate-limits">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Clock className="w-6 h-6 text-blue-600" />
                  Rate Limits
                </h2>

                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    To ensure fair usage and optimal performance, the AutoWriter API implements 
                    rate limiting based on your subscription plan.
                  </p>
                </div>

                <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                  <div className="bg-gray-50 p-4 rounded-lg border">
                    <h4 className="font-semibold text-gray-800 mb-2">Free Plan</h4>
                    <ul className="text-sm text-gray-600 space-y-1">
                      <li>• 10 requests/hour</li>
                      <li>• 100 requests/day</li>
                      <li>• 1,000 tokens/month</li>
                    </ul>
                  </div>

                  <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
                    <h4 className="font-semibold text-blue-800 mb-2">Pro Plan</h4>
                    <ul className="text-sm text-blue-700 space-y-1">
                      <li>• 100 requests/hour</li>
                      <li>• 1,000 requests/day</li>
                      <li>• 50,000 tokens/month</li>
                    </ul>
                  </div>

                  <div className="bg-purple-50 p-4 rounded-lg border border-purple-200">
                    <h4 className="font-semibold text-purple-800 mb-2">Enterprise</h4>
                    <ul className="text-sm text-purple-700 space-y-1">
                      <li>• 1,000 requests/hour</li>
                      <li>• 10,000 requests/day</li>
                      <li>• Custom token limits</li>
                    </ul>
                  </div>
                </div>

                <div className="bg-yellow-50 p-4 rounded-lg border border-yellow-200">
                  <div className="flex items-start gap-2">
                    <AlertCircle className="w-5 h-5 text-yellow-600 mt-0.5 flex-shrink-0" />
                    <div>
                      <h4 className="font-semibold text-yellow-800 mb-1">Rate Limit Headers</h4>
                      <p className="text-sm text-yellow-700 mb-2">
                        Every API response includes rate limit information in the headers:
                      </p>
                      <div className="bg-yellow-100 p-2 rounded text-xs font-mono text-yellow-800">
                        X-RateLimit-Limit: 100<br/>
                        X-RateLimit-Remaining: 95<br/>
                        X-RateLimit-Reset: 1640995200
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* Error Handling */}
          {isExpanded("errors") && (
            <Card id="errors">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <AlertCircle className="w-6 h-6 text-red-600" />
                  Error Handling
                </h2>

                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    The AutoWriter API uses conventional HTTP response codes to indicate success 
                    or failure. Error responses include detailed information to help you debug issues.
                  </p>
                </div>

                <div className="space-y-4">
                  <h4 className="font-semibold text-gray-800">HTTP Status Codes</h4>
                  
                  <div className="space-y-2">
                    {[
                      { code: "200", status: "OK", description: "Request successful", color: "green" },
                      { code: "400", status: "Bad Request", description: "Invalid request parameters", color: "red" },
                      { code: "401", status: "Unauthorized", description: "Invalid or missing API key", color: "red" },
                      { code: "403", status: "Forbidden", description: "Insufficient permissions", color: "red" },
                      { code: "429", status: "Too Many Requests", description: "Rate limit exceeded", color: "yellow" },
                      { code: "500", status: "Internal Server Error", description: "Server error", color: "red" }
                    ].map(error => (
                      <div key={error.code} className={`p-3 rounded-lg border ${
                        error.color === 'green' ? 'bg-green-50 border-green-200' :
                        error.color === 'yellow' ? 'bg-yellow-50 border-yellow-200' :
                        'bg-red-50 border-red-200'
                      }`}>
                        <div className="flex items-center gap-3">
                          <span className={`px-2 py-1 rounded text-xs font-bold ${
                            error.color === 'green' ? 'bg-green-100 text-green-800' :
                            error.color === 'yellow' ? 'bg-yellow-100 text-yellow-800' :
                            'bg-red-100 text-red-800'
                          }`}>
                            {error.code}
                          </span>
                          <div>
                            <span className="font-semibold text-gray-800">{error.status}</span>
                            <p className="text-sm text-gray-600">{error.description}</p>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>
                </div>

                <div>
                  <h4 className="font-semibold text-gray-800 mb-2">Error Response Format</h4>
                  <div className="bg-gray-900 text-gray-100 p-4 rounded-lg text-sm font-mono overflow-x-auto">
{`{
  "success": false,
  "error": {
    "code": "INVALID_PARAMETERS",
    "message": "The 'topic' parameter is required",
    "details": {
      "field": "topic",
      "provided": null,
      "expected": "string"
    }
  }
}`}
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* Webhooks */}
          {isExpanded("webhooks") && (
            <Card id="webhooks">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Zap className="w-6 h-6 text-yellow-600" />
                  Webhooks
                </h2>

                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    Webhooks allow AutoWriter to notify your application when certain events occur, 
                    such as content generation completion or account updates.
                  </p>
                </div>

                <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
                  <h4 className="font-semibold text-blue-800 mb-2">Supported Events</h4>
                  <ul className="text-sm text-blue-700 space-y-1">
                    <li>• <code>content.generated</code> - Content generation completed</li>
                    <li>• <code>content.failed</code> - Content generation failed</li>
                    <li>• <code>account.token_low</code> - Token balance below threshold</li>
                    <li>• <code>account.upgraded</code> - Account plan upgraded</li>
                  </ul>
                </div>

                <div className="space-y-3">
                  <h4 className="font-semibold text-gray-800">Setting Up Webhooks</h4>
                  <div className="bg-gray-50 p-4 rounded-lg">
                    <ol className="text-sm text-gray-700 space-y-2">
                      <li className="flex items-start gap-2">
                        <span className="bg-gray-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">1</span>
                        <span>Configure webhook URL in your AutoWriter dashboard</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-gray-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">2</span>
                        <span>Select events you want to receive</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-gray-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">3</span>
                        <span>Verify webhook signature for security</span>
                      </li>
                      <li className="flex items-start gap-2">
                        <span className="bg-gray-600 text-white rounded-full w-5 h-5 flex items-center justify-center text-xs font-bold mt-0.5">4</span>
                        <span>Handle webhook events in your application</span>
                      </li>
                    </ol>
                  </div>
                </div>

                <div>
                  <h4 className="font-semibold text-gray-800 mb-2">Webhook Payload Example</h4>
                  <div className="bg-gray-900 text-gray-100 p-4 rounded-lg text-sm font-mono overflow-x-auto">
{`{
  "event": "content.generated",
  "timestamp": "2024-01-15T10:30:00Z",
  "data": {
    "content_id": "cnt_1234567890",
    "type": "blog_post",
    "status": "completed",
    "tokens_used": 1250,
    "generation_time": 32.5
  }
}`}
                  </div>
                </div>
              </div>
            </Card>
          )}

          {/* SDKs & Libraries */}
          {isExpanded("sdks") && (
            <Card id="sdks">
              <div className="space-y-4">
                <h2 className="text-2xl font-bold text-gray-900 flex items-center gap-2">
                  <Book className="w-6 h-6 text-green-600" />
                  SDKs & Libraries
                </h2>

                <div className="prose max-w-none">
                  <p className="text-gray-700">
                    Official and community-maintained SDKs to make integrating with AutoWriter 
                    even easier in your preferred programming language.
                  </p>
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="bg-yellow-50 p-4 rounded-lg border border-yellow-200">
                    <div className="flex items-center gap-3 mb-3">
                      <Package className="w-6 h-6 text-yellow-600" />
                      <h4 className="font-semibold text-yellow-800">JavaScript/Node.js</h4>
                    </div>
                    <p className="text-sm text-yellow-700 mb-3">Official SDK for JavaScript and Node.js applications</p>
                    <div className="bg-yellow-100 p-2 rounded text-xs font-mono text-yellow-800 mb-3">
                      npm install @autowriter/sdk
                    </div>
                    <a href="#" className="inline-flex items-center gap-1 text-sm text-yellow-700 hover:text-yellow-900">
                      <Github className="w-3 h-3" />
                      View on GitHub
                    </a>
                  </div>

                  <div className="bg-blue-50 p-4 rounded-lg border border-blue-200">
                    <div className="flex items-center gap-3 mb-3">
                      <Package className="w-6 h-6 text-blue-600" />
                      <h4 className="font-semibold text-blue-800">Python</h4>
                    </div>
                    <p className="text-sm text-blue-700 mb-3">Official Python SDK with async support</p>
                    <div className="bg-blue-100 p-2 rounded text-xs font-mono text-blue-800 mb-3">
                      pip install autowriter-python
                    </div>
                    <a href="#" className="inline-flex items-center gap-1 text-sm text-blue-700 hover:text-blue-900">
                      <Github className="w-3 h-3" />
                      View on GitHub
                    </a>
                  </div>

                  <div className="bg-green-50 p-4 rounded-lg border border-green-200">
                    <div className="flex items-center gap-3 mb-3">
                      <Package className="w-6 h-6 text-green-600" />
                      <h4 className="font-semibold text-green-800">PHP</h4>
                    </div>
                    <p className="text-sm text-green-700 mb-3">Community-maintained PHP library</p>
                    <div className="bg-green-100 p-2 rounded text-xs font-mono text-green-800 mb-3">
                      composer require autowriter/php-sdk
                    </div>
                    <a href="#" className="inline-flex items-center gap-1 text-sm text-green-700 hover:text-green-900">
                      <Github className="w-3 h-3" />
                      View on GitHub
                    </a>
                  </div>

                  <div className="bg-purple-50 p-4 rounded-lg border border-purple-200">
                    <div className="flex items-center gap-3 mb-3">
                      <Package className="w-6 h-6 text-purple-600" />
                      <h4 className="font-semibold text-purple-800">Ruby</h4>
                    </div>
                    <p className="text-sm text-purple-700 mb-3">Community-maintained Ruby gem</p>
                    <div className="bg-purple-100 p-2 rounded text-xs font-mono text-purple-800 mb-3">
                      gem install autowriter-ruby
                    </div>
                    <a href="#" className="inline-flex items-center gap-1 text-sm text-purple-700 hover:text-purple-900">
                      <Github className="w-3 h-3" />
                      View on GitHub
                    </a>
                  </div>
                </div>

                <div className="bg-gray-50 p-4 rounded-lg border">
                  <h4 className="font-semibold text-gray-800 mb-2 flex items-center gap-2">
                    <Lightbulb className="w-4 h-4" />
                    Don't See Your Language?
                  </h4>
                  <p className="text-sm text-gray-700 mb-3">
                    The AutoWriter API is a standard REST API that works with any HTTP client. 
                    You can also contribute a community SDK for your favorite language.
                  </p>
                  <a 
                    href="/support/feature-request" 
                    className="inline-flex items-center gap-1 text-sm text-blue-600 hover:text-blue-800"
                  >
                    <ArrowRight className="w-3 h-3" />
                    Request SDK for Your Language
                  </a>
                </div>
              </div>
            </Card>
          )}

          {/* Quick Links */}
          <Card className="bg-gradient-to-br from-gray-50 to-gray-100 border-gray-200">
            <div className="text-center space-y-4">
              <h3 className="text-lg font-semibold text-gray-900">Need Help?</h3>
              <p className="text-gray-600">
                Get support, report issues, or request new API features.
              </p>
              <div className="flex flex-col sm:flex-row gap-3 justify-center">
                <a 
                  href="/support" 
                  className="inline-flex items-center gap-2 bg-blue-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-blue-700 transition-colors"
                >
                  <FileText className="w-4 h-4" />
                  Get Support
                </a>
                <a 
                  href="/support/feature-request" 
                  className="inline-flex items-center gap-2 border-2 border-purple-300 text-purple-700 px-6 py-3 rounded-lg font-semibold hover:bg-purple-50 transition-colors"
                >
                  <Lightbulb className="w-4 h-4" />
                  Request API Feature
                </a>
              </div>
            </div>
          </Card>
        </div>
      </div>
    </div>
  );
}

