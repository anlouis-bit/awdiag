export type PlanKey = "Launch" | "Grow" | "Dominate";
export type TemplateDifficulty = "Beginner" | "Intermediate" | "Advanced";
export type TemplateCategory = 
  | "Blog Content" 
  | "Email Marketing" 
  | "Social Media" 
  | "Business" 
  | "Marketing" 
  | "PR & Communications"
  | "E-commerce"
  | "Professional Services"
  | "Creative Writing"
  | "Technical Content"
  | "Agency Templates"
  | "Premium Content";

export interface Template {
  id: string;
  title: string;
  description: string;
  category: TemplateCategory;
  tags: string[];
  rating: number;
  uses: number;
  timeToComplete: string;
  difficulty: TemplateDifficulty;
  preview: string;
  wordCount: string;
  featured: boolean;
  planAccess: PlanKey[]; // Which plans can access this template
  premium?: boolean; // For exclusive templates
}

// Template organization by package tiers
export const TEMPLATE_TIERS = {
  Launch: {
    name: "Smart Template Library",
    description: "Essential templates for getting started with content creation",
    count: 25,
    features: [
      "Core content templates",
      "Basic email and social media",
      "Blog post structures",
      "Simple marketing copy"
    ]
  },
  Grow: {
    name: "Expanded Template Vault", 
    description: "Advanced templates for scaling your content strategy",
    count: 75,
    features: [
      "Everything from Launch",
      "Advanced marketing templates",
      "Business and professional content",
      "E-commerce and sales copy",
      "Detailed case studies and reports"
    ]
  },
  Dominate: {
    name: "Exclusive Template Vault",
    description: "Premium templates for industry leaders and agencies",
    count: 150,
    features: [
      "Everything from Launch & Grow",
      "Exclusive agency templates",
      "Premium creative content",
      "Advanced technical documentation",
      "Custom industry-specific templates",
      "Priority template updates"
    ]
  }
};

