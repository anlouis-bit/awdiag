"use client";

import React, { useState, useEffect } from "react";
import Card from "@/components/Card";
import { 
  FileText, 
  Download, 
  Edit, 
  Trash2, 
  Calendar,
  User,
  Tag,
  Clock,
  Database,
  CheckCircle,
  AlertCircle,
  Loader2,
  Target,
  Users,
  Zap,
  Sparkles,
  Eye,
  ChevronDown,
  X,
  Maximize2,
  Copy
} from "lucide-react";

interface Draft {
  id: string;
  title: string;
  content_type: string;
  topic: string;
  audience: string;
  goal: string;
  main_content: string;
  author_name?: string;
  promotional_link?: string;
  sections?: any; // JSON object with all content sections
  tags?: string[];
  created_at: string;
  updated_at: string;
  word_count?: number;
}

export default function DraftsPage() {
  const [drafts, setDrafts] = useState<Draft[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [deleteLoading, setDeleteLoading] = useState<string | null>(null);
  const [viewingDraft, setViewingDraft] = useState<Draft | null>(null);
  const [exportFormat, setExportFormat] = useState<'txt' | 'rtf' | 'md'>('md');

  // Get current user ID (hardcoded for now, ready for user system)
  const getCurrentUserId = () => {
    // TODO: Replace with actual user authentication system
    // For now, use the hardcoded UUID that works
    return '550e8400-e29b-41d4-a716-446655440000';
  };

  // Load drafts on component mount
  useEffect(() => {
    loadDrafts();
  }, []);

  async function loadDrafts() {
    setLoading(true);
    setError(null);

    try {
      const userId = getCurrentUserId();
      
      const response = await fetch(`/api/content/drafts?userId=${userId}`, {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
      });

      const data = await response.json();
      console.log('📋 Drafts response:', data);

      if (data.success) {
        setDrafts(data.drafts || []);
      } else {
        setError(data.error || 'Failed to load drafts');
      }
    } catch (e: any) {
      setError(e.message || 'Failed to load drafts');
      console.error('📋 Load drafts error:', e);
    } finally {
      setLoading(false);
    }
  }

  async function deleteDraft(draftId: string) {
    if (!confirm('Are you sure you want to delete this draft? This action cannot be undone.')) {
      return;
    }

    setDeleteLoading(draftId);

    try {
      const response = await fetch(`/api/content/delete`, {
        method: 'DELETE',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ 
          contentId: draftId,
          userId: getCurrentUserId()
        }),
      });

      const data = await response.json();

      if (data.success) {
        setDrafts(prev => prev.filter(draft => draft.id !== draftId));
        if (viewingDraft?.id === draftId) {
          setViewingDraft(null);
        }
      } else {
        setError(data.error || 'Failed to delete draft');
      }
    } catch (e: any) {
      setError(e.message || 'Failed to delete draft');
      console.error('🗑️ Delete draft error:', e);
    } finally {
      setDeleteLoading(null);
    }
  }

  async function exportDraft(draft: Draft, format: 'txt' | 'rtf' | 'md') {
    try {
      const response = await fetch('/api/content/export', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          contentId: draft.id,
          format: format,
          userId: getCurrentUserId()
        }),
      });

      if (response.ok) {
        const blob = await response.blob();
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = `${draft.title.replace(/[^a-zA-Z0-9]/g, '_')}.${format}`;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
      } else {
        const errorData = await response.json();
        setError(errorData.error || 'Failed to export draft');
      }
    } catch (e: any) {
      setError(e.message || 'Failed to export draft');
      console.error('📥 Export draft error:', e);
    }
  }

  function editDraft(draft: Draft) {
    // Navigate to AutoWriter with draft data
    const params = new URLSearchParams({
      edit: 'true',
      draftId: draft.id,
      topic: draft.topic,
      audience: draft.audience,
      goal: draft.goal,
      contentType: draft.content_type,
      ...(draft.author_name && { authorName: draft.author_name }),
      ...(draft.promotional_link && { promotionalLink: draft.promotional_link })
    });
    
    window.location.href = `/app/autowriter?${params.toString()}`;
  }

  function formatDate(dateString: string) {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    });
  }

  function truncateContent(content: string, maxLength: number = 200) {
    if (content.length <= maxLength) return content;
    return content.substring(0, maxLength) + '...';
  }

  function getWordCount(content: string): number {
    if (!content || typeof content !== 'string') return 0;
    return content.trim().split(/\s+/).filter(word => word.length > 0).length;
  }

  function copyToClipboard(text: string) {
    navigator.clipboard.writeText(text);
    // You could add a toast notification here
  }

  // Parse sections from draft
  function getSections(draft: Draft): Record<string, any> | null {
    try {
      if (draft.sections && typeof draft.sections === 'object') {
        return draft.sections;
      }
      if (typeof draft.sections === 'string') {
        return JSON.parse(draft.sections);
      }
    } catch (e) {
      console.error('Error parsing sections:', e);
    }
    return null;
  }

  return (
    <div className="max-w-7xl mx-auto space-y-6">
      {/* Header */}
      <div className="text-center space-y-2">
        <div className="inline-flex items-center gap-2 bg-purple-50 text-purple-700 px-4 py-2 rounded-full">
          <FileText className="w-4 h-4" />
          <span className="font-semibold">Content Drafts</span>
        </div>
        <h1 className="text-3xl font-bold text-gray-900">Your Content Library</h1>
        <p className="text-lg text-gray-600 max-w-2xl mx-auto">
          Manage, edit, and download all your generated content in one place.
        </p>
      </div>

      {/* Database Status */}
      <div className="flex justify-center">
        <Card className="bg-gradient-to-br from-green-50 to-blue-50 border-green-200 w-fit" bodyClassName="py-2">
          <div className="flex items-center gap-3">
            <div className="flex items-center gap-2">
              <Database className="w-4 h-4 text-green-600" />
              <span className="font-medium text-gray-900">Database Status</span>
            </div>
            <div className="flex items-center gap-2">
              <div className="w-2 h-2 bg-green-500 rounded-full"></div>
              <span className="text-sm text-gray-700">Connected</span>
            </div>
            <div className="text-sm text-gray-600">
              {drafts.length} {drafts.length === 1 ? 'draft' : 'drafts'} found
            </div>
          </div>
        </Card>
      </div>

      {/* Export Format Selector */}
      <div className="flex justify-center">
        <Card className="bg-gradient-to-br from-blue-50 to-indigo-50 border-blue-200 w-fit" bodyClassName="py-2">
          <div className="flex items-center gap-3">
            <span className="font-medium text-gray-900">Export Format:</span>
            <select
              value={exportFormat}
              onChange={(e) => setExportFormat(e.target.value as 'txt' | 'rtf' | 'md')}
              className="px-3 py-1 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="md">Markdown (.md)</option>
              <option value="txt">Plain Text (.txt)</option>
              <option value="rtf">Rich Text (.rtf)</option>
            </select>
          </div>
        </Card>
      </div>

      {/* Loading State */}
      {loading && (
        <div className="flex justify-center py-12">
          <div className="flex items-center gap-3">
            <Loader2 className="w-6 h-6 animate-spin text-blue-600" />
            <span className="text-lg text-gray-600">Loading your drafts...</span>
          </div>
        </div>
      )}

      {/* Error State */}
      {error && (
        <Card className="border-red-200 bg-red-50" bodyClassName="py-4">
          <div className="flex items-center gap-3">
            <AlertCircle className="w-5 h-5 text-red-600" />
            <div>
              <h3 className="font-semibold text-red-800">Error Loading Drafts</h3>
              <p className="text-red-700 text-sm">{error}</p>
              <button 
                onClick={() => {
                  setError(null);
                  loadDrafts();
                }}
                className="mt-2 px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm"
              >
                Try Again
              </button>
            </div>
          </div>
        </Card>
      )}

      {/* Empty State */}
      {!loading && !error && drafts.length === 0 && (
        <Card className="border-gray-200 bg-gray-50" bodyClassName="py-8">
          <div className="text-center space-y-4">
            <FileText className="w-12 h-12 text-gray-400 mx-auto" />
            <div>
              <h3 className="text-lg font-semibold text-gray-900">No Drafts Yet</h3>
              <p className="text-gray-600">
                Generate your first piece of content to see it here.
              </p>
            </div>
            <a
              href="/app/autowriter"
              className="inline-flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
            >
              <Sparkles className="w-4 h-4" />
              Create Content
            </a>
          </div>
        </Card>
      )}

      {/* Drafts Grid */}
      {!loading && !error && drafts.length > 0 && (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          {drafts.map((draft) => {
            const sections = getSections(draft);
            const mainWordCount = getWordCount(draft.main_content);
            const sectionsWordCount = sections 
              ? Object.values(sections).reduce((acc: number, section: any) => {
                  return acc + (typeof section === 'string' ? getWordCount(section) : 0);
                }, 0)
              : 0;
            const totalWordCount = mainWordCount + sectionsWordCount;

            return (
              <Card key={draft.id} className="border-gray-200 hover:border-blue-300 transition-colors" bodyClassName="py-4">
                <div className="space-y-3">
                  {/* Header */}
                  <div className="space-y-2">
                    <div className="flex items-start justify-between gap-2">
                      <h3 className="font-semibold text-gray-900 line-clamp-2 flex-1">
                        {draft.title}
                      </h3>
                      <span className={`px-2 py-1 rounded-full text-xs font-medium ${
                        draft.content_type === 'blog' 
                          ? 'bg-blue-100 text-blue-700' 
                          : 'bg-green-100 text-green-700'
                      }`}>
                        {draft.content_type}
                      </span>
                    </div>
                    
                    {/* Meta Info */}
                    <div className="space-y-1 text-xs text-gray-600">
                      <div className="flex items-center gap-2">
                        <Target className="w-3 h-3" />
                        <span>Topic: {draft.topic}</span>
                      </div>
                      <div className="flex items-center gap-2">
                        <Users className="w-3 h-3" />
                        <span>Audience: {draft.audience}</span>
                      </div>
                      <div className="flex items-center gap-2">
                        <Zap className="w-3 h-3" />
                        <span>Goal: {draft.goal}</span>
                      </div>
                      {draft.author_name && (
                        <div className="flex items-center gap-2">
                          <User className="w-3 h-3" />
                          <span>Author: {draft.author_name}</span>
                        </div>
                      )}
                    </div>
                  </div>

                  {/* Content Preview */}
                  <div className="bg-gray-50 rounded-lg p-3">
                    <p className="text-sm text-gray-700 line-clamp-3">
                      {truncateContent(draft.main_content.replace(/[#*]/g, '').trim())}
                    </p>
                    {sections && (
                      <div className="mt-2 text-xs text-blue-600">
                        + {Object.keys(sections).length} additional sections (TL;DR, Social Posts, etc.)
                      </div>
                    )}
                  </div>

                  {/* Footer */}
                  <div className="space-y-3">
                    {/* Stats */}
                    <div className="flex items-center justify-between text-xs text-gray-500">
                      <div className="flex items-center gap-2">
                        <Clock className="w-3 h-3" />
                        <span>{formatDate(draft.created_at)}</span>
                      </div>
                      <div className="flex items-center gap-1">
                        <span>{totalWordCount} words</span>
                      </div>
                    </div>

                    {/* Actions */}
                    <div className="grid grid-cols-2 gap-2">
                      <button
                        onClick={() => setViewingDraft(draft)}
                        className="flex items-center justify-center gap-1 px-3 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors text-sm"
                      >
                        <Eye className="w-3 h-3" />
                        View
                      </button>
                      
                      <button
                        onClick={() => editDraft(draft)}
                        className="flex items-center justify-center gap-1 px-3 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm"
                      >
                        <Edit className="w-3 h-3" />
                        Edit
                      </button>
                      
                      <button
                        onClick={() => exportDraft(draft, exportFormat)}
                        className="flex items-center justify-center gap-1 px-3 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm"
                      >
                        <Download className="w-3 h-3" />
                        Export
                      </button>
                      
                      <button
                        onClick={() => deleteDraft(draft.id)}
                        disabled={deleteLoading === draft.id}
                        className="flex items-center justify-center gap-1 px-3 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm disabled:opacity-50"
                      >
                        {deleteLoading === draft.id ? (
                          <Loader2 className="w-3 h-3 animate-spin" />
                        ) : (
                          <Trash2 className="w-3 h-3" />
                        )}
                      </button>
                    </div>
                  </div>
                </div>
              </Card>
            );
          })}
        </div>
      )}

      {/* Quick Actions */}
      <div className="flex justify-center">
        <Card className="bg-gradient-to-br from-blue-50 to-purple-50 border-blue-200 w-fit" bodyClassName="py-3">
          <div className="flex items-center gap-4">
            <a
              href="/app/autowriter"
              className="flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
            >
              <Sparkles className="w-4 h-4" />
              Create New Content
            </a>
            
            <button
              onClick={loadDrafts}
              className="flex items-center gap-2 px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors"
            >
              <Database className="w-4 h-4" />
              Refresh Drafts
            </button>
          </div>
        </Card>
      </div>

      {/* Draft Viewer Modal */}
      {viewingDraft && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
          <div className="bg-white rounded-lg max-w-4xl w-full max-h-[90vh] overflow-hidden">
            {/* Modal Header */}
            <div className="flex items-center justify-between p-4 border-b border-gray-200">
              <div>
                <h2 className="text-xl font-semibold text-gray-900">{viewingDraft.title}</h2>
                <p className="text-sm text-gray-600">
                  {formatDate(viewingDraft.created_at)} • {getWordCount(viewingDraft.main_content)} words
                </p>
              </div>
              <div className="flex items-center gap-2">
                <button
                  onClick={() => copyToClipboard(viewingDraft.main_content)}
                  className="p-2 text-gray-600 hover:text-gray-900 hover:bg-gray-100 rounded-lg"
                  title="Copy to clipboard"
                >
                  <Copy className="w-4 h-4" />
                </button>
                <button
                  onClick={() => setViewingDraft(null)}
                  className="p-2 text-gray-600 hover:text-gray-900 hover:bg-gray-100 rounded-lg"
                >
                  <X className="w-4 h-4" />
                </button>
              </div>
            </div>

            {/* Modal Content */}
            <div className="p-4 overflow-y-auto max-h-[calc(90vh-120px)]">
              {/* Meta Information */}
              <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6 p-4 bg-gray-50 rounded-lg">
                <div>
                  <span className="text-sm font-medium text-gray-700">Topic:</span>
                  <p className="text-sm text-gray-900">{viewingDraft.topic}</p>
                </div>
                <div>
                  <span className="text-sm font-medium text-gray-700">Audience:</span>
                  <p className="text-sm text-gray-900">{viewingDraft.audience}</p>
                </div>
                <div>
                  <span className="text-sm font-medium text-gray-700">Goal:</span>
                  <p className="text-sm text-gray-900">{viewingDraft.goal}</p>
                </div>
                {viewingDraft.author_name && (
                  <div>
                    <span className="text-sm font-medium text-gray-700">Author:</span>
                    <p className="text-sm text-gray-900">{viewingDraft.author_name}</p>
                  </div>
                )}
                {viewingDraft.promotional_link && (
                  <div>
                    <span className="text-sm font-medium text-gray-700">Promotional Link:</span>
                    <a href={viewingDraft.promotional_link} target="_blank" rel="noopener noreferrer" 
                       className="text-sm text-blue-600 hover:text-blue-800 break-all">
                      {viewingDraft.promotional_link}
                    </a>
                  </div>
                )}
              </div>

              {/* Main Content */}
              <div className="space-y-6">
                <div>
                  <h3 className="text-lg font-semibold text-gray-900 mb-3">Main Content</h3>
                  <div className="prose max-w-none">
                    <div className="whitespace-pre-wrap text-gray-700 bg-white border border-gray-200 rounded-lg p-4">
                      {viewingDraft.main_content}
                    </div>
                  </div>
                </div>

                {/* Additional Sections */}
                {(() => {
                  const sections = getSections(viewingDraft);
                  if (!sections) return null;

                  return Object.entries(sections).map(([key, content]) => (
                    <div key={key}>
                      <h3 className="text-lg font-semibold text-gray-900 mb-3 capitalize">
                        {key.replace(/([A-Z])/g, ' $1').replace(/^./, str => str.toUpperCase())}
                      </h3>
                      <div className="prose max-w-none">
                        <div className="whitespace-pre-wrap text-gray-700 bg-white border border-gray-200 rounded-lg p-4">
                          {typeof content === 'string' ? content : JSON.stringify(content, null, 2)}
                        </div>
                      </div>
                    </div>
                  ));
                })()}
              </div>
            </div>

            {/* Modal Footer */}
            <div className="flex items-center justify-between p-4 border-t border-gray-200">
              <div className="flex gap-2">
                <button
                  onClick={() => editDraft(viewingDraft)}
                  className="flex items-center gap-2 px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors"
                >
                  <Edit className="w-4 h-4" />
                  Edit in AutoWriter
                </button>
                <button
                  onClick={() => exportDraft(viewingDraft, exportFormat)}
                  className="flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
                >
                  <Download className="w-4 h-4" />
                  Export as {exportFormat.toUpperCase()}
                </button>
              </div>
              <button
                onClick={() => setViewingDraft(null)}
                className="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors"
              >
                Close
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

