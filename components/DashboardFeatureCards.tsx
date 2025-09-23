"use client";

import { useState } from 'react';
import Card from '@/components/Card';
import { Zap, Target, TrendingUp, X, Info } from 'lucide-react';

type DashboardFeatureCardsProps = {
  tokenBalance: number;
  periodLabel: string;
  monthlyAllocation: number;
  planName: string;
  planKey: string;
};

const featureData = {
  'fast-generation': {
    title: 'Fast Generation',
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
  'seo-optimization': {
    title: 'SEO Optimization',
    icon: Target,
    tips: [
      'Include target keywords naturally in your content',
      'Use proper heading structure (H1, H2, H3)',
      'Write compelling meta descriptions under 160 characters',
      'Include internal and external links strategically',
      'Optimize for featured snippets with clear, concise answers'
    ],
    example: 'Structure your content with clear headings like "What is Email Marketing?" (H2), "Benefits of Email Marketing" (H2), "Best Practices" (H2), and include your target keyword naturally throughout.'
  },
  'professional-quality': {
    title: 'Professional Quality',
    icon: TrendingUp,
    tips: [
      'Review and edit AI-generated content for accuracy',
      'Add your unique voice and perspective',
      'Ensure proper grammar and spelling',
      'Include relevant examples and case studies',
      'Maintain consistent tone and style throughout'
    ],
    example: 'After generating content, take time to review it, add personal insights, include real examples from your experience, and ensure it matches your brand voice.'
  }
};

export default function DashboardFeatureCards({
  tokenBalance,
  periodLabel,
  monthlyAllocation,
  planName,
  planKey
}: DashboardFeatureCardsProps) {
  const [popoverState, setPopoverState] = useState<{
    isOpen: boolean;
    feature: 'fast-generation' | 'seo-optimization' | 'professional-quality';
  }>({
    isOpen: false,
    feature: 'fast-generation'
  });

  const handleFeatureCardClick = (feature: 'fast-generation' | 'seo-optimization' | 'professional-quality') => {
    setPopoverState({
      isOpen: true,
      feature
    });
  };

  const closePopover = () => {
    setPopoverState(prev => ({ ...prev, isOpen: false }));
  };

  const data = popoverState.isOpen ? featureData[popoverState.feature] : null;

  return (
    <>
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <Card 
          className="bg-gradient-to-br from-blue-50 to-blue-100 border-blue-200 cursor-pointer hover:shadow-lg transition-all duration-200 hover:scale-105"
          onClick={() => handleFeatureCardClick('fast-generation')}
        >
          <div className="text-center space-y-3">
            <div className="mx-auto w-12 h-12 bg-blue-600 rounded-full flex items-center justify-center">
              <Zap className="h-6 w-6 text-white" />
            </div>
            <div>
              <h3 className="font-semibold text-gray-900">Fast Generation</h3>
              <p className="text-sm text-gray-600">Create 1,000+ word articles in under 2 minutes</p>
            </div>
            <div className="text-xs text-blue-600 opacity-0 group-hover:opacity-100 transition-opacity">
              Click for tips →
            </div>
          </div>
        </Card>

        <Card 
          className="bg-gradient-to-br from-purple-50 to-purple-100 border-purple-200 cursor-pointer hover:shadow-lg transition-all duration-200 hover:scale-105"
          onClick={() => handleFeatureCardClick('seo-optimization')}
        >
          <div className="text-center space-y-3">
            <div className="mx-auto w-12 h-12 bg-purple-600 rounded-full flex items-center justify-center">
              <Target className="h-6 w-6 text-white" />
            </div>
            <div>
              <h3 className="font-semibold text-gray-900">SEO Optimized</h3>
              <p className="text-sm text-gray-600">Built-in SEO best practices for better rankings</p>
            </div>
            <div className="text-xs text-purple-600 opacity-0 group-hover:opacity-100 transition-opacity">
              Click for tips →
            </div>
          </div>
        </Card>

        <Card 
          className="bg-gradient-to-br from-green-50 to-green-100 border-green-200 cursor-pointer hover:shadow-lg transition-all duration-200 hover:scale-105"
          onClick={() => handleFeatureCardClick('professional-quality')}
        >
          <div className="text-center space-y-3">
            <div className="mx-auto w-12 h-12 bg-green-600 rounded-full flex items-center justify-center">
              <TrendingUp className="h-6 w-6 text-white" />
            </div>
            <div>
              <h3 className="font-semibold text-gray-900">Professional Quality</h3>
              <p className="text-sm text-gray-600">AI-powered content that engages your audience</p>
            </div>
            <div className="text-xs text-green-600 opacity-0 group-hover:opacity-100 transition-opacity">
              Click for tips →
            </div>
          </div>
        </Card>
      </div>

      {/* Dashboard Feature Popover */}
      {popoverState.isOpen && data && (
        <div className="fixed inset-0 z-50 flex items-center justify-center">
          {/* Backdrop */}
          <div 
            className="absolute inset-0 bg-black bg-opacity-50 backdrop-blur-sm"
            onClick={closePopover}
          />
          
          {/* Popover */}
          <div className="relative bg-white rounded-xl shadow-2xl w-full max-w-2xl mx-4 max-h-[90vh] overflow-y-auto">
            {/* Header */}
            <div className="flex items-center justify-between p-6 border-b border-gray-200">
              <div className="flex items-center space-x-3">
                <div className="w-10 h-10 bg-gradient-to-br from-blue-500 to-blue-600 rounded-lg flex items-center justify-center">
                  <data.icon className="w-5 h-5 text-white" />
                </div>
                <h3 className="text-xl font-semibold text-gray-900">{data.title}</h3>
              </div>
              <button
                onClick={closePopover}
                className="text-gray-400 hover:text-gray-600 transition-colors"
              >
                <X className="w-6 h-6" />
              </button>
            </div>

            {/* Content */}
            <div className="p-6">
              <div className="mb-6">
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
                  onClick={() => {
                    closePopover();
                    // Navigate to the write page
                    window.location.href = '/app/autowriter';
                  }}
                  className="bg-blue-600 text-white px-6 py-2 rounded-lg font-medium hover:bg-blue-700 transition-colors"
                >
                  Got it! Let's get started
                </button>
              </div>
            </div>
          </div>
        </div>
      )}
    </>
  );
}
