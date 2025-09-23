'use client';

import React, { useState, useEffect } from 'react';
import { X, Save, Camera, Check, Plus, Edit, Trash2, Shield } from 'lucide-react';
import { AVATARS, getAvatarById, type Avatar } from '@/lib/avatars';

interface ProfileEditModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSave: (profileData: ProfileData) => Promise<void>;
  currentProfile: ProfileData;
  isAdmin?: boolean;
}

export interface ProfileData {
  name: string;
  username: string;
  email: string;
  avatarId: string;
  bio?: string;
  company?: string;
  website?: string;
  location?: string;
}

const ProfileEditModal: React.FC<ProfileEditModalProps> = ({
  isOpen,
  onClose,
  onSave,
  currentProfile,
  isAdmin = false
}) => {
  const [profileData, setProfileData] = useState<ProfileData>(currentProfile);
  const [selectedAvatar, setSelectedAvatar] = useState<string>(currentProfile.avatarId);
  const [isSaving, setIsSaving] = useState(false);
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [showAdminPanel, setShowAdminPanel] = useState(false);
  const [newAvatar, setNewAvatar] = useState({
    name: '',
    url: '',
    category: 'people' as Avatar['category']
  });

  useEffect(() => {
    if (isOpen) {
      setProfileData(currentProfile);
      setSelectedAvatar(currentProfile.avatarId);
      setErrors({});
    }
  }, [isOpen, currentProfile]);

  const handleInputChange = (field: keyof ProfileData, value: string) => {
    setProfileData(prev => ({ ...prev, [field]: value }));
    // Clear error when user starts typing
    if (errors[field]) {
      setErrors(prev => ({ ...prev, [field]: '' }));
    }
  };

  const validateForm = (): boolean => {
    const newErrors: Record<string, string> = {};

    if (!profileData.name.trim()) {
      newErrors.name = 'Name is required';
    }

    if (!profileData.username.trim()) {
      newErrors.username = 'Username is required';
    } else if (profileData.username.length < 3) {
      newErrors.username = 'Username must be at least 3 characters';
    } else if (!/^[a-zA-Z0-9_-]+$/.test(profileData.username)) {
      newErrors.username = 'Username can only contain letters, numbers, underscores, and hyphens';
    }

    if (!profileData.email.trim()) {
      newErrors.email = 'Email is required';
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(profileData.email)) {
      newErrors.email = 'Please enter a valid email address';
    }

    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleSave = async () => {
    if (!validateForm()) return;

    setIsSaving(true);
    try {
      await onSave({ ...profileData, avatarId: selectedAvatar });
      onClose();
    } catch (error) {
      console.error('Error saving profile:', error);
      setErrors({ general: 'Failed to save profile. Please try again.' });
    } finally {
      setIsSaving(false);
    }
  };

  const handleAddAvatar = () => {
    if (!newAvatar.name || !newAvatar.url) return;
    
    // In a real app, you'd save this to the database
    console.log('Adding new avatar:', newAvatar);
    alert('Avatar management feature coming soon! This would save to the database.');
    
    // Reset form
    setNewAvatar({ name: '', url: '', category: 'people' });
  };

  if (!isOpen) return null;

  const currentAvatar = getAvatarById(selectedAvatar);

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-xl max-w-4xl w-full max-h-[90vh] overflow-y-auto">
        {/* Header */}
        <div className="flex items-center justify-between p-6 border-b border-gray-200">
          <h2 className="text-xl font-semibold text-gray-900">Edit Profile</h2>
          <div className="flex items-center gap-2">
            {isAdmin && (
              <button
                onClick={() => setShowAdminPanel(!showAdminPanel)}
                className="flex items-center gap-2 px-3 py-2 text-sm bg-purple-100 text-purple-700 rounded-lg hover:bg-purple-200 transition-colors"
              >
                <Shield className="w-4 h-4" />
                {showAdminPanel ? 'Hide Admin' : 'Admin Panel'}
              </button>
            )}
            <button
              onClick={onClose}
              className="p-2 text-gray-400 hover:text-gray-600 transition-colors"
            >
              <X className="w-5 h-5" />
            </button>
          </div>
        </div>

        {/* Admin Avatar Management Panel */}
        {isAdmin && showAdminPanel && (
          <div className="p-6 border-b border-gray-200 bg-purple-50">
            <h3 className="text-lg font-semibold text-purple-900 mb-4">Admin Avatar Management</h3>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div>
                <label className="block text-sm font-medium text-purple-700 mb-2">Avatar Name</label>
                <input
                  type="text"
                  value={newAvatar.name}
                  onChange={(e) => setNewAvatar(prev => ({ ...prev, name: e.target.value }))}
                  className="w-full px-3 py-2 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                  placeholder="Enter avatar name"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-purple-700 mb-2">Image URL</label>
                <input
                  type="url"
                  value={newAvatar.url}
                  onChange={(e) => setNewAvatar(prev => ({ ...prev, url: e.target.value }))}
                  className="w-full px-3 py-2 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                  placeholder="https://example.com/image.jpg"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-purple-700 mb-2">Category</label>
                <select
                  value={newAvatar.category}
                  onChange={(e) => setNewAvatar(prev => ({ ...prev, category: e.target.value as Avatar['category'] }))}
                  className="w-full px-3 py-2 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                >
                  <option value="people">People</option>
                  <option value="animals">Animals</option>
                  <option value="abstract">Abstract</option>
                  <option value="tech">Tech</option>
                  <option value="creative">Creative</option>
                </select>
              </div>
            </div>
            <button
              onClick={handleAddAvatar}
              className="mt-4 px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center gap-2"
            >
              <Plus className="w-4 h-4" />
              Add Avatar
            </button>
          </div>
        )}

        <div className="p-6 space-y-6">
          {/* Avatar Selection */}
          <div>
            <h3 className="text-lg font-medium text-gray-900 mb-4">Profile Picture</h3>
            
            {/* Current Avatar Display */}
            <div className="flex items-center gap-4 mb-4">
              <div className="relative">
                <div className="w-16 h-16 rounded-full overflow-hidden border-2 border-gray-200">
                  {currentAvatar ? (
                    <img
                      src={currentAvatar.url}
                      alt={currentAvatar.name}
                      className="w-full h-full object-cover"
                      onError={(e) => {
                        const target = e.target as HTMLImageElement;
                        target.style.background = `linear-gradient(135deg, ${currentAvatar.colors[0]}, ${currentAvatar.colors[1]}, ${currentAvatar.colors[2]})`;
                        target.style.display = 'none';
                      }}
                    />
                  ) : (
                    <div className="w-full h-full bg-gradient-to-br from-gray-400 to-gray-600 flex items-center justify-center text-white font-semibold text-lg">
                      {profileData.name.charAt(0).toUpperCase()}
                    </div>
                  )}
                </div>
                <div className="absolute -bottom-1 -right-1 w-5 h-5 bg-green-500 rounded-full flex items-center justify-center">
                  <Check className="w-3 h-3 text-white" />
                </div>
              </div>
              <div>
                <p className="font-medium text-gray-900">{currentAvatar?.name || 'Default'}</p>
                <p className="text-sm text-gray-600">
                  {currentAvatar?.category || 'Initials'} • {currentAvatar?.colors.length || 3} colors
                </p>
              </div>
            </div>

            {/* Avatar Grid */}
            <div className="grid grid-cols-6 gap-3 max-h-64 overflow-y-auto p-2 border border-gray-200 rounded-lg">
              {/* Upload Custom Avatar */}
              <label className="relative p-2 rounded-lg border-2 border-dashed border-gray-300 hover:border-blue-400 hover:bg-blue-50 transition-colors cursor-pointer group">
                <input
                  type="file"
                  accept="image/*"
                  className="hidden"
                  onChange={(e) => {
                    const file = e.target.files?.[0];
                    if (file) {
                      const reader = new FileReader();
                      reader.onload = (event) => {
                        const imageUrl = event.target?.result as string;
                        // Create a custom avatar object
                        const customAvatar = {
                          id: 'custom-upload',
                          name: 'Custom',
                          url: imageUrl,
                          category: 'custom' as any,
                          colors: ['#6366f1', '#8b5cf6', '#ec4899']
                        };
                        // You could save this to the database or handle it as needed
                        console.log('Custom avatar uploaded:', customAvatar);
                        // For now, just show a success message
                        alert('Custom avatar uploaded! This feature is coming soon.');
                      };
                      reader.readAsDataURL(file);
                    }
                  }}
                />
                <div className="w-12 h-12 rounded-full mx-auto bg-gray-100 flex items-center justify-center group-hover:bg-blue-100 transition-colors">
                  <Camera className="w-5 h-5 text-gray-400 group-hover:text-blue-500" />
                </div>
                <p className="text-xs text-gray-600 mt-1 text-center truncate">
                  Upload Custom
                </p>
              </label>
              
              {AVATARS.map((avatar) => (
                <button
                  key={avatar.id}
                  onClick={() => setSelectedAvatar(avatar.id)}
                  className={`relative p-2 rounded-lg border-2 transition-all hover:scale-105 ${
                    selectedAvatar === avatar.id
                      ? 'border-blue-500 bg-blue-50'
                      : 'border-gray-200 hover:border-gray-300'
                  }`}
                >
                  <div className="w-12 h-12 rounded-full mx-auto overflow-hidden">
                    <img 
                      src={avatar.url} 
                      alt={avatar.name}
                      className="w-full h-full object-cover"
                      onError={(e) => {
                        // Fallback to color gradient if image fails to load
                        const target = e.target as HTMLImageElement;
                        target.style.background = `linear-gradient(135deg, ${avatar.colors[0]}, ${avatar.colors[1]}, ${avatar.colors[2]})`;
                        target.style.display = 'none';
                      }}
                    />
                  </div>
                  {selectedAvatar === avatar.id && (
                    <div className="absolute -top-1 -right-1 w-5 h-5 bg-blue-500 rounded-full flex items-center justify-center">
                      <Check className="w-3 h-3 text-white" />
                    </div>
                  )}
                  <p className="text-xs text-gray-600 mt-1 text-center truncate">
                    {avatar.name}
                  </p>
                </button>
              ))}
            </div>
          </div>

          {/* Profile Information */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Full Name *
              </label>
              <input
                type="text"
                value={profileData.name}
                onChange={(e) => handleInputChange('name', e.target.value)}
                className={`w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 ${
                  errors.name ? 'border-red-500' : 'border-gray-300'
                }`}
                placeholder="Enter your full name"
              />
              {errors.name && (
                <p className="text-sm text-red-600 mt-1">{errors.name}</p>
              )}
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Username *
              </label>
              <input
                type="text"
                value={profileData.username}
                onChange={(e) => handleInputChange('username', e.target.value)}
                className={`w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 ${
                  errors.username ? 'border-red-500' : 'border-gray-300'
                }`}
                placeholder="Choose a username"
              />
              {errors.username && (
                <p className="text-sm text-red-600 mt-1">{errors.username}</p>
              )}
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Email Address *
              </label>
              <input
                type="email"
                value={profileData.email}
                onChange={(e) => handleInputChange('email', e.target.value)}
                className={`w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 ${
                  errors.email ? 'border-red-500' : 'border-gray-300'
                }`}
                placeholder="Enter your email"
              />
              {errors.email && (
                <p className="text-sm text-red-600 mt-1">{errors.email}</p>
              )}
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Company
              </label>
              <input
                type="text"
                value={profileData.company || ''}
                onChange={(e) => handleInputChange('company', e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="Your company name"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Website
              </label>
              <input
                type="url"
                value={profileData.website || ''}
                onChange={(e) => handleInputChange('website', e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="https://yourwebsite.com"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 mb-2">
                Location
              </label>
              <input
                type="text"
                value={profileData.location || ''}
                onChange={(e) => handleInputChange('location', e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="City, Country"
              />
            </div>
          </div>

          <div>
            <label className="block text-sm font-medium text-gray-700 mb-2">
              Bio
            </label>
            <textarea
              value={profileData.bio || ''}
              onChange={(e) => handleInputChange('bio', e.target.value)}
              rows={3}
              className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Tell us a bit about yourself..."
            />
          </div>

          {errors.general && (
            <div className="bg-red-50 border border-red-200 rounded-lg p-4">
              <p className="text-sm text-red-600">{errors.general}</p>
            </div>
          )}
        </div>

        {/* Footer */}
        <div className="flex items-center justify-end gap-3 p-6 border-t border-gray-200">
          <button
            onClick={onClose}
            className="px-4 py-2 text-gray-700 bg-gray-100 rounded-lg font-medium hover:bg-gray-200 transition-colors"
          >
            Cancel
          </button>
          <button
            onClick={handleSave}
            disabled={isSaving}
            className="flex items-center gap-2 px-6 py-2 bg-blue-600 text-white rounded-lg font-medium hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          >
            <Save className="w-4 h-4" />
            {isSaving ? 'Saving...' : 'Save Changes'}
          </button>
        </div>
      </div>
    </div>
  );
};

export default ProfileEditModal;
