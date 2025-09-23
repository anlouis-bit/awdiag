"use client";

import React, { useState, useRef, useEffect } from 'react';
import { X, Info, Zap, Shield, Clock } from 'lucide-react';

type FeaturePopoverProps = {
  isOpen: boolean;
  onClose: () => void;
  feature: 'lightning-fast' | 'seo-optimized' | 'save-hours';
};

const featureData = {
  'lightning-fast': {
    title: 'Lightning Fast Content Generation',
    icon: Zap,
    tips: [
      'Use specific prompts with clear instructions for faster results',
      'Break down complex topics into smaller sections',
      'Utilize our template library for common content types',
      'Set word count limits to avoid unnecessary editing',
      'Use the "Quick Start" mode for rapid first drafts'
    ],
    example: 'Instead of "Write about marketing", try "Write a 500-word blog post about email marketing for small businesses, focusing on open rates and conversion tips."'
  },
  'seo-optimized': {
    title: 'SEO Optimization Made Simple',
    icon: Shield,
    tips: [
      'Include target keywords naturally in your content',
      'Use proper heading structure (H1, H2, H3)',
      'Write compelling meta descriptions under 160 characters',
      'Include internal and external links strategically',
      'Optimize for featured snippets with clear, concise answers'
    ],
    example: 'Structure your content with clear headings like "What is Email Marketing?" (H2), "Benefits of Email Marketing" (H2), "Best Practices" (H2), and include your target keyword naturally throughout.'
  },
  'save-hours': {
    title: 'Save Hours Every Day',
    icon: Clock,
    tips: [
      'Batch your content creation in dedicated time blocks',
      'Use our content calendar to plan ahead',
      'Create reusable templates for recurring content types',
      'Set up content workflows for your team',
      'Automate social media posts from your main content'
    ],
    example: 'Plan your week\'s content on Monday, create all blog posts on Tuesday, schedule social media content on Wednesday, and focus on strategy and engagement for the rest of the week.'
  }
};

export default function FeaturePopover({ isOpen, onClose, feature }: FeaturePopoverProps) {
  const popoverRef = useRef<HTMLDivElement>(null);
  const data = featureData[feature];

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (popoverRef.current && !popoverRef.current.contains(event.target as Node)) {
        onClose();
      }
    };

    if (isOpen) {
      document.addEventListener('mousedown', handleClickOutside);
    }

    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
    };
  }, [isOpen, onClose]);

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center">
      {/* Backdrop */}
      <div 
        className="absolute inset-0 bg-black bg-opacity-50 backdrop-blur-sm"
        onClick={onClose}
      />
      
      {/* Popover */}
      <div 
        ref={popoverRef}
        className="relative bg-white rounded-xl shadow-2xl w-full max-w-2xl mx-4 max-h-[90vh] overflow-y-auto"
      >
        {/* Header */}
        <div className="flex items-center justify-between p-6 border-b border-gray-200">
          <div className="flex items-center space-x-3">
            <div className="w-10 h-10 bg-gradient-to-br from-blue-500 to-blue-600 rounded-lg flex items-center justify-center">
              <data.icon className="w-5 h-5 text-white" />
            </div>
            <h3 className="text-xl font-semibold text-gray-900">{data.title}</h3>
          </div>
          <button
            onClick={onClose}
            className="text-gray-400 hover:text-gray-600 transition-colors"
          >
            <X className="w-6 h-6" />
          </button>
        </div>

        {/* Content */}
        <div className="p-6">
          <div className="mb-6">
            <h4 className="text-lg font-semibold text-gray-900 mb-3 flex items-center">
              <Info className="w-5 h-5 text-blue-500 mr-2" />
              How to Achieve This with AutoWriter
            </h4>
            <ul className="space-y-2">
              {data.tips.map((tip, index) => (
                <li key={index} className="flex items-start space-x-2">
                  <div className="w-2 h-2 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
                  <span className="text-gray-700">{tip}</span>
                </li>
              ))}
            </ul>
          </div>

          <div className="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <h5 className="font-semibold text-blue-900 mb-2">Pro Tip:</h5>
            <p className="text-blue-800 text-sm leading-relaxed">{data.example}</p>
          </div>

          <div className="mt-6 text-center">
            <button
              onClick={onClose}
              className="bg-blue-600 text-white px-6 py-2 rounded-lg font-medium hover:bg-blue-700 transition-colors"
            >
              Got it! Let's get started
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
