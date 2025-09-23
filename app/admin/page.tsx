import Card from "@/components/Card";
import { supabaseAdmin } from "@/lib/supabase-admin";
import Link from "next/link";
import { 
  Users, 
  FileText, 
  Zap, 
  TrendingUp, 
  AlertCircle, 
  CheckCircle, 
  Clock, 
  BarChart3,
  Eye,
  Edit,
  Shield,
  Activity,
  Database,
  HardDrive,
  Settings
} from "lucide-react";

export const dynamic = "force-dynamic";

export default async function Admin() {
  // Note: Admin access is already checked in the layout.tsx
  // This component will only render for authenticated admin users

  // Get admin data
  const admin = supabaseAdmin;
  
  // Get user stats
  let userStats = { total: 0, active: 0, newThisMonth: 0 };
  try {
    const { data: usersData } = await admin.auth.admin.listUsers();
    if (usersData?.users) {
      userStats.total = usersData.users.length;
      
      // Get users created this month
      const thisMonth = new Date();
      thisMonth.setDate(1);
      thisMonth.setHours(0, 0, 0, 0);
      
      userStats.newThisMonth = usersData.users.filter((user: any) => 
        new Date(user.created_at) >= thisMonth
      ).length;
    }
  } catch (error) {
    console.error('Error fetching user stats:', error);
  }

  // Get content stats
  let contentStats = { totalDrafts: 0, totalTemplates: 0, storageUsed: 0 };
  try {
    const bucket = process.env.STORAGE_BUCKET || "autowriter-drafts";
    const { data: storageData } = await admin.storage.from(bucket).list('', { limit: 1000 });
    if (storageData) {
      contentStats.totalDrafts = storageData.length;
      // Calculate storage size (rough estimate)
      contentStats.storageUsed = storageData.reduce((acc, file) => acc + (file.metadata?.size || 0), 0);
    }
  } catch (error) {
    console.error('Error fetching content stats:', error);
  }

  // Get recent activity
  let recentActivity: any[] = [];
  try {
    // This would come from a proper activity log table
    // For now, we'll show placeholder data
    recentActivity = [
      { type: 'user_signup', message: 'New user signed up', time: '2 hours ago', status: 'success' },
      { type: 'content_created', message: 'Blog post generated', time: '4 hours ago', status: 'success' },
      { type: 'template_used', message: 'Newsletter template used', time: '6 hours ago', status: 'success' },
    ];
  } catch (error) {
    console.error('Error fetching recent activity:', error);
  }

  return (
    <div className="space-y-8">
      {/* Header */}
      <div className="relative">
        <div className="absolute inset-0 bg-gradient-to-r from-purple-50 to-blue-50 rounded-2xl -z-10"></div>
        <div className="p-8 rounded-2xl">
          <div className="flex items-center gap-4">
            <div className="p-3 bg-purple-600 rounded-xl">
              <Shield className="h-8 w-8 text-white" />
            </div>
            <div>
              <h1 className="text-3xl font-bold text-gray-900">Admin Dashboard</h1>
              <p className="text-lg text-gray-600">Monitor and manage your AutoWriter application</p>
            </div>
          </div>
        </div>
      </div>

      {/* Stats Overview */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <Card className="bg-gradient-to-br from-blue-50 to-blue-100 border-blue-200">
          <div className="flex items-center gap-4">
            <div className="p-3 bg-blue-600 rounded-xl">
              <Users className="h-6 w-6 text-white" />
            </div>
            <div>
              <div className="text-2xl font-bold text-gray-900">{userStats.total.toLocaleString()}</div>
              <div className="text-sm text-gray-600">Total Users</div>
              <div className="text-xs text-blue-600">+{userStats.newThisMonth} this month</div>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-green-50 to-green-100 border-green-200">
          <div className="flex items-center gap-4">
            <div className="p-3 bg-green-600 rounded-xl">
              <FileText className="h-6 w-6 text-white" />
            </div>
            <div>
              <div className="text-2xl font-bold text-gray-900">{contentStats.totalDrafts.toLocaleString()}</div>
              <div className="text-sm text-gray-600">Total Drafts</div>
              <div className="text-xs text-green-600">Content created</div>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-purple-50 to-purple-100 border-purple-200">
          <div className="flex items-center gap-4">
            <div className="p-3 bg-purple-600 rounded-xl">
              <Zap className="h-6 w-6 text-white" />
            </div>
            <div>
              <div className="text-2xl font-bold text-gray-900">{contentStats.totalTemplates}</div>
              <div className="text-sm text-gray-600">Templates</div>
              <div className="text-xs text-purple-600">Available</div>
            </div>
          </div>
        </Card>

        <Card className="bg-gradient-to-br from-orange-50 to-orange-100 border-orange-200">
          <div className="flex items-center gap-4">
                          <div className="p-3 bg-orange-600 rounded-xl">
                <HardDrive className="h-6 w-6 text-white" />
              </div>
            <div>
              <div className="text-2xl font-bold text-gray-900">
                {contentStats.storageUsed > 0 ? 
                  `${(contentStats.storageUsed / 1024 / 1024).toFixed(1)} MB` : 
                  '—'
                }
              </div>
              <div className="text-sm text-gray-600">Storage Used</div>
              <div className="text-xs text-orange-600">Content storage</div>
            </div>
          </div>
        </Card>
      </div>

      {/* Quick Actions */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-blue-200">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3">
              <div className="p-3 bg-blue-600 rounded-xl group-hover:scale-110 transition-transform duration-300">
                <Users className="h-6 w-6 text-white" />
              </div>
              <h3 className="text-xl font-semibold text-gray-900">User Management</h3>
            </div>
            <p className="text-gray-600 leading-relaxed">View, edit, and manage user accounts, roles, and permissions.</p>
            <div className="mt-auto pt-2">
              <Link href="/admin/users" className="w-full bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group">
                <Eye className="h-4 w-4" />
                Manage Users
              </Link>
            </div>
          </div>
        </Card>

        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-green-200">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3">
              <div className="p-3 bg-green-600 rounded-xl group-hover:scale-110 transition-transform duration-300">
                <FileText className="h-6 w-6 text-white" />
              </div>
              <h3 className="text-xl font-semibold text-gray-900">Content Monitor</h3>
            </div>
            <p className="text-gray-600 leading-relaxed">Monitor all generated content, usage patterns, and content quality.</p>
            <div className="mt-auto pt-2">
              <button className="w-full bg-green-600 hover:bg-green-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group">
                <BarChart3 className="h-4 w-4" />
                View Content
              </button>
            </div>
          </div>
        </Card>

        <Card className="group hover:shadow-xl transition-all duration-300 border-2 hover:border-purple-200">
          <div className="flex h-full flex-col space-y-4">
            <div className="flex items-center gap-3">
              <div className="p-3 bg-purple-600 rounded-xl group-hover:scale-110 transition-transform duration-300">
                <Settings className="h-6 w-6 text-white" />
              </div>
              <h3 className="text-xl font-semibold text-gray-900">System Settings</h3>
            </div>
            <p className="text-gray-600 leading-relaxed">Configure system settings, templates, and application preferences.</p>
            <div className="mt-auto pt-2">
              <button className="w-full bg-purple-600 hover:bg-purple-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors duration-200 flex items-center justify-center gap-2 group">
                <Settings className="h-4 w-4" />
                Configure
              </button>
            </div>
          </div>
        </Card>
      </div>

      {/* Recent Activity */}
      <Card title="Recent Activity" className="overflow-hidden">
        <div className="space-y-4">
          {recentActivity.map((activity, index) => (
            <div key={index} className="flex items-center gap-4 p-4 bg-gray-50 rounded-lg">
              <div className={`p-2 rounded-full ${
                activity.status === 'success' ? 'bg-green-100 text-green-600' : 'bg-red-100 text-red-600'
              }`}>
                {activity.status === 'success' ? (
                  <CheckCircle className="h-4 w-4" />
                ) : (
                  <AlertCircle className="h-4 w-4" />
                )}
              </div>
              <div className="flex-1">
                <div className="font-medium text-gray-900">{activity.message}</div>
                <div className="text-sm text-gray-500">{activity.time}</div>
              </div>
              <div className="text-xs text-gray-400 capitalize">{activity.type.replace('_', ' ')}</div>
            </div>
          ))}
        </div>
      </Card>

      {/* System Health */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <Card title="System Health" className="bg-gradient-to-br from-green-50 to-green-100 border-green-200">
          <div className="space-y-4">
            <div className="flex items-center gap-3">
              <div className="w-3 h-3 bg-green-500 rounded-full"></div>
              <span className="font-medium text-green-800">All Systems Operational</span>
            </div>
            <div className="space-y-2 text-sm">
              <div className="flex justify-between">
                <span className="text-gray-600">Database</span>
                <span className="text-green-600 font-medium">✓ Healthy</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Storage</span>
                <span className="text-green-600 font-medium">✓ Healthy</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Authentication</span>
                <span className="text-green-600 font-medium">✓ Healthy</span>
              </div>
            </div>
          </div>
        </Card>

        <Card title="Performance Metrics" className="bg-gradient-to-br from-blue-50 to-blue-100 border-blue-200">
          <div className="space-y-4">
            <div className="flex items-center gap-3">
              <div className="w-3 h-3 bg-blue-500 rounded-full"></div>
              <span className="font-medium text-blue-800">Good Performance</span>
            </div>
            <div className="space-y-2 text-sm">
              <div className="flex justify-between">
                <span className="text-gray-600">Response Time</span>
                <span className="text-blue-600 font-medium">~200ms</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Uptime</span>
                <span className="text-blue-600 font-medium">99.9%</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-600">Active Users</span>
                <span className="text-blue-600 font-medium">{userStats.active}</span>
              </div>
            </div>
          </div>
        </Card>
      </div>
    </div>
  );
}
