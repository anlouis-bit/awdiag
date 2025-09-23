"use client";

import React, { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';
import Card from '@/components/Card';
import { FileText, Save, Download, ArrowLeft, Edit3 } from 'lucide-react';
import Link from 'next/link';

export default function EditorPage() {
  const searchParams = useSearchParams();
  const [content, setContent] = useState('');
  const [title, setTitle] = useState('');
  const [isEditing, setIsEditing] = useState(false);

  useEffect(() => {
    // Get content, title, and fileUrl from URL parameters
    const contentParam = searchParams.get('content');
    const titleParam = searchParams.get('title');
    const fileUrlParam = searchParams.get('fileUrl');
    
    if (contentParam) {
      setContent(decodeURIComponent(contentParam));
    }
    if (titleParam) {
      setTitle(decodeURIComponent(titleParam));
    }
    
    // If we have a fileUrl, load the content from it
    if (fileUrlParam) {
      const fileUrl = decodeURIComponent(fileUrlParam);
      loadContentFromFile(fileUrl);
    }
  }, [searchParams]);

  const loadContentFromFile = async (fileUrl: string) => {
    try {
      console.log('Loading content from file URL:', fileUrl);
      const response = await fetch(fileUrl);
      
      if (!response.ok) {
        throw new Error(`Failed to load file: ${response.status}`);
      }
      
      const content = await response.text();
      setContent(content);
      console.log('Content loaded successfully:', content.substring(0, 100) + '...');
      
    } catch (error) {
      console.error('Error loading content from file:', error);
      alert('Failed to load content from file. Please try again.');
    }
  };

  const handleSave = () => {
    // Save content to localStorage for now
    localStorage.setItem('autowriter-draft', JSON.stringify({
      title,
      content,
      timestamp: new Date().toISOString()
    }));
    
    // Show success message
    alert('Content saved successfully!');
  };

  const handleDownload = () => {
    const blob = new Blob([content], { type: 'text/markdown' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `${title || 'generated-content'}.md`;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
  };

  const wordCount = content.split(/\s+/).filter(word => word.length > 0).length;
  const charCount = content.length;

  return (
    <div className="max-w-6xl mx-auto space-y-6 p-4">
      {/* Header */}
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-4">
          <Link 
            href="/app/autowriter"
            className="flex items-center gap-2 text-gray-600 hover:text-gray-800 transition-colors"
          >
            <ArrowLeft className="w-4 h-4" />
            Back to AutoWriter
          </Link>
          <div className="w-px h-6 bg-gray-300"></div>
          <div className="flex items-center gap-2">
            <FileText className="w-5 h-5 text-blue-600" />
            <h1 className="text-2xl font-bold text-gray-900">Content Editor</h1>
          </div>
        </div>
        
        <div className="flex items-center gap-3">
          <button
            onClick={() => setIsEditing(!isEditing)}
            className={`flex items-center gap-2 px-4 py-2 rounded-lg font-medium transition-colors ${
              isEditing 
                ? 'bg-blue-100 text-blue-700 hover:bg-blue-200' 
                : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
            }`}
          >
            <Edit3 className="w-4 h-4" />
            {isEditing ? 'Preview' : 'Edit'}
          </button>
          
          <button
            onClick={handleSave}
            className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg font-medium transition-colors"
          >
            <Save className="w-4 h-4" />
            Save
          </button>
          
          <button
            onClick={handleDownload}
            className="flex items-center gap-2 bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg font-medium transition-colors"
          >
            <Download className="w-4 h-4" />
            Download
          </button>
        </div>
      </div>

      {/* Content Stats */}
      <Card className="bg-gray-50">
        <div className="flex items-center justify-between text-sm text-gray-600">
          <div className="flex items-center gap-6">
            <span><strong>Title:</strong> {title || 'Untitled'}</span>
            <span><strong>Words:</strong> {wordCount}</span>
            <span><strong>Characters:</strong> {charCount}</span>
          </div>
          <span className="text-xs text-gray-500">
            Generated: {new Date().toLocaleString()}
          </span>
        </div>
      </Card>

      {/* Content Editor/Viewer */}
      <Card className="min-h-[600px]">
        {isEditing ? (
          <textarea
            value={content}
            onChange={(e) => setContent(e.target.value)}
            className="w-full h-full min-h-[600px] p-6 border-0 resize-none focus:ring-0 focus:outline-none text-gray-800 leading-relaxed"
            placeholder="Your generated content will appear here..."
          />
        ) : (
          <div className="p-6 prose prose-lg max-w-none">
            <div 
              className="whitespace-pre-wrap text-gray-800 leading-relaxed"
              dangerouslySetInnerHTML={{ 
                __html: content
                  .replace(/\n\n/g, '</p><p>')
                  .replace(/\n/g, '<br>')
                  .replace(/^/, '<p>')
                  .replace(/$/, '</p>')
              }}
            />
          </div>
        )}
      </Card>

      {/* Footer Actions */}
      <div className="flex justify-center">
        <div className="text-center text-sm text-gray-500">
          <p>Content automatically saved to your drafts</p>
          <p className="mt-1">Use the Edit button to make changes, or Download to save as a file</p>
        </div>
      </div>
    </div>
  );
}
