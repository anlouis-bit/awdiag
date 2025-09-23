'use client';

import React, { useState, useEffect } from 'react';
import { Search, Filter, Star, Clock, Users, FileText, Zap, TrendingUp, Mail, Globe, BookOpen, Briefcase, Heart, Award, ChevronRight, Eye, Copy, Download, Crown, Sparkles, Lock, ArrowRight } from 'lucide-react';

// Safe fallback data to prevent crashes
const SAFE_TEMPLATE_TIERS = {
  'Launch': {
    name: 'Launch Tier',
    description: 'Essential templates for getting started',
    templateCount: 15
  },
  'Grow': {
    name: 'Grow Tier', 
    description: 'Advanced templates for scaling content',
    templateCount: 35
  },
  'Dominate': {
    name: 'Dominate Tier',
    description: 'Premium templates for content domination',
    templateCount: 50
  }
};

const SAFE_TEMPLATES = [
  {
    id: 'blog-post-1',
    title: 'Blog Post Template',
    description: 'Create engaging blog posts that drive traffic and conversions',
    category: 'Blog',
    difficulty: 'Beginner',
    timeToComplete: '15 min',
    rating: 4.8,
    uses: 12500,
    tags: ['blog', 'content', 'seo'],
    premium: false
  },
  {
    id: 'newsletter-1', 
    title: 'Newsletter Template',
    description: 'Craft compelling newsletters that engage your audience',
    category: 'Email',
    difficulty: 'Intermediate',
    timeToComplete: '20 min',
    rating: 4.9,
    uses: 8900,
    tags: ['newsletter', 'email', 'marketing'],
    premium: false
  },
  {
    id: 'social-media-1',
    title: 'Social Media Post',
    description: 'Create viral social media content across all platforms',
    category: 'Social Media',
    difficulty: 'Beginner',
    timeToComplete: '10 min',
    rating: 4.7,
    uses: 15600,
    tags: ['social', 'viral', 'engagement'],
    premium: false
  },
  {
    id: 'email-marketing-1',
    title: 'Email Marketing Campaign',
    description: 'Design high-converting email marketing campaigns',
    category: 'Email',
    difficulty: 'Intermediate',
    timeToComplete: '25 min',
    rating: 4.6,
    uses: 7800,
    tags: ['email', 'marketing', 'conversion'],
    premium: true
  },
  {
    id: 'product-description-1',
    title: 'Product Description',
    description: 'Write compelling product descriptions that sell',
    category: 'E-commerce',
    difficulty: 'Beginner',
    timeToComplete: '12 min',
    rating: 4.5,
    uses: 9200,
    tags: ['product', 'ecommerce', 'sales'],
    premium: false
  },
  {
    id: 'press-release-1',
    title: 'Press Release',
    description: 'Create professional press releases for media coverage',
    category: 'PR',
    difficulty: 'Advanced',
    timeToComplete: '30 min',
    rating: 4.7,
    uses: 3400,
    tags: ['press', 'media', 'pr'],
    premium: true
  }
];

const difficultyColors = {
  'Beginner': 'bg-green-100 text-green-800',
  'Intermediate': 'bg-yellow-100 text-yellow-800',
  'Advanced': 'bg-red-100 text-red-800'
};

