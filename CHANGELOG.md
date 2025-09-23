# AutoWriter Changelog

## [Latest] - 2024-01-XX

### 🔄 **n8n Integration Simplified & Aligned**
- **Updated**: AutoWriter form submission to work with existing n8n workflows
- **Removed**: Complex callback/polling system that conflicted with user's setup
- **Simplified**: Webhook submission to be a simple trigger for n8n workflows
- **Updated**: Success message to indicate request sent to n8n (not content received)
- **Removed**: `/api/n8n/callback` endpoint (no longer needed)
- **Updated**: Test script to test webhook submission only
- **Updated**: Documentation to reflect simplified webhook-only approach

### 🔧 **Technical Changes**
- **Modified**: `app/app/autowriter/page.tsx` - Simplified to webhook-only submission
- **Removed**: `app/api/n8n/callback/route.ts` - Callback endpoint deleted
- **Updated**: `scripts/test-n8n-integration-simple.sh` - Tests webhook submission
- **Updated**: `docs/n8n-workflow-setup.md` - Simplified workflow documentation

### 📋 **New Integration Flow**
1. User fills out AutoWriter form → Clicks "Generate"
2. AutoWriter sends request to n8n webhook → Triggers workflow
3. n8n generates content using AI nodes
4. n8n stores/processes content according to user's workflow configuration
5. User checks n8n dashboard or configured output destination for results

### 🌐 **Environment Variables Required**
- `NEXT_PUBLIC_N8N_WEBHOOK_URL` - n8n webhook endpoint only

## [Previous] - 2024-01-XX

### 🗄️ **Database Implementation - Phase 6 Complete**
- **Added**: `system_config` table with configuration management
- **Added**: `api_keys` table with API key management and rate limiting
- **Created**: Comprehensive testing scripts for all Phase 6 tables
- **Status**: All 12 database tables now implemented and tested

### 🔧 **Database Tables Created**
- **Phase 1**: `autowriter_usage`, `downloads`
- **Phase 2**: `users`, `drafts`, `content_history`, `billing_periods`
- **Phase 3**: `analytics`, `templates_categories`
- **Phase 4**: `notifications`, `notification_preferences`, `integrations`, `integration_logs`
- **Phase 5**: `reports`, `audit_logs`
- **Phase 6**: `system_config`, `api_keys`

### 📊 **Database Features**
- Row Level Security (RLS) policies for all tables
- Comprehensive indexing for performance
- Trigger functions for data integrity
- Sample data for testing and development
- Audit logging and system monitoring capabilities

## [Earlier] - 2024-01-XX

### 🎨 **UI/UX Improvements**
- **Fixed**: Profile saving functionality in account page
- **Added**: Avatar selection system with 20+ pre-created avatars
- **Updated**: Logout button to match sidebar logout behavior
- **Fixed**: Quick action buttons to point to relevant pages
- **Added**: Admin avatar management capabilities

### 🔐 **Authentication & Admin**
- **Fixed**: Admin access control using NextAuth session management
- **Removed**: Supabase-based admin checks in favor of NextAuth
- **Added**: Secure `isUserAdmin` function in `lib/auth.ts`
- **Updated**: Admin layout to use server-side session validation

### 📱 **Dashboard & Content Management**
- **Added**: Interactive feature cards with popovers on dashboard
- **Updated**: Token balance widget to display live data
- **Fixed**: Monthly allocation to accurately reflect user's plan
- **Added**: Download functionality for drafts (plain text and .md formats)
- **Replaced**: "Copy link" button with "Edit" button for drafts
- **Added**: Reusable Editor component for content editing

### 🎯 **Landing Page & Templates**
- **Added**: Interactive feature cards with actionable tips
- **Fixed**: Popover positioning to open in center
- **Updated**: Templates page with tiered access based on subscription
- **Added**: Plan-based template filtering (Launch, Grow, Dominate)

### 💰 **Pricing & Billing**
- **Updated**: Launch plan base from 10,000 to 12,000 tokens
- **Added**: Dynamic "Buy Tokens" page reflecting user's subscription level
- **Connected**: Pricing page "Buy 10,000 Tokens" button to buy-tokens page
- **Added**: Token balance vs. monthly allocation display for purchase incentives

### 🧹 **Code Quality & Development**
- **Added**: Development helper scripts for webpack cache management
- **Created**: Comprehensive development documentation
- **Fixed**: Multiple SQL syntax errors in database scripts
- **Added**: Testing guides for all database phases

## [Initial] - 2024-01-XX

### 🚀 **Project Initialization**
- **Created**: Next.js App Router application with TypeScript
- **Added**: Supabase integration for authentication and data storage
- **Implemented**: NextAuth.js for Google OAuth and session management
- **Added**: Responsive UI components with Tailwind CSS
- **Created**: Authentication modal and user management system
