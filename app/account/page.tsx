"use client";

import React, { useState, useEffect } from "react";
import { useSession, signOut } from "next-auth/react";
import { useRouter } from "next/navigation";
import { 
  User, 
  Settings, 
  CreditCard, 
  Key, 
  BarChart3, 
  TrendingUp, 
  Clock, 
  FileText, 
  Zap, 
  Bell, 
  Shield, 
  Download,
  Calendar,
  Target,
  PieChart,
  Activity,
  AlertCircle,
  CheckCircle,
  Info,
  Plus,
  Edit,
  Trash2,
  Copy,
  Check,
  ExternalLink,
  RefreshCw,
  Eye,
  EyeOff,
  Mail,
  Phone,
  Globe,
  Building,
  MapPin,
  DollarSign,
  Package,
  Users,
  Star,
  Award,
  Bookmark,
  Filter,
  Search,
  ChevronDown,
  ChevronRight,
  LogOut,
  Camera,
  UserCircle,
  Loader2,
  PenTool,
  Coins,
  BookOpen
} from "lucide-react";
import ProfileEditModal, { ProfileData } from "@/components/ProfileEditModal";
import { getAvatarById } from "@/lib/avatars";
import { getPlanByName, type PlanKey } from "@/lib/plans";

// Hydration Safe Wrapper Component
function HydrationSafeWrapper({ children, fallback }: { children: React.ReactNode; fallback?: React.ReactNode }) {
  const [mounted, setMounted] = useState(false);

  useEffect(() => {
    setMounted(true);
  }, []);

  if (!mounted) {
    return fallback || (
      <div className="min-h-screen flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto mb-4"></div>
          <p className="text-slate-600">Loading account information...</p>
        </div>
      </div>
    );
  }

  return <>{children}</>;
}

interface AccountData {
  user: {
    name: string;
    username: string;
    email: string;
    plan: PlanKey;
    planColor: string;
    joinDate: string;
    avatarId: string;
    lastLogin: string;
    bio?: string;
    company?: string;
    website?: string;
    location?: string;
  };
  tokens: {
    current: number;
    monthly: number;
    used: number;
    rollover: number;
    efficiency: number;
  };
  usage: {
    thisMonth: number;
    lastMonth: number;
    avgDaily: number;
    peakDay: number;
    contentGenerated: number;
    wordsGenerated: number;
  };
  content: {
    totalPieces: number;
    thisWeek: number;
    blogPosts: number;
    newsletters: number;
    social: number;
    avgWordsPerPiece: number;
  };
  api: {
    keys: Array<{
      id: string;
      name: string;
      key: string;
      created: string;
      lastUsed: string;
      status: 'active' | 'inactive';
    }>;
    usage: {
      thisMonth: number;
      limit: number;
    };
  };
  billing: {
    nextBilling: string;
    amount: number;
    method: string;
    status: 'active' | 'past_due' | 'canceled';
    invoices: Array<{
      id: string;
      date: string;
      amount: number;
      status: 'paid' | 'pending' | 'failed';
      downloadUrl: string;
    }>;
  };
}

