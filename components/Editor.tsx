"use client";

import React from "react";
import { X, Save, Download } from "lucide-react";

type EditorProps = {
  isOpen: boolean;
  onClose: () => void;
  title: string;
  content: string;
  onSave?: (content: string) => void;
  onDownload?: (format: 'txt' | 'md') => void;
  showDownload?: boolean;
};

export default function Editor({
  isOpen,
  onClose,
  title,
  content,
  onSave,
  onDownload,
  showDownload = false
}: EditorProps) {
  const [editedContent, setEditedContent] = React.useState(content);
  const [isSaving, setIsSaving] = React.useState(false);

  // Update content when prop changes
  React.useEffect(() => {
    setEditedContent(content);
  }, [content]);

  const handleSave = async () => {
    if (onSave) {
      setIsSaving(true);
      try {
        await onSave(editedContent);
        onClose();
      } catch (error) {
        console.error('Save failed:', error);
      } finally {
        setIsSaving(false);
      }
    } else {
      onClose();
    }
  };

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
      <div className="bg-white rounded-lg shadow-xl w-full max-w-6xl h-5/6 flex flex-col">
        {/* Modal Header */}
        <div className="flex items-center justify-between p-4 border-b border-gray-200">
          <h3 className="text-lg font-semibold text-gray-900">
            {title}
          </h3>
          <div className="flex items-center gap-2">
            {showDownload && onDownload && (
              <div className="relative">
                <button
                  onClick={() => onDownload('md')}
                  className="btn-outline-gray btn-sm flex items-center gap-1"
                >
                  <Download className="h-4 w-4" />
                  Download
                </button>
              </div>
            )}
            <button
              onClick={onClose}
              className="text-gray-400 hover:text-gray-600 p-1"
            >
              <X className="w-6 h-6" />
            </button>
          </div>
        </div>

        {/* Editor Content */}
        <div className="flex-1 p-4 overflow-hidden">
          <div className="h-full flex flex-col">
            <textarea
              className="flex-1 w-full p-4 border border-gray-300 rounded-lg resize-none font-mono text-sm leading-relaxed"
              placeholder="Start writing your content here..."
              value={editedContent}
              onChange={(e) => setEditedContent(e.target.value)}
              style={{ minHeight: '400px' }}
            />
          </div>
        </div>

        {/* Modal Footer */}
        <div className="flex items-center justify-between p-4 border-t border-gray-200">
          <div className="text-sm text-gray-500">
            Markdown supported • {editedContent.length} characters
          </div>
          <div className="flex items-center gap-2">
            <button
              onClick={onClose}
              className="btn-outline-gray"
            >
              Cancel
            </button>
            <button
              onClick={handleSave}
              disabled={isSaving}
              className="btn-blue flex items-center gap-2"
            >
              {isSaving ? (
                <>
                  <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
                  Saving...
                </>
              ) : (
                <>
                  <Save className="h-4 w-4" />
                  Save Changes
                </>
              )}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