// Template data organized by access level
export const TEMPLATES: Template[] = [
  // LAUNCH TIER TEMPLATES (25 templates)
  {
    id: 'launch-1',
    title: 'Blog Post Outline',
    description: 'Create engaging blog posts with this proven structure that drives traffic and engagement.',
    category: 'Blog Content',
    tags: ['SEO', 'Content Marketing', 'Blogging'],
    rating: 4.8,
    uses: 12543,
    timeToComplete: '5-10 min',
    difficulty: 'Beginner',
    preview: 'Hook your readers with a compelling introduction, develop your main points with supporting evidence...',
    wordCount: '800-1200',
    featured: true,
    planAccess: ['Launch', 'Grow', 'Dominate']
  },
  {
    id: 'launch-2',
    title: 'Email Newsletter',
    description: 'Weekly newsletter template that keeps subscribers engaged and drives conversions.',
    category: 'Email Marketing',
    tags: ['Email', 'Newsletter', 'Marketing'],
    rating: 4.9,
    uses: 8932,
    timeToComplete: '10-15 min',
    difficulty: 'Beginner',
    preview: 'Subject: [Compelling subject line] Hi [Name], This week we\'re diving into...',
    wordCount: '400-600',
    featured: true,
    planAccess: ['Launch', 'Grow', 'Dominate']
  },
  {
    id: 'launch-3',
    title: 'Social Media Caption',
    description: 'Craft engaging social media posts that boost engagement and grow your following.',
    category: 'Social Media',
    tags: ['Social Media', 'Engagement', 'Content'],
    rating: 4.6,
    uses: 15234,
    timeToComplete: '2-5 min',
    difficulty: 'Beginner',
    preview: '[Hook] Did you know that [interesting fact]? Here\'s why this matters to you...',
    wordCount: '50-150',
    featured: false,
    planAccess: ['Launch', 'Grow', 'Dominate']
  },
  {
    id: 'launch-4',
    title: 'Product Description',
    description: 'Compelling product descriptions that convert browsers into buyers.',
    category: 'E-commerce',
    tags: ['E-commerce', 'Sales', 'Product'],
    rating: 4.5,
    uses: 8765,
    timeToComplete: '8-12 min',
    difficulty: 'Beginner',
    preview: 'Transform your [product category] experience with [Product Name]. Designed for...',
    wordCount: '150-300',
    featured: false,
    planAccess: ['Launch', 'Grow', 'Dominate']
  },
  {
    id: 'launch-5',
    title: 'About Us Page',
    description: 'Professional about us page that builds trust and tells your story.',
    category: 'Business',
    tags: ['Business', 'About', 'Company'],
    rating: 4.7,
    uses: 5432,
    timeToComplete: '15-20 min',
    difficulty: 'Beginner',
    preview: 'Founded in [Year], [Company Name] has been at the forefront of [industry]...',
    wordCount: '300-500',
    featured: false,
    planAccess: ['Launch', 'Grow', 'Dominate']
  },

  // GROW TIER TEMPLATES (Additional 50 templates)
  {
    id: 'grow-1',
    title: 'Case Study',
    description: 'Showcase your success stories with this detailed case study template.',
    category: 'Business',
    tags: ['Case Study', 'Business', 'Results'],
    rating: 4.8,
    uses: 3456,
    timeToComplete: '20-30 min',
    difficulty: 'Intermediate',
    preview: 'Challenge: [Client] was facing [specific problem] that was impacting their [business area]...',
    wordCount: '1000-1500',
    featured: true,
    planAccess: ['Grow', 'Dominate']
  },
  {
    id: 'grow-2',
    title: 'Press Release',
    description: 'Professional press release template to get media attention for your announcements.',
    category: 'PR & Communications',
    tags: ['Press Release', 'PR', 'Media'],
    rating: 4.5,
    uses: 2345,
    timeToComplete: '25-35 min',
    difficulty: 'Intermediate',
    preview: 'FOR IMMEDIATE RELEASE [Date] [Company Name] Announces [Major News]...',
    wordCount: '400-600',
    featured: false,
    planAccess: ['Grow', 'Dominate']
  },
  {
    id: 'grow-3',
    title: 'Landing Page Copy',
    description: 'High-converting landing page copy that drives leads and sales.',
    category: 'Marketing',
    tags: ['Landing Page', 'Conversion', 'Sales'],
    rating: 4.7,
    uses: 5678,
    timeToComplete: '20-25 min',
    difficulty: 'Intermediate',
    preview: 'Stop [pain point] and start [benefit] with [solution]. In just [timeframe]...',
    wordCount: '500-800',
    featured: true,
    planAccess: ['Grow', 'Dominate']
  },
  {
    id: 'grow-4',
    title: 'White Paper',
    description: 'Comprehensive white paper template for thought leadership and lead generation.',
    category: 'Business',
    tags: ['White Paper', 'Thought Leadership', 'B2B'],
    rating: 4.6,
    uses: 1234,
    timeToComplete: '45-60 min',
    difficulty: 'Advanced',
    preview: 'Executive Summary: [Industry] is undergoing a fundamental transformation...',
    wordCount: '2000-3000',
    featured: false,
    planAccess: ['Grow', 'Dominate']
  },
  {
    id: 'grow-5',
    title: 'Email Sequence',
    description: 'Multi-email sequence template for nurturing leads and driving conversions.',
    category: 'Email Marketing',
    tags: ['Email Sequence', 'Lead Nurturing', 'Automation'],
    rating: 4.8,
    uses: 3456,
    timeToComplete: '30-40 min',
    difficulty: 'Intermediate',
    preview: 'Email 1: Welcome and Value Proposition Email 2: Problem Identification...',
    wordCount: '800-1200',
    featured: true,
    planAccess: ['Grow', 'Dominate']
  },

  // DOMINATE TIER TEMPLATES (Additional 75 templates)
  {
    id: 'dominate-1',
    title: 'Agency Client Proposal',
    description: 'Professional agency proposal template that wins high-value clients.',
    category: 'Agency Templates',
    tags: ['Agency', 'Proposal', 'Client'],
    rating: 4.9,
    uses: 567,
    timeToComplete: '60-90 min',
    difficulty: 'Advanced',
    preview: 'Executive Summary: [Client Company] seeks to [objective] to achieve [business goal]...',
    wordCount: '1500-2500',
    featured: true,
    planAccess: ['Dominate'],
    premium: true
  },
  {
    id: 'dominate-2',
    title: 'Industry Report',
    description: 'Comprehensive industry analysis report for thought leadership and authority building.',
    category: 'Premium Content',
    tags: ['Industry Report', 'Research', 'Authority'],
    rating: 4.9,
    uses: 234,
    timeToComplete: '90-120 min',
    difficulty: 'Advanced',
    preview: 'Market Overview: The [industry] sector is experiencing unprecedented growth...',
    wordCount: '3000-5000',
    featured: true,
    planAccess: ['Dominate'],
    premium: true
  },
  {
    id: 'dominate-3',
    title: 'Technical Documentation',
    description: 'Professional technical documentation template for software and products.',
    category: 'Technical Content',
    tags: ['Technical', 'Documentation', 'Software'],
    rating: 4.7,
    uses: 123,
    timeToComplete: '45-60 min',
    difficulty: 'Advanced',
    preview: 'Overview: [Product Name] is a [type of solution] designed to [primary function]...',
    wordCount: '1000-2000',
    featured: false,
    planAccess: ['Dominate'],
    premium: true
  },
  {
    id: 'dominate-4',
    title: 'Creative Brand Story',
    description: 'Compelling brand narrative template for emotional connection and brand building.',
    category: 'Creative Writing',
    tags: ['Brand Story', 'Creative', 'Emotional'],
    rating: 4.8,
    uses: 345,
    timeToComplete: '40-50 min',
    difficulty: 'Advanced',
    preview: 'Chapter 1: The Beginning Every great brand has a story. Ours begins with...',
    wordCount: '1200-1800',
    featured: true,
    planAccess: ['Dominate'],
    premium: true
  },
  {
    id: 'dominate-5',
    title: 'Executive Summary',
    description: 'High-level executive summary template for board presentations and investor meetings.',
    category: 'Business',
    tags: ['Executive', 'Summary', 'Board'],
    rating: 4.9,
    uses: 178,
    timeToComplete: '30-40 min',
    difficulty: 'Advanced',
    preview: 'Key Highlights: [Company] achieved [major milestone] in Q[quarter]...',
    wordCount: '500-800',
    featured: true,
    planAccess: ['Dominate'],
    premium: true
  }
];

// Helper functions
export function getTemplatesByPlan(plan: PlanKey): Template[] {
  return TEMPLATES.filter(template => template.planAccess.includes(plan));
}

export function getTemplatesByCategory(category: TemplateCategory, plan: PlanKey): Template[] {
  return TEMPLATES.filter(template => 
    template.category === category && template.planAccess.includes(plan)
  );
}

export function getFeaturedTemplates(plan: PlanKey): Template[] {
  return TEMPLATES.filter(template => 
    template.featured && template.planAccess.includes(plan)
  );
}

export function getTemplateCountByPlan(plan: PlanKey): number {
  return TEMPLATES.filter(template => template.planAccess.includes(plan)).length;
}

export function getPremiumTemplates(plan: PlanKey): Template[] {
  return TEMPLATES.filter(template => 
    template.premium && template.planAccess.includes(plan)
  );
}