// Account Page Content Component
function AccountPageContent() {
  const { data: session, status } = useSession();
  const router = useRouter();
  const [activeTab, setActiveTab] = useState('overview');
  const [isProfileModalOpen, setIsProfileModalOpen] = useState(false);
  const [isLoading, setIsLoading] = useState(true);
  const [accountData, setAccountData] = useState<AccountData | null>(null);
  const [showApiKey, setShowApiKey] = useState<{[key: string]: boolean}>({});
  const [copiedKey, setCopiedKey] = useState<string | null>(null);

  // Mock data - replace with actual API calls
  useEffect(() => {
    const fetchAccountData = async () => {
      setIsLoading(true);
      try {
        // Simulate API call
        await new Promise(resolve => setTimeout(resolve, 1000));
        
        const mockData: AccountData = {
          user: {
            name: session?.user?.name || "John Doe",
            username: "johndoe",
            email: session?.user?.email || "john@example.com",
            plan: "Grow" as PlanKey,
            planColor: "bg-gradient-to-r from-blue-500 to-purple-600",
            joinDate: "2024-01-15",
            avatarId: "avatar-1",
            lastLogin: "2024-09-15T10:30:00Z",
            bio: "Content creator and digital marketer passionate about AI-powered writing.",
            company: "Digital Marketing Pro",
            website: "https://johndoe.com",
            location: "San Francisco, CA"
          },
          tokens: {
            current: 45000,
            monthly: 60000,
            used: 15000,
            rollover: 5000,
            efficiency: 87
          },
          usage: {
            thisMonth: 15000,
            lastMonth: 22000,
            avgDaily: 500,
            peakDay: 1200,
            contentGenerated: 45,
            wordsGenerated: 33750
          },
          content: {
            totalPieces: 156,
            thisWeek: 8,
            blogPosts: 89,
            newsletters: 34,
            social: 33,
            avgWordsPerPiece: 750
          },
          api: {
            keys: [
              {
                id: "key-1",
                name: "Production API",
                key: "aw_live_1234567890abcdef",
                created: "2024-08-01",
                lastUsed: "2024-09-14",
                status: "active"
              },
              {
                id: "key-2",
                name: "Development API",
                key: "aw_test_abcdef1234567890",
                created: "2024-08-15",
                lastUsed: "2024-09-10",
                status: "active"
              }
            ],
            usage: {
              thisMonth: 1250,
              limit: 5000
            }
          },
          billing: {
            nextBilling: "2024-10-15",
            amount: 29.99,
            method: "•••• 4242",
            status: "active",
            invoices: [
              {
                id: "inv-001",
                date: "2024-09-15",
                amount: 29.99,
                status: "paid",
                downloadUrl: "/invoices/inv-001.pdf"
              },
              {
                id: "inv-002",
                date: "2024-08-15",
                amount: 29.99,
                status: "paid",
                downloadUrl: "/invoices/inv-002.pdf"
              }
            ]
          }
        };
        
        setAccountData(mockData);
      } catch (error) {
        console.error('Error fetching account data:', error);
      } finally {
        setIsLoading(false);
      }
    };

    if (session) {
      fetchAccountData();
    } else if (status !== 'loading') {
      router.push('/login');
    }
  }, [session, status, router]);

  const handleProfileUpdate = async (data: ProfileData) => {
    if (accountData) {
      setAccountData({
        ...accountData,
        user: {
          ...accountData.user,
          name: data.name,
          bio: data.bio,
          company: data.company,
          website: data.website,
          location: data.location,
          avatarId: data.avatarId
        }
      });
    }
  };

  const toggleApiKeyVisibility = (keyId: string) => {
    setShowApiKey(prev => ({
      ...prev,
      [keyId]: !prev[keyId]
    }));
  };

  const copyApiKey = async (key: string, keyId: string) => {
    try {
      await navigator.clipboard.writeText(key);
      setCopiedKey(keyId);
      setTimeout(() => setCopiedKey(null), 2000);
    } catch (error) {
      console.error('Failed to copy API key:', error);
    }
  };

  const formatDate = (dateString: string) => {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  };

  const formatCurrency = (amount: number) => {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD'
    }).format(amount);
  };

  if (status === 'loading' || isLoading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="text-center">
          <Loader2 className="h-8 w-8 animate-spin text-blue-600 mx-auto mb-4" />
          <p className="text-gray-600">Loading your account...</p>
        </div>
      </div>
    );
  }

  if (!session || !accountData) {
    return null;
  }

  const plan = getPlanByName(accountData.user.plan);
  const currentAvatar = getAvatarById(accountData.user.avatarId) || {
    url: '/default-avatar.png',
    name: 'Default Avatar', 
    colors: ['#3B82F6', '#1D4ED8', '#1E40AF']
  };
  return (
    <div className="min-h-screen bg-gray-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        {/* Header */}
        <div className="bg-white rounded-lg shadow-sm border mb-8">
          <div className={`${accountData.user.planColor} rounded-t-lg p-6 text-white`}>
            <div className="flex items-center justify-between">
              <div className="flex items-center space-x-4">
                <div className="relative">
                  <img
                    src={currentAvatar.url}
                    alt={accountData.user.name}
                    className="w-20 h-20 rounded-full border-4 border-white/20"
                  />
                  <button
                    onClick={() => setIsProfileModalOpen(true)}
                    className="absolute -bottom-1 -right-1 bg-white text-gray-600 rounded-full p-2 hover:bg-gray-50 transition-colors"
                  >
                    <Camera className="h-4 w-4" />
                  </button>
                </div>
                <div>
                  <h1 className="text-2xl font-bold">{accountData.user.name}</h1>
                  <p className="text-white/80">@{accountData.user.username}</p>
                  <p className="text-white/80">{accountData.user.email}</p>
                  <div className="flex items-center mt-2 space-x-4 text-sm text-white/80">
                    <span className="flex items-center">
                      <Calendar className="h-4 w-4 mr-1" />
                      Joined {formatDate(accountData.user.joinDate)}
                    </span>
                    <span className="flex items-center">
                      <Clock className="h-4 w-4 mr-1" />
                      Last login {formatDate(accountData.user.lastLogin)}
                    </span>
                  </div>
                </div>
              </div>
              <div className="text-right">
                <div className="bg-white/20 rounded-lg p-4">
                  <div className="text-2xl font-bold">{accountData.user.plan}</div>
                  <div className="text-white/80 text-sm">Current Plan</div>
                  <button className="mt-2 bg-white text-gray-900 px-4 py-2 rounded-lg text-sm font-medium hover:bg-gray-100 transition-colors">
                    Upgrade Plan
                  </button>
                </div>
              </div>
            </div>
          </div>
          
          {/* Bio Section */}
          {accountData.user.bio && (
            <div className="p-6 border-b">
              <p className="text-gray-700">{accountData.user.bio}</p>
              <div className="flex items-center space-x-6 mt-4 text-sm text-gray-500">
                {accountData.user.company && (
                  <span className="flex items-center">
                    <Building className="h-4 w-4 mr-1" />
                    {accountData.user.company}
                  </span>
                )}
                {accountData.user.location && (
                  <span className="flex items-center">
                    <MapPin className="h-4 w-4 mr-1" />
                    {accountData.user.location}
                  </span>
                )}
                {accountData.user.website && (
                  <a
                    href={accountData.user.website}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="flex items-center hover:text-blue-600 transition-colors"
                  >
                    <Globe className="h-4 w-4 mr-1" />
                    Website
                    <ExternalLink className="h-3 w-3 ml-1" />
                  </a>
                )}
              </div>
            </div>
          )}

          {/* Navigation Tabs */}
          <div className="px-6">
            <nav className="flex space-x-8">
              {[
                { id: 'overview', label: 'Overview', icon: BarChart3 },
                { id: 'usage', label: 'Usage & Analytics', icon: TrendingUp },
                { id: 'content', label: 'Content Library', icon: FileText },
                { id: 'api', label: 'API Keys', icon: Key },
                { id: 'billing', label: 'Billing', icon: CreditCard },
                { id: 'settings', label: 'Settings', icon: Settings }
              ].map((tab) => {
                const Icon = tab.icon;
                return (
                  <button
                    key={tab.id}
                    onClick={() => setActiveTab(tab.id)}
                    className={`flex items-center space-x-2 py-4 border-b-2 font-medium text-sm transition-colors ${
                      activeTab === tab.id
                        ? 'border-blue-500 text-blue-600'
                        : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
                    }`}
                  >
                    <Icon className="h-4 w-4" />
                    <span>{tab.label}</span>
                  </button>
                );
              })}
            </nav>
          </div>
        </div>

        {/* Tab Content */}
        {activeTab === 'overview' && (
          <div className="space-y-6">
            {/* Token Overview */}
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Current Tokens</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.tokens.current.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-blue-100 rounded-full">
                    <Coins className="h-6 w-6 text-blue-600" />
                  </div>
                </div>
                <div className="mt-4">
                  <div className="flex justify-between text-sm text-gray-600 mb-1">
                    <span>Used this month</span>
                    <span>{accountData.tokens.used.toLocaleString()}</span>
                  </div>
                  <div className="w-full bg-gray-200 rounded-full h-2">
                    <div
                      className="bg-blue-600 h-2 rounded-full"
                      style={{ width: `${(accountData.tokens.used / accountData.tokens.monthly) * 100}%` }}
                    ></div>
                  </div>
                </div>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Monthly Allocation</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.tokens.monthly.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-green-100 rounded-full">
                    <Target className="h-6 w-6 text-green-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">
                  Resets on the 15th of each month
                </p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Rollover Tokens</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.tokens.rollover.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-purple-100 rounded-full">
                    <RefreshCw className="h-6 w-6 text-purple-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">
                  From previous months
                </p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Efficiency Score</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.tokens.efficiency}%</p>
                  </div>
                  <div className="p-3 bg-yellow-100 rounded-full">
                    <Zap className="h-6 w-6 text-yellow-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">
                  Token utilization rate
                </p>
              </div>
            </div>

            {/* Quick Actions */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <h3 className="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h3>
              <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                <button className="flex items-center justify-center space-x-2 bg-blue-600 text-white px-4 py-3 rounded-lg hover:bg-blue-700 transition-colors">
                  <Plus className="h-4 w-4" />
                  <span>Buy More Tokens</span>
                </button>
                <button className="flex items-center justify-center space-x-2 bg-gray-100 text-gray-700 px-4 py-3 rounded-lg hover:bg-gray-200 transition-colors">
                  <Download className="h-4 w-4" />
                  <span>Download Usage Report</span>
                </button>
                <button
                  onClick={() => setIsProfileModalOpen(true)}
                  className="flex items-center justify-center space-x-2 bg-gray-100 text-gray-700 px-4 py-3 rounded-lg hover:bg-gray-200 transition-colors"
                >
                  <Edit className="h-4 w-4" />
                  <span>Edit Profile</span>
                </button>
              </div>
            </div>

            {/* Recent Activity */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <h3 className="text-lg font-semibold text-gray-900 mb-4">Recent Activity</h3>
              <div className="space-y-4">
                {[
                  { action: 'Generated blog post', time: '2 hours ago', tokens: 1200 },
                  { action: 'Created newsletter', time: '1 day ago', tokens: 800 },
                  { action: 'Generated social media posts', time: '2 days ago', tokens: 400 },
                  { action: 'Created product description', time: '3 days ago', tokens: 600 }
                ].map((activity, index) => (
                  <div key={index} className="flex items-center justify-between py-3 border-b border-gray-100 last:border-b-0">
                    <div className="flex items-center space-x-3">
                      <div className="p-2 bg-blue-100 rounded-full">
                        <PenTool className="h-4 w-4 text-blue-600" />
                      </div>
                      <div>
                        <p className="text-sm font-medium text-gray-900">{activity.action}</p>
                        <p className="text-xs text-gray-500">{activity.time}</p>
                      </div>
                    </div>
                    <div className="text-sm text-gray-600">
                      -{activity.tokens} tokens
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}

        {activeTab === 'usage' && (
          <div className="space-y-6">
            {/* Usage Stats */}
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">This Month</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.usage.thisMonth.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-blue-100 rounded-full">
                    <BarChart3 className="h-6 w-6 text-blue-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">tokens used</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Daily Average</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.usage.avgDaily}</p>
                  </div>
                  <div className="p-3 bg-green-100 rounded-full">
                    <Activity className="h-6 w-6 text-green-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">tokens per day</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Peak Day</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.usage.peakDay}</p>
                  </div>
                  <div className="p-3 bg-purple-100 rounded-full">
                    <TrendingUp className="h-6 w-6 text-purple-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">highest single day</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Words Generated</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.usage.wordsGenerated.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-yellow-100 rounded-full">
                    <FileText className="h-6 w-6 text-yellow-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">this month</p>
              </div>
            </div>

            {/* Usage Chart Placeholder */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <h3 className="text-lg font-semibold text-gray-900 mb-4">Usage Trends</h3>
              <div className="h-64 bg-gray-50 rounded-lg flex items-center justify-center">
                <div className="text-center text-gray-500">
                  <PieChart className="h-12 w-12 mx-auto mb-2" />
                  <p>Usage analytics chart would go here</p>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeTab === 'content' && (
          <div className="space-y-6">
            {/* Content Stats */}
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Total Content</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.content.totalPieces}</p>
                  </div>
                  <div className="p-3 bg-blue-100 rounded-full">
                    <FileText className="h-6 w-6 text-blue-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">pieces created</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">This Week</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.content.thisWeek}</p>
                  </div>
                  <div className="p-3 bg-green-100 rounded-full">
                    <Calendar className="h-6 w-6 text-green-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">new pieces</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Blog Posts</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.content.blogPosts}</p>
                  </div>
                  <div className="p-3 bg-purple-100 rounded-full">
                    <BookOpen className="h-6 w-6 text-purple-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">total created</p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Avg Words</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.content.avgWordsPerPiece}</p>
                  </div>
                  <div className="p-3 bg-yellow-100 rounded-full">
                    <PenTool className="h-6 w-6 text-yellow-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">per piece</p>
              </div>
            </div>

            {/* Content Breakdown */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <h3 className="text-lg font-semibold text-gray-900 mb-4">Content Breakdown</h3>
              <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
                <div className="text-center">
                  <div className="text-3xl font-bold text-blue-600">{accountData.content.blogPosts}</div>
                  <div className="text-sm text-gray-600">Blog Posts</div>
                </div>
                <div className="text-center">
                  <div className="text-3xl font-bold text-green-600">{accountData.content.newsletters}</div>
                  <div className="text-sm text-gray-600">Newsletters</div>
                </div>
                <div className="text-center">
                  <div className="text-3xl font-bold text-purple-600">{accountData.content.social}</div>
                  <div className="text-sm text-gray-600">Social Posts</div>
                </div>
              </div>
            </div>
          </div>
        )}

        {activeTab === 'api' && (
          <div className="space-y-6">
            {/* API Usage Overview */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">API Calls This Month</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.api.usage.thisMonth.toLocaleString()}</p>
                  </div>
                  <div className="p-3 bg-blue-100 rounded-full">
                    <Activity className="h-6 w-6 text-blue-600" />
                  </div>
                </div>
                <div className="mt-4">
                  <div className="flex justify-between text-sm text-gray-600 mb-1">
                    <span>Usage</span>
                    <span>{accountData.api.usage.thisMonth} / {accountData.api.usage.limit}</span>
                  </div>
                  <div className="w-full bg-gray-200 rounded-full h-2">
                    <div
                      className="bg-blue-600 h-2 rounded-full"
                      style={{ width: `${(accountData.api.usage.thisMonth / accountData.api.usage.limit) * 100}%` }}
                    ></div>
                  </div>
                </div>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Active API Keys</p>
                    <p className="text-2xl font-bold text-gray-900">{accountData.api.keys.filter(k => k.status === 'active').length}</p>
                  </div>
                  <div className="p-3 bg-green-100 rounded-full">
                    <Key className="h-6 w-6 text-green-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">
                  {accountData.api.keys.length} total keys
                </p>
              </div>
            </div>

            {/* API Keys */}
            <div className="bg-white rounded-lg shadow-sm border">
              <div className="p-6 border-b">
                <div className="flex items-center justify-between">
                  <h3 className="text-lg font-semibold text-gray-900">API Keys</h3>
                  <button className="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors flex items-center space-x-2">
                    <Plus className="h-4 w-4" />
                    <span>Create New Key</span>
                  </button>
                </div>
              </div>
              <div className="divide-y divide-gray-200">
                {accountData.api.keys.map((apiKey) => (
                  <div key={apiKey.id} className="p-6">
                    <div className="flex items-center justify-between">
                      <div className="flex-1">
                        <div className="flex items-center space-x-3">
                          <h4 className="text-sm font-medium text-gray-900">{apiKey.name}</h4>
                          <span className={`px-2 py-1 text-xs rounded-full ${
                            apiKey.status === 'active' 
                              ? 'bg-green-100 text-green-800' 
                              : 'bg-gray-100 text-gray-800'
                          }`}>
                            {apiKey.status}
                          </span>
                        </div>
                        <div className="mt-2 flex items-center space-x-4 text-sm text-gray-500">
                          <span>Created {formatDate(apiKey.created)}</span>
                          <span>Last used {formatDate(apiKey.lastUsed)}</span>
                        </div>
                        <div className="mt-3 flex items-center space-x-2">
                          <code className="bg-gray-100 px-3 py-1 rounded text-sm font-mono">
                            {showApiKey[apiKey.id] ? apiKey.key : apiKey.key.replace(/./g, '•')}
                          </code>
                          <button
                            onClick={() => toggleApiKeyVisibility(apiKey.id)}
                            className="p-1 text-gray-400 hover:text-gray-600"
                          >
                            {showApiKey[apiKey.id] ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                          </button>
                          <button
                            onClick={() => copyApiKey(apiKey.key, apiKey.id)}
                            className="p-1 text-gray-400 hover:text-gray-600"
                          >
                            {copiedKey === apiKey.id ? <Check className="h-4 w-4 text-green-600" /> : <Copy className="h-4 w-4" />}
                          </button>
                        </div>
                      </div>
                      <div className="flex items-center space-x-2">
                        <button className="p-2 text-gray-400 hover:text-gray-600">
                          <Edit className="h-4 w-4" />
                        </button>
                        <button className="p-2 text-gray-400 hover:text-red-600">
                          <Trash2 className="h-4 w-4" />
                        </button>
                      </div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}

        {activeTab === 'billing' && (
          <div className="space-y-6">
            {/* Billing Overview */}
            <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Next Billing</p>
                    <p className="text-lg font-bold text-gray-900">{formatDate(accountData.billing.nextBilling)}</p>
                  </div>
                  <div className="p-3 bg-blue-100 rounded-full">
                    <Calendar className="h-6 w-6 text-blue-600" />
                  </div>
                </div>
                <p className="text-sm text-gray-600 mt-2">
                  {formatCurrency(accountData.billing.amount)}
                </p>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Payment Method</p>
                    <p className="text-lg font-bold text-gray-900">{accountData.billing.method}</p>
                  </div>
                  <div className="p-3 bg-green-100 rounded-full">
                    <CreditCard className="h-6 w-6 text-green-600" />
                  </div>
                </div>
                <button className="text-sm text-blue-600 hover:text-blue-700 mt-2">
                  Update payment method
                </button>
              </div>

              <div className="bg-white rounded-lg shadow-sm border p-6">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-600">Status</p>
                    <p className="text-lg font-bold text-gray-900 capitalize">{accountData.billing.status}</p>
                  </div>
                  <div className={`p-3 rounded-full ${
                    accountData.billing.status === 'active' 
                      ? 'bg-green-100' 
                      : 'bg-red-100'
                  }`}>
                    {accountData.billing.status === 'active' ? (
                      <CheckCircle className="h-6 w-6 text-green-600" />
                    ) : (
                      <AlertCircle className="h-6 w-6 text-red-600" />
                    )}
                  </div>
                </div>
              </div>
            </div>

            {/* Billing History */}
            <div className="bg-white rounded-lg shadow-sm border">
              <div className="p-6 border-b">
                <h3 className="text-lg font-semibold text-gray-900">Billing History</h3>
              </div>
              <div className="divide-y divide-gray-200">
                {accountData.billing.invoices.map((invoice) => (
                  <div key={invoice.id} className="p-6 flex items-center justify-between">
                    <div>
                      <div className="flex items-center space-x-3">
                        <p className="text-sm font-medium text-gray-900">
                          Invoice #{invoice.id}
                        </p>
                        <span className={`px-2 py-1 text-xs rounded-full ${
                          invoice.status === 'paid' 
                            ? 'bg-green-100 text-green-800'
                            : invoice.status === 'pending'
                            ? 'bg-yellow-100 text-yellow-800'
                            : 'bg-red-100 text-red-800'
                        }`}>
                          {invoice.status}
                        </span>
                      </div>
                      <p className="text-sm text-gray-500 mt-1">
                        {formatDate(invoice.date)}
                      </p>
                    </div>
                    <div className="flex items-center space-x-4">
                      <p className="text-sm font-medium text-gray-900">
                        {formatCurrency(invoice.amount)}
                      </p>
                      <a
                        href={invoice.downloadUrl}
                        className="text-blue-600 hover:text-blue-700 flex items-center space-x-1"
                      >
                        <Download className="h-4 w-4" />
                        <span className="text-sm">Download</span>
                      </a>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}

        {activeTab === 'settings' && (
          <div className="space-y-6">
            {/* Account Settings */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <h3 className="text-lg font-semibold text-gray-900 mb-4">Account Settings</h3>
              <div className="space-y-4">
                <div className="flex items-center justify-between py-3 border-b border-gray-200">
                  <div>
                    <p className="text-sm font-medium text-gray-900">Email Notifications</p>
                    <p className="text-sm text-gray-500">Receive updates about your account and usage</p>
                  </div>
                  <button className="relative inline-flex h-6 w-11 items-center rounded-full bg-blue-600 transition-colors">
                    <span className="inline-block h-4 w-4 transform rounded-full bg-white transition-transform translate-x-6" />
                  </button>
                </div>
                <div className="flex items-center justify-between py-3 border-b border-gray-200">
                  <div>
                    <p className="text-sm font-medium text-gray-900">Marketing Emails</p>
                    <p className="text-sm text-gray-500">Receive tips, updates, and promotional content</p>
                  </div>
                  <button className="relative inline-flex h-6 w-11 items-center rounded-full bg-gray-200 transition-colors">
                    <span className="inline-block h-4 w-4 transform rounded-full bg-white transition-transform translate-x-1" />
                  </button>
                </div>
                <div className="flex items-center justify-between py-3">
                  <div>
                    <p className="text-sm font-medium text-gray-900">Two-Factor Authentication</p>
                    <p className="text-sm text-gray-500">Add an extra layer of security to your account</p>
                  </div>
                  <button className="text-blue-600 hover:text-blue-700 text-sm font-medium">
                    Enable
                  </button>
                </div>
              </div>
            </div>

            {/* Danger Zone */}
            <div className="bg-white rounded-lg shadow-sm border border-red-200 p-6">
              <h3 className="text-lg font-semibold text-red-900 mb-4">Danger Zone</h3>
              <div className="space-y-4">
                <div className="flex items-center justify-between py-3 border-b border-red-200">
                  <div>
                    <p className="text-sm font-medium text-red-900">Export Account Data</p>
                    <p className="text-sm text-red-600">Download all your account data and content</p>
                  </div>
                  <button className="bg-red-100 text-red-700 px-4 py-2 rounded-lg hover:bg-red-200 transition-colors text-sm">
                    Export Data
                  </button>
                </div>
                <div className="flex items-center justify-between py-3">
                  <div>
                    <p className="text-sm font-medium text-red-900">Delete Account</p>
                    <p className="text-sm text-red-600">Permanently delete your account and all data</p>
                  </div>
                  <button className="bg-red-600 text-white px-4 py-2 rounded-lg hover:bg-red-700 transition-colors text-sm">
                    Delete Account
                  </button>
                </div>
              </div>
            </div>

            {/* Sign Out */}
            <div className="bg-white rounded-lg shadow-sm border p-6">
              <button
                onClick={() => signOut()}
                className="flex items-center space-x-2 text-gray-700 hover:text-gray-900 transition-colors"
              >
                <LogOut className="h-4 w-4" />
                <span>Sign Out</span>
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Profile Edit Modal */}
      {isProfileModalOpen && (
        <ProfileEditModal
          isOpen={isProfileModalOpen}
          onClose={() => setIsProfileModalOpen(false)}
          onSave={handleProfileUpdate}
          currentProfile={{
            name: accountData.user.name,
            username: accountData.user.username,
            email: accountData.user.email,
            bio: accountData.user.bio || '',
            company: accountData.user.company || '',
            website: accountData.user.website || '',
            location: accountData.user.location || '',
            avatarId: accountData.user.avatarId
          }}
        />
      )}
    </div>
  );
}

// Main Account Page Component with Hydration Safety
export default function AccountPage() {
  return (
    <HydrationSafeWrapper>
      <AccountPageContent />
    </HydrationSafeWrapper>
  );
}
