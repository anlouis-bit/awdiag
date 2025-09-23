export interface Avatar {
  id: string;
  name: string;
  url: string;
  category: 'people' | 'animals' | 'abstract' | 'tech' | 'creative';
  colors: string[];
}

export const AVATARS: Avatar[] = [
  // People & Characters
  {
    id: 'person-1',
    name: 'Professional',
    url: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#3b82f6', '#1d4ed8', '#1e40af']
  },
  {
    id: 'person-2',
    name: 'Creative',
    url: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#8b5cf6', '#7c3aed', '#6d28d9']
  },
  {
    id: 'person-3',
    name: 'Tech',
    url: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#10b981', '#059669', '#047857']
  },
  {
    id: 'person-4',
    name: 'Artist',
    url: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#f59e0b', '#d97706', '#b45309']
  },
  {
    id: 'person-5',
    name: 'Business',
    url: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#6366f1', '#4f46e5', '#3730a3']
  },
  {
    id: 'person-6',
    name: 'Innovator',
    url: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150&h=150&fit=crop&crop=face',
    category: 'people',
    colors: ['#06b6d4', '#0891b2', '#0e7490']
  },

  // Animals & Mascots
  {
    id: 'animal-1',
    name: 'Lion',
    url: 'https://images.unsplash.com/photo-1549366021-9f761d450615?w=150&h=150&fit=crop',
    category: 'animals',
    colors: ['#f59e0b', '#d97706', '#b45309']
  },
  {
    id: 'animal-2',
    name: 'Eagle',
    url: 'https://images.unsplash.com/photo-1552728089-57bdde30beb3?w=150&h=150&fit=crop',
    category: 'animals',
    colors: ['#8b5cf6', '#7c3aed', '#6d28d9']
  },
  {
    id: 'animal-3',
    name: 'Wolf',
    url: 'https://images.unsplash.com/photo-1547407139-3c921a71905c?w=150&h=150&fit=crop',
    category: 'animals',
    colors: ['#6b7280', '#4b5563', '#374151']
  },
  {
    id: 'animal-4',
    name: 'Dolphin',
    url: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=150&h=150&fit=crop',
    category: 'animals',
    colors: ['#0ea5e9', '#0284c7', '#0369a1']
  },

  // Abstract & Creative
  {
    id: 'abstract-1',
    name: 'Cosmic Wave',
    url: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=150&h=150&fit=crop',
    category: 'abstract',
    colors: ['#6366f1', '#8b5cf6', '#ec4899']
  },
  {
    id: 'abstract-2',
    name: 'Neon Pulse',
    url: 'https://images.unsplash.com/photo-1557683316-973673baf926?w=150&h=150&fit=crop',
    category: 'abstract',
    colors: ['#10b981', '#06b6d4', '#3b82f6']
  },
  {
    id: 'abstract-3',
    name: 'Sunset',
    url: 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=150&h=150&fit=crop',
    category: 'abstract',
    colors: ['#f59e0b', '#ef4444', '#ec4899']
  },
  {
    id: 'abstract-4',
    name: 'Ocean',
    url: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=150&h=150&fit=crop',
    category: 'abstract',
    colors: ['#0ea5e9', '#1e40af', '#1e3a8a']
  },

  // Tech & Digital
  {
    id: 'tech-1',
    name: 'Digital',
    url: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=150&h=150&fit=crop',
    category: 'tech',
    colors: ['#06b6d4', '#0891b2', '#0e7490']
  },
  {
    id: 'tech-2',
    name: 'Circuit',
    url: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=150&h=150&fit=crop',
    category: 'tech',
    colors: ['#8b5cf6', '#7c3aed', '#6d28d9']
  },
  {
    id: 'tech-3',
    name: 'Matrix',
    url: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=150&h=150&fit=crop',
    category: 'tech',
    colors: ['#10b981', '#059669', '#047857']
  },
  {
    id: 'tech-4',
    name: 'Hologram',
    url: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=150&h=150&fit=crop',
    category: 'tech',
    colors: ['#f59e0b', '#d97706', '#b45309']
  },

  // Creative & Artistic
  {
    id: 'creative-1',
    name: 'Paint',
    url: 'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=150&h=150&fit=crop',
    category: 'creative',
    colors: ['#ec4899', '#db2777', '#be185d']
  },
  {
    id: 'creative-2',
    name: 'Canvas',
    url: 'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=150&h=150&fit=crop',
    category: 'creative',
    colors: ['#8b5cf6', '#7c3aed', '#6d28d9']
  },
  {
    id: 'creative-3',
    name: 'Sculpture',
    url: 'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=150&h=150&fit=crop',
    category: 'creative',
    colors: ['#10b981', '#059669', '#047857']
  },
  {
    id: 'creative-4',
    name: 'Design',
    url: 'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=150&h=150&fit=crop',
    category: 'creative',
    colors: ['#f59e0b', '#d97706', '#b45309']
  }
];

// Helper functions
export const getAvatarById = (id: string): Avatar | undefined => {
  return AVATARS.find(avatar => avatar.id === id);
};

export const getAvatarsByCategory = (category: Avatar['category']): Avatar[] => {
  return AVATARS.filter(avatar => avatar.category === category);
};

export const getRandomAvatar = (): Avatar => {
  const randomIndex = Math.floor(Math.random() * AVATARS.length);
  return AVATARS[randomIndex];
};
