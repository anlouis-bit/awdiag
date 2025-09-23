"use client";
import Card from "@/components/Card";
import Link from "next/link";
import { 
  BookOpen, 
  HelpCircle, 
  Coins, 
  User, 
  MessageCircle, 
  Mail, 
  Clock,
  CheckCircle,
  ArrowRight,
  Search,
  Zap,
  FileText,
  Settings
} from "lucide-react";

interface SupportSection {
  title: string;
  description: string;
  icon: React.ComponentType<{ className?: string }>;
  href: string;
  color: string;
  bgColor: string;
}

interface QuickAction {
  title: string;
  description: string;
  icon: React.ComponentType<{ className?: string }>;
  href: string;
  external?: boolean;
}

export default function Support() {
  const supportSections: SupportSection[] = [
    {
      title: "User Guide",
      description: "Complete walkthrough of AutoWriter features and workflows",
      icon: BookOpen,
      href: "/support/guide",
      color: "text-blue-600",
      bgColor: "bg-blue-50 hover:bg-blue-100"
    },
    {
      title: "Frequently Asked Questions",
      description: "Quick answers to common questions about tokens, content, and billing",
      icon: HelpCircle,
      href: "/support/faq",
      color: "text-green-600",
      bgColor: "bg-green-50 hover:bg-green-100"
    },
    {
      title: "Buy Tokens",
      description: "Purchase additional tokens for content creation",
      icon: Coins,
      href: "/tokens",
      color: "text-yellow-600",
      bgColor: "bg-yellow-50 hover:bg-yellow-100"
    },
    {
      title: "Account Management",
      description: "Manage your subscription, billing, and account settings",
      icon: User,
      href: "/account",
      color: "text-purple-600",
      bgColor: "bg-purple-50 hover:bg-purple-100"
    }
  ];

  const quickActions: QuickAction[] = [
    {
      title: "Contact Support",
      description: "Get help from our support team",
      icon: MessageCircle,
      href: "/support/contact"
    },
    {
      title: "Report a Bug",
      description: "Let us know about technical issues",
      icon: Settings,
      href: "/support/bug-report"
    },
    {
      title: "Feature Request",
      description: "Suggest new features or improvements",
      icon: Zap,
      href: "/support/feature-request"
    },
    {
      title: "API Documentation",
      description: "Technical docs for developers",
      icon: FileText,
      href: "/support/api-docs"
    }
  ];

  return (
    <div className="space-y-8">
      {/* Header Section */}
      <div className="text-center">
        <h1 className="text-3xl font-bold text-gray-900 mb-2">Support Center</h1>
        <p className="text-lg text-gray-600 max-w-2xl mx-auto">
          Get the help you need to make the most of AutoWriter. From quick tutorials to detailed guides, we've got you covered.
        </p>
      </div>

      {/* Search Bar */}
      <Card>
        <div className="relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 h-5 w-5" />
          <input
            type="text"
            placeholder="Search for help articles, guides, or common questions..."
            className="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
      </Card>

      {/* Main Support Sections */}
      <div className="grid md:grid-cols-2 gap-6">
        {supportSections.map((section, index) => {
          const Icon = section.icon;
          return (
            <Link key={index} href={section.href}>
              <Card className={`transition-all duration-200 hover:shadow-lg hover:scale-105 cursor-pointer ${section.bgColor} border-2 border-transparent hover:border-gray-200`}>
                <div className="flex items-start space-x-4">
                  <div className={`p-3 rounded-lg ${section.bgColor.replace('hover:', '')}`}>
                    <Icon className={`h-6 w-6 ${section.color}`} />
                  </div>
                  <div className="flex-1">
                    <h3 className="text-lg font-semibold text-gray-900 mb-2 flex items-center">
                      {section.title}
                      <ArrowRight className="h-4 w-4 ml-2 text-gray-400" />
                    </h3>
                    <p className="text-gray-600 text-sm leading-relaxed">
                      {section.description}
                    </p>
                  </div>
                </div>
              </Card>
            </Link>
          );
        })}
      </div>

      {/* Quick Actions */}
      <div>
        <h2 className="text-xl font-semibold text-gray-900 mb-4">Quick Actions</h2>
        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-4">
          {quickActions.map((action, index) => {
            const Icon = action.icon;
            return (
              <Link key={index} href={action.href}>
                <Card className="text-center hover:shadow-md transition-all duration-200 hover:scale-105 cursor-pointer">
                  <div className="flex flex-col items-center space-y-3">
                    <div className="p-3 bg-gray-100 rounded-full">
                      <Icon className="h-6 w-6 text-gray-600" />
                    </div>
                    <div>
                      <h4 className="font-medium text-gray-900 text-sm">{action.title}</h4>
                      <p className="text-xs text-gray-600 mt-1">{action.description}</p>
                    </div>
                  </div>
                </Card>
              </Link>
            );
          })}
        </div>
      </div>

      {/* Popular Articles */}
      <Card title="Popular Help Articles">
        <div className="space-y-4">
          {[
            { title: "How to create your first blog post", time: "2 min read", popular: true },
            { title: "Understanding token usage and pricing", time: "3 min read", popular: true },
            { title: "Optimizing content for better results", time: "4 min read", popular: false },
            { title: "Managing your subscription and billing", time: "2 min read", popular: false },
            { title: "Using templates and content bundles", time: "3 min read", popular: true }
          ].map((article, index) => (
            <Link key={index} href={`/support/articles/${article.title.toLowerCase().replace(/\s+/g, '-')}`}>
              <div className="flex items-center justify-between p-3 rounded-lg hover:bg-gray-50 transition-colors duration-200 cursor-pointer">
                <div className="flex items-center space-x-3">
                  <FileText className="h-4 w-4 text-gray-400" />
                  <div>
                    <h4 className="font-medium text-gray-900 text-sm">{article.title}</h4>
                    <div className="flex items-center space-x-2 mt-1">
                      <Clock className="h-3 w-3 text-gray-400" />
                      <span className="text-xs text-gray-600">{article.time}</span>
                      {article.popular && (
                        <span className="bg-blue-100 text-blue-800 text-xs px-2 py-0.5 rounded-full">Popular</span>
                      )}
                    </div>
                  </div>
                </div>
                <ArrowRight className="h-4 w-4 text-gray-400" />
              </div>
            </Link>
          ))}
        </div>
      </Card>

      {/* Contact Support */}
      <div className="grid md:grid-cols-2 gap-6">
        <Card className="bg-blue-50 border-blue-200">
          <div className="text-center">
            <div className="bg-blue-100 rounded-full p-3 w-16 h-16 mx-auto mb-4">
              <MessageCircle className="h-10 w-10 text-blue-600" />
            </div>
            <h3 className="text-lg font-semibold text-gray-900 mb-2">Need Personal Help?</h3>
            <p className="text-gray-600 text-sm mb-4">
              Can't find what you're looking for? Our support team is here to help you succeed with AutoWriter.
            </p>
            <Link href="/support/contact">
              <button className="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition-colors duration-200 font-medium">
                Contact Support
              </button>
            </Link>
          </div>
        </Card>

        <Card className="bg-green-50 border-green-200">
          <div className="text-center">
            <div className="bg-green-100 rounded-full p-3 w-16 h-16 mx-auto mb-4">
              <CheckCircle className="h-10 w-10 text-green-600" />
            </div>
            <h3 className="text-lg font-semibold text-gray-900 mb-2">System Status</h3>
            <p className="text-gray-600 text-sm mb-4">
              All AutoWriter services are running smoothly. Check our status page for real-time updates.
            </p>
            <Link href="https://status.autowriter.com" target="_blank">
              <button className="bg-green-600 text-white px-6 py-2 rounded-lg hover:bg-green-700 transition-colors duration-200 font-medium">
                View Status
              </button>
            </Link>
          </div>
        </Card>
      </div>

      {/* Response Time Info */}
      <Card className="bg-gray-50">
        <div className="text-center">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">Support Response Times</h3>
          <div className="grid sm:grid-cols-3 gap-4">
            <div>
              <div className="text-2xl font-bold text-blue-600 mb-1">&lt; 2 hours</div>
              <div className="text-sm text-gray-600">Critical Issues</div>
            </div>
            <div>
              <div className="text-2xl font-bold text-green-600 mb-1">&lt; 24 hours</div>
              <div className="text-sm text-gray-600">General Support</div>
            </div>
            <div>
              <div className="text-2xl font-bold text-purple-600 mb-1">&lt; 48 hours</div>
              <div className="text-sm text-gray-600">Feature Requests</div>
            </div>
          </div>
        </div>
      </Card>
    </div>
  );
}

