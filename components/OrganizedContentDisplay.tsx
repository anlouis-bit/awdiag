import React, { useState, useMemo } from 'react';
import { ChevronDown, ChevronUp, Edit3, Download, Copy, Check } from 'lucide-react';

interface ContentSection {
  id: string;
  title: string;
  content: string;
  type: 'main' | 'tldr' | 'seo' | 'email' | 'other';
  icon?: string;
}

interface OrganizedContentDisplayProps {
  content: string;
  title: string;
  onEdit?: (sectionId: string, newContent: string) => void;
  onDownload?: (format: 'md' | 'txt' | 'html') => void;
}

export default function OrganizedContentDisplay({ 
  content, 
  title, 
  onEdit, 
  onDownload 
}: OrganizedContentDisplayProps) {
  const [expandedSections, setExpandedSections] = useState<Set<string>>(new Set(['main']));
  const [editingSections, setEditingSections] = useState<Set<string>>(new Set());
  const [editedContent, setEditedContent] = useState<Record<string, string>>({});
  const [copiedSection, setCopiedSection] = useState<string | null>(null);

  // Parse content into organized sections
  const sections = useMemo(() => {
    const parsedSections: ContentSection[] = [];
    
    // Split content by major sections
    const parts = content.split(/(?=\*\*[A-Z_]+\*\*)|(?=---)/);
    
    for (let i = 0; i < parts.length; i++) {
      const part = parts[i].trim();
      if (!part) continue;
      
      // Main content (everything before TL;DR or first ---)
      if (i === 0 || (!part.includes('**') && !part.includes('---'))) {
        // Extract the main newsletter content
        const mainContent = part
          .replace(/^\*\*MARKDOWN_BODY\*\*\s*/, '')
          .replace(/^Generated Content\s*Content generated successfully!\s*/, '')
          .trim();
        
        if (mainContent) {
          parsedSections.push({
            id: 'main',
            title: '📝 Main Content',
            content: mainContent,
            type: 'main'
          });
        }
      }
      // TL;DR Section
      else if (part.includes('TL;DR') || part.includes('## TL;DR')) {
        const tldrContent = part.replace(/^---\s*/, '').trim();
        parsedSections.push({
          id: 'tldr',
          title: '⚡ TL;DR Summary',
          content: tldrContent,
          type: 'tldr'
        });
      }
      // SEO Section
      else if (part.includes('**SEO:**') || part.includes('SEO:')) {
        const seoContent = part.replace(/^\*\*SEO:\*\*\s*/, '').trim();
        parsedSections.push({
          id: 'seo',
          title: '🏷️ SEO Tags',
          content: seoContent,
          type: 'seo'
        });
      }
      // BEEHIIV/Email Section
      else if (part.includes('**BEEHIIV:**') || part.includes('BEEHIIV:')) {
        const emailContent = part.replace(/^\*\*BEEHIIV:\*\*\s*/, '').trim();
        parsedSections.push({
          id: 'email',
          title: '📧 Email Version',
          content: emailContent,
          type: 'email'
        });
      }
      // Other sections
      else if (part.trim()) {
        parsedSections.push({
          id: `section-${i}`,
          title: `📄 Section ${i}`,
          content: part.trim(),
          type: 'other'
        });
      }
    }
    
    return parsedSections;
  }, [content]);

  const toggleSection = (sectionId: string) => {
    const newExpanded = new Set(expandedSections);
    if (newExpanded.has(sectionId)) {
      newExpanded.delete(sectionId);
    } else {
      newExpanded.add(sectionId);
    }
    setExpandedSections(newExpanded);
  };

  const startEditing = (sectionId: string) => {
    setEditingSections(new Set([...editingSections, sectionId]));
    const section = sections.find(s => s.id === sectionId);
    if (section) {
      setEditedContent({ ...editedContent, [sectionId]: section.content });
    }
  };

  const saveEdit = (sectionId: string) => {
    const newContent = editedContent[sectionId];
    if (newContent && onEdit) {
      onEdit(sectionId, newContent);
    }
    const newEditing = new Set(editingSections);
    newEditing.delete(sectionId);
    setEditingSections(newEditing);
  };

  const cancelEdit = (sectionId: string) => {
    const newEditing = new Set(editingSections);
    newEditing.delete(sectionId);
    setEditingSections(newEditing);
    const newEditedContent = { ...editedContent };
    delete newEditedContent[sectionId];
    setEditedContent(newEditedContent);
  };

  const copySection = async (sectionId: string, content: string) => {
    try {
      await navigator.clipboard.writeText(content);
      setCopiedSection(sectionId);
      setTimeout(() => setCopiedSection(null), 2000);
    } catch (err) {
      console.error('Failed to copy:', err);
    }
  };

  const getSectionColor = (type: ContentSection['type']) => {
    switch (type) {
      case 'main': return 'border-blue-200 bg-blue-50';
      case 'tldr': return 'border-green-200 bg-green-50';
      case 'seo': return 'border-purple-200 bg-purple-50';
      case 'email': return 'border-orange-200 bg-orange-50';
      default: return 'border-gray-200 bg-gray-50';
    }
  };

  return (
    <div className="space-y-4">
      {/* Header with download options */}
      <div className="bg-white border border-gray-200 rounded-lg p-4">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-xl font-semibold text-gray-900">{title}</h2>
            <p className="text-sm text-gray-600">Content generated successfully! Click sections to expand/collapse.</p>
          </div>
          <div className="flex gap-2">
            <button
              onClick={() => onDownload?.('md')}
              className="flex items-center gap-2 px-3 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
            >
              <Download className="w-4 h-4" />
              .md
            </button>
            <button
              onClick={() => onDownload?.('txt')}
              className="flex items-center gap-2 px-3 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors"
            >
              <Download className="w-4 h-4" />
              .txt
            </button>
          </div>
        </div>
      </div>

      {/* Organized sections */}
      <div className="space-y-3">
        {sections.map((section) => {
          const isExpanded = expandedSections.has(section.id);
          const isEditing = editingSections.has(section.id);
          const displayContent = isEditing ? editedContent[section.id] : section.content;
          
          return (
            <div
              key={section.id}
              className={`border rounded-lg overflow-hidden ${getSectionColor(section.type)}`}
            >
              {/* Section Header */}
              <div
                className="flex items-center justify-between p-4 cursor-pointer hover:bg-white/50 transition-colors"
                onClick={() => toggleSection(section.id)}
              >
                <div className="flex items-center gap-3">
                  <span className="text-lg font-medium">{section.title}</span>
                  <span className="text-xs text-gray-500 bg-white px-2 py-1 rounded">
                    {section.content.length} chars
                  </span>
                </div>
                <div className="flex items-center gap-2">
                  {isExpanded && (
                    <>
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          copySection(section.id, section.content);
                        }}
                        className="p-1 hover:bg-white rounded transition-colors"
                        title="Copy section"
                      >
                        {copiedSection === section.id ? (
                          <Check className="w-4 h-4 text-green-600" />
                        ) : (
                          <Copy className="w-4 h-4 text-gray-600" />
                        )}
                      </button>
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          startEditing(section.id);
                        }}
                        className="p-1 hover:bg-white rounded transition-colors"
                        title="Edit section"
                      >
                        <Edit3 className="w-4 h-4 text-gray-600" />
                      </button>
                    </>
                  )}
                  {isExpanded ? (
                    <ChevronUp className="w-5 h-5 text-gray-600" />
                  ) : (
                    <ChevronDown className="w-5 h-5 text-gray-600" />
                  )}
                </div>
              </div>

              {/* Section Content */}
              {isExpanded && (
                <div className="border-t bg-white p-4">
                  {isEditing ? (
                    <div className="space-y-3">
                      <textarea
                        value={editedContent[section.id] || ''}
                        onChange={(e) => setEditedContent({
                          ...editedContent,
                          [section.id]: e.target.value
                        })}
                        className="w-full h-64 p-3 border border-gray-300 rounded-lg font-mono text-sm resize-y"
                        placeholder="Edit content..."
                      />
                      <div className="flex gap-2">
                        <button
                          onClick={() => saveEdit(section.id)}
                          className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors"
                        >
                          Save Changes
                        </button>
                        <button
                          onClick={() => cancelEdit(section.id)}
                          className="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors"
                        >
                          Cancel
                        </button>
                      </div>
                    </div>
                  ) : (
                    <div className="prose prose-sm max-w-none">
                      {section.type === 'seo' || section.type === 'email' ? (
                        <pre className="bg-gray-100 p-3 rounded text-xs overflow-x-auto">
                          {displayContent}
                        </pre>
                      ) : (
                        <div 
                          className="whitespace-pre-wrap"
                          dangerouslySetInnerHTML={{
                            __html: displayContent
                              .replace(/^# (.+)$/gm, '<h1 class="text-2xl font-bold mb-4">$1</h1>')
                              .replace(/^## (.+)$/gm, '<h2 class="text-xl font-semibold mb-3">$1</h2>')
                              .replace(/^### (.+)$/gm, '<h3 class="text-lg font-medium mb-2">$1</h3>')
                              .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
                              .replace(/\*(.+?)\*/g, '<em>$1</em>')
                              .replace(/^- (.+)$/gm, '<li>$1</li>')
                              .replace(/(<li>.*<\/li>)/s, '<ul class="list-disc pl-6 mb-4">$1</ul>')
                              .replace(/\n\n/g, '</p><p class="mb-4">')
                              .replace(/^(?!<[h|u|l])(.+)$/gm, '<p class="mb-4">$1</p>')
                          }}
                        />
                      )}
                    </div>
                  )}
                </div>
              )}
            </div>
          );
        })}
      </div>

      {/* Summary Stats */}
      <div className="bg-gray-50 border border-gray-200 rounded-lg p-4">
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4 text-center">
          <div>
            <div className="text-2xl font-bold text-blue-600">{sections.length}</div>
            <div className="text-sm text-gray-600">Sections</div>
          </div>
          <div>
            <div className="text-2xl font-bold text-green-600">
              {Math.round(content.length / 5)}
            </div>
            <div className="text-sm text-gray-600">Est. Words</div>
          </div>
          <div>
            <div className="text-2xl font-bold text-purple-600">{content.length}</div>
            <div className="text-sm text-gray-600">Characters</div>
          </div>
          <div>
            <div className="text-2xl font-bold text-orange-600">
              {Math.round(content.length / 1000)}
            </div>
            <div className="text-sm text-gray-600">KB Size</div>
          </div>
        </div>
      </div>
    </div>
  );
}

