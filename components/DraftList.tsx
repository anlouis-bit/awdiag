"use client";

import React from "react";
import { Download, Edit, ChevronDown } from "lucide-react";
import Editor from "./Editor";

type DraftItem = {
  name: string;
  signedUrl: string;
  createdAt?: string;
  content?: string; // Add content for actual downloads
};

export default function DraftList({ items }: { items: DraftItem[] }) {
  const [expandedItem, setExpandedItem] = React.useState<string | null>(null);
  const [editingItem, setEditingItem] = React.useState<DraftItem | null>(null);

  async function downloadFile(item: DraftItem, format: 'txt' | 'md') {
    try {
      // Create content based on format
      let content = item.content || `# ${item.name}\n\nThis is a placeholder for the actual content.`;
      let filename = item.name.replace(/\.(md|txt)$/, '');
      
      if (format === 'txt') {
        content = content.replace(/^#\s+/gm, ''); // Remove markdown headers
        filename += '.txt';
      } else {
        filename += '.md';
      }

      // Create and download file
      const blob = new Blob([content], { type: 'text/plain' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
    } catch (error) {
      console.error('Download failed:', error);
    }
  }

  if (!items || items.length === 0) {
    return (
      <div className="flex items-start gap-2 text-sm text-slate-600">
        <span aria-hidden className="mt-0.5 text-slate-500">📂</span>
        <span>Your downloads folder is empty. Generated files will appear here.</span>
      </div>
    );
  }

  return (
    <>
      <ul className="divide-y">
        {items.map((it) => (
          <li key={it.name} className="flex items-center justify-between py-2">
            <div className="min-w-0">
              <div className="truncate text-sm font-medium text-slate-900">{it.name}</div>
              {it.createdAt && (
                <div className="text-xs text-slate-500">
                  {new Date(it.createdAt).toLocaleString()}
                </div>
              )}
            </div>
            <div className="flex items-center gap-2 shrink-0">
              <div className="relative">
                <button 
                  onClick={() => setExpandedItem(expandedItem === it.name ? null : it.name)}
                  className="btn-outline-gray btn-xs flex items-center gap-1"
                >
                  <Download className="h-3 w-3" />
                  Download
                  <ChevronDown className={`h-3 w-3 transition-transform ${expandedItem === it.name ? 'rotate-180' : ''}`} />
                </button>
                
                {expandedItem === it.name && (
                  <div className="absolute right-0 top-full mt-1 bg-white border border-gray-200 rounded-lg shadow-lg z-10 min-w-[120px]">
                    <button
                      onClick={() => downloadFile(it, 'txt')}
                      className="w-full text-left px-3 py-2 text-sm hover:bg-gray-50 border-b border-gray-100 last:border-b-0"
                    >
                      📄 Plain Text (.txt)
                    </button>
                    <button
                      onClick={() => downloadFile(it, 'md')}
                      className="w-full text-left px-3 py-2 text-sm hover:bg-gray-50 border-b border-gray-100 last:border-b-0"
                    >
                      📝 Markdown (.md)
                    </button>
                  </div>
                )}
              </div>
              
              <button 
                onClick={() => setEditingItem(it)} 
                className="btn-gray btn-xs flex items-center gap-1"
              >
                <Edit className="h-3 w-3" />
                Edit
              </button>
            </div>
          </li>
        ))}
      </ul>

      {/* Editor Modal */}
      <Editor
        isOpen={!!editingItem}
        onClose={() => setEditingItem(null)}
        title={editingItem ? `Editing: ${editingItem.name}` : ''}
        content={editingItem?.content || ''}
        onSave={(content) => {
          // TODO: Save changes to backend
          console.log('Saving content:', content);
          setEditingItem(null);
        }}
        showDownload={true}
        onDownload={(format) => {
          if (editingItem) {
            downloadFile(editingItem, format);
          }
        }}
      />
    </>
  );
}