export default function TemplatesPageContent() {
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [sortBy, setSortBy] = useState('popular');
  const [showFilters, setShowFilters] = useState(false);
  const [userPlan, setUserPlan] = useState('Launch');
  const [mounted, setMounted] = useState(false);

  // HYDRATION FIX: Set mounted after component mounts
  useEffect(() => {
    setMounted(true);
  }, []);

  // HYDRATION FIX: Show static loading until mounted
  if (!mounted) {
    return (
      <div className="bg-gray-50 p-6">
        <div className="max-w-6xl mx-auto">
          <div className="flex items-center justify-center min-h-[400px]">
            <div className="text-center">
              <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto mb-4"></div>
              <p className="text-gray-600">Loading templates...</p>
            </div>
          </div>
        </div>
      </div>
    );
  }

  // SAFE DATA ACCESS: Use fallbacks for all template data
  const userTier = SAFE_TEMPLATE_TIERS[userPlan] || SAFE_TEMPLATE_TIERS['Launch'];
  const availableTemplates = SAFE_TEMPLATES;
  const featuredTemplates = SAFE_TEMPLATES.slice(0, 3);
  const templateCount = userTier.templateCount;

  // Filter templates safely
  const filteredTemplates = availableTemplates.filter(template => {
    try {
      const matchesSearch = template.title?.toLowerCase().includes(searchQuery.toLowerCase()) ||
                           template.description?.toLowerCase().includes(searchQuery.toLowerCase()) ||
                           template.tags?.some(tag => tag?.toLowerCase().includes(searchQuery.toLowerCase()));
      const matchesCategory = selectedCategory === 'All' || template.category === selectedCategory;
      return matchesSearch && matchesCategory;
    } catch (error) {
      console.error('Filter error:', error);
      return true; // Include template if filtering fails
    }
  });

  // Sort templates safely
  const sortedTemplates = filteredTemplates.sort((a, b) => {
    try {
      switch (sortBy) {
        case 'popular':
          return (b.uses || 0) - (a.uses || 0);
        case 'rating':
          return (b.rating || 0) - (a.rating || 0);
        case 'newest':
          return (b.id || '').localeCompare(a.id || '');
        default:
          return 0;
      }
    } catch (error) {
      console.error('Sort error:', error);
      return 0;
    }
  });

  // Get unique categories safely
  const categories = ['All', ...Array.from(new Set(availableTemplates.map(t => t.category || 'Other').filter(Boolean)))];

  return (
    <div className="bg-gray-50 p-6">
      <div className="max-w-6xl mx-auto">
        {/* Header */}
        <div className="mb-8">
          <h1 className="text-3xl font-bold text-gray-900 mb-2">Content Templates</h1>
          <p className="text-gray-600 text-lg">
            Professional templates to accelerate your content creation process
          </p>
        </div>

        {/* Plan Tier Banner */}
        <div className="bg-gradient-to-r from-blue-600 to-purple-600 rounded-xl p-6 mb-8 text-white">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-4">
              <div className="p-3 bg-white/20 rounded-full">
                <Crown className="h-8 w-8" />
              </div>
              <div>
                <h2 className="text-2xl font-bold mb-1">{userTier.name}</h2>
                <p className="text-blue-100">{userTier.description}</p>
                <div className="flex items-center gap-4 mt-2 text-sm">
                  <span className="flex items-center gap-1">
                    <FileText className="h-4 w-4" />
                    {templateCount} templates available
                  </span>
                  <span className="flex items-center gap-1">
                    <Sparkles className="h-4 w-4" />
                    {userPlan} Plan
                  </span>
                </div>
              </div>
            </div>
            <div className="text-right">
              <div className="text-sm text-blue-100 mb-1">Want more templates?</div>
              <button className="bg-white text-blue-600 px-4 py-2 rounded-lg font-medium hover:bg-blue-50 transition-colors">
                Upgrade Plan
              </button>
            </div>
          </div>
        </div>

        {/* Stats Bar */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="flex items-center">
              <FileText className="h-8 w-8 text-blue-600 mr-3" />
              <div>
                <p className="text-2xl font-bold text-gray-900">{templateCount}</p>
                <p className="text-sm text-gray-600">Available Templates</p>
              </div>
            </div>
          </div>
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="flex items-center">
              <Users className="h-8 w-8 text-green-600 mr-3" />
              <div>
                <p className="text-2xl font-bold text-gray-900">
                  {availableTemplates.reduce((sum, t) => sum + (t.uses || 0), 0).toLocaleString()}
                </p>
                <p className="text-sm text-gray-600">Total Uses</p>
              </div>
            </div>
          </div>
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="flex items-center">
              <Star className="h-8 w-8 text-yellow-600 mr-3" />
              <div>
                <p className="text-2xl font-bold text-gray-900">
                  {templateCount > 0 ? (availableTemplates.reduce((sum, t) => sum + (t.rating || 0), 0) / availableTemplates.length).toFixed(1) : '0.0'}
                </p>
                <p className="text-sm text-gray-600">Avg Rating</p>
              </div>
            </div>
          </div>
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="flex items-center">
              <TrendingUp className="h-8 w-8 text-purple-600 mr-3" />
              <div>
                <p className="text-2xl font-bold text-gray-900">{categories.length - 1}</p>
                <p className="text-sm text-gray-600">Categories</p>
              </div>
            </div>
          </div>
        </div>

        {/* Featured Templates */}
        {featuredTemplates.length > 0 && (
          <div className="mb-8">
            <div className="flex items-center mb-4">
              <Star className="h-5 w-5 text-yellow-500 mr-2" />
              <h2 className="text-xl font-semibold text-gray-900">Featured Templates</h2>
            </div>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              {featuredTemplates.map((template) => (
                <div key={template.id} className="bg-white rounded-lg shadow-sm border hover:shadow-md transition-shadow duration-200">
                  <div className="p-6">
                    <div className="flex items-start justify-between mb-3">
                      <div className="flex items-center">
                        <span className={`px-2 py-1 rounded-full text-xs font-medium ${difficultyColors[template.difficulty] || 'bg-gray-100 text-gray-800'}`}>
                          {template.difficulty || 'Beginner'}
                        </span>
                        {template.premium && (
                          <Crown className="h-4 w-4 text-yellow-500 ml-2" />
                        )}
                      </div>
                      <div className="text-sm text-gray-500">{template.timeToComplete || '15 min'}</div>
                    </div>
                    <h3 className="text-lg font-semibold text-gray-900 mb-2">{template.title || 'Template'}</h3>
                    <p className="text-gray-600 text-sm mb-4 line-clamp-2">{template.description || 'Professional template for content creation'}</p>
                    <div className="flex items-center justify-between text-sm text-gray-500 mb-4">
                      <div className="flex items-center">
                        <Star className="h-4 w-4 text-yellow-500 mr-1" />
                        <span>{template.rating || 4.5}</span>
                      </div>
                      <div className="flex items-center">
                        <Users className="h-4 w-4 mr-1" />
                        <span>{(template.uses || 0).toLocaleString()} uses</span>
                      </div>
                    </div>
                    <div className="flex gap-2">
                      <button className="flex-1 bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors duration-200 flex items-center justify-center">
                        <Zap className="h-4 w-4 mr-2" />
                        {template.premium ? 'Upgrade to Use' : 'Use Template'}
                      </button>
                      <button className="px-3 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors duration-200">
                        <Eye className="h-4 w-4" />
                      </button>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        )}

        {/* Search and Filters */}
        <div className="bg-white rounded-lg shadow-sm border p-6 mb-6">
          <div className="flex flex-col lg:flex-row gap-4">
            {/* Search */}
            <div className="flex-1 relative">
              <Search className="h-5 w-5 text-gray-400 absolute left-3 top-1/2 transform -translate-y-1/2" />
              <input
                type="text"
                placeholder="Search templates..."
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                className="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>

            {/* Category Filter */}
            <div className="lg:w-64">
              <select
                value={selectedCategory}
                onChange={(e) => setSelectedCategory(e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                {categories.map((category) => (
                  <option key={category} value={category}>
                    {category}
                  </option>
                ))}
              </select>
            </div>

            {/* Sort */}
            <div className="lg:w-48">
              <select
                value={sortBy}
                onChange={(e) => setSortBy(e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option value="popular">Most Popular</option>
                <option value="rating">Highest Rated</option>
                <option value="newest">Newest</option>
              </select>
            </div>

            {/* Filter Toggle */}
            <button
              onClick={() => setShowFilters(!showFilters)}
              className="lg:w-auto px-4 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors duration-200 flex items-center gap-2"
            >
              <Filter className="h-4 w-4" />
              Filters
            </button>
          </div>

          {/* Advanced Filters */}
          {showFilters && (
            <div className="mt-4 pt-4 border-t border-gray-200">
              <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-2">Difficulty</label>
                  <div className="space-y-2">
                    {['Beginner', 'Intermediate', 'Advanced'].map((difficulty) => (
                      <label key={difficulty} className="flex items-center">
                        <input type="checkbox" className="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
                        <span className="ml-2 text-sm text-gray-700">{difficulty}</span>
                      </label>
                    ))}
                  </div>
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-2">Word Count</label>
                  <div className="space-y-2">
                    {['0-500', '500-1000', '1000+'].map((range) => (
                      <label key={range} className="flex items-center">
                        <input type="checkbox" className="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
                        <span className="ml-2 text-sm text-gray-700">{range}</span>
                      </label>
                    ))}
                  </div>
                </div>
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-2">Premium</label>
                  <div className="space-y-2">
                    <label className="flex items-center">
                      <input type="checkbox" className="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
                      <span className="ml-2 text-sm text-gray-700">Free Templates</span>
                    </label>
                    <label className="flex items-center">
                      <input type="checkbox" className="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
                      <span className="ml-2 text-sm text-gray-700">Premium Templates</span>
                    </label>
                  </div>
                </div>
              </div>
            </div>
          )}
        </div>

        {/* Templates Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {sortedTemplates.map((template) => (
            <div key={template.id} className="bg-white rounded-lg shadow-sm border hover:shadow-md transition-shadow duration-200">
              <div className="p-6">
                <div className="flex items-start justify-between mb-3">
                  <div className="flex items-center gap-2">
                    <span className={`px-2 py-1 rounded-full text-xs font-medium ${difficultyColors[template.difficulty] || 'bg-gray-100 text-gray-800'}`}>
                      {template.difficulty || 'Beginner'}
                    </span>
                    {template.premium && (
                      <Crown className="h-4 w-4 text-yellow-500" />
                    )}
                  </div>
                  <div className="text-sm text-gray-500">{template.timeToComplete || '15 min'}</div>
                </div>
                
                <h3 className="text-lg font-semibold text-gray-900 mb-2">{template.title || 'Template'}</h3>
                <p className="text-gray-600 text-sm mb-4 line-clamp-2">{template.description || 'Professional template for content creation'}</p>
                
                <div className="flex items-center justify-between text-sm text-gray-500 mb-4">
                  <div className="flex items-center">
                    <Star className="h-4 w-4 text-yellow-500 mr-1" />
                    <span>{template.rating || 4.5}</span>
                  </div>
                  <div className="flex items-center">
                    <Users className="h-4 w-4 mr-1" />
                    <span>{(template.uses || 0).toLocaleString()} uses</span>
                  </div>
                </div>
                
                <div className="flex gap-2">
                  <button className="flex-1 bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors duration-200 flex items-center justify-center">
                    {template.premium ? (
                      <>
                        <Lock className="h-4 w-4 mr-2" />
                        Upgrade to Use
                      </>
                    ) : (
                      <>
                        <Zap className="h-4 w-4 mr-2" />
                        Use Template
                      </>
                    )}
                  </button>
                  <button className="px-3 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors duration-200">
                    <Eye className="h-4 w-4" />
                  </button>
                </div>
              </div>
            </div>
          ))}
        </div>

        {/* Empty State */}
        {sortedTemplates.length === 0 && (
          <div className="text-center py-12">
            <FileText className="h-12 w-12 text-gray-400 mx-auto mb-4" />
            <h3 className="text-lg font-medium text-gray-900 mb-2">No templates found</h3>
            <p className="text-gray-600">Try adjusting your search or filter criteria.</p>
          </div>
        )}
      </div>
    </div>
  );
}

