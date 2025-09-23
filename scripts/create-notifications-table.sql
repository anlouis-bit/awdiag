-- 🗄️ **Phase 4: Notifications Table**
-- This table handles user alerts, system notifications, and communication preferences

-- Drop existing table if it exists (this will also drop any associated policies)
DROP TABLE IF EXISTS notifications CASCADE;

-- Create the notifications table
CREATE TABLE notifications (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Notification Content
    title TEXT NOT NULL,
    message TEXT NOT NULL,
    notification_type TEXT NOT NULL, -- 'system', 'content', 'billing', 'security', 'promotion'
    
    -- Delivery & Status
    delivery_method TEXT NOT NULL DEFAULT 'in_app', -- 'in_app', 'email', 'push', 'sms'
    status TEXT NOT NULL DEFAULT 'pending', -- 'pending', 'sent', 'delivered', 'read', 'failed'
    priority TEXT NOT NULL DEFAULT 'normal', -- 'low', 'normal', 'high', 'urgent'
    
    -- User Preferences & Behavior
    is_read BOOLEAN DEFAULT false,
    read_at TIMESTAMP WITH TIME ZONE,
    is_dismissed BOOLEAN DEFAULT false,
    dismissed_at TIMESTAMP WITH TIME ZONE,
    
    -- Content & Context
    content_id UUID, -- References content_history.id or drafts.id
    content_type TEXT, -- 'draft', 'content', 'billing', 'system'
    action_url TEXT, -- URL to navigate to when notification is clicked
    action_text TEXT, -- Text for the action button
    
    -- Metadata
    category TEXT, -- 'account', 'content', 'billing', 'security', 'updates'
    tags TEXT[], -- Array of tags for filtering
    metadata JSONB, -- Flexible additional data
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    scheduled_at TIMESTAMP WITH TIME ZONE, -- For scheduled notifications
    sent_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE, -- When notification becomes stale
    
    -- Constraints
    CONSTRAINT valid_notification_type CHECK (notification_type IN ('system', 'content', 'billing', 'security', 'promotion')),
    CONSTRAINT valid_delivery_method CHECK (delivery_method IN ('in_app', 'email', 'push', 'sms')),
    CONSTRAINT valid_status CHECK (status IN ('pending', 'sent', 'delivered', 'read', 'failed')),
    CONSTRAINT valid_priority CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT valid_category CHECK (category IN ('account', 'content', 'billing', 'security', 'updates'))
);

-- Create indexes for performance
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_status ON notifications(status);
CREATE INDEX idx_notifications_type ON notifications(notification_type);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);
CREATE INDEX idx_notifications_scheduled_at ON notifications(scheduled_at);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);
CREATE INDEX idx_notifications_priority ON notifications(priority);
CREATE INDEX idx_notifications_category ON notifications(category);
CREATE INDEX idx_notifications_tags ON notifications USING GIN(tags);

-- Enable Row Level Security
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can view their own notifications" ON notifications
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own notifications" ON notifications
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own notifications" ON notifications
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "System can create notifications for users" ON notifications
    FOR INSERT WITH CHECK (true);

CREATE POLICY "Admins can view all notifications" ON notifications
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM auth.users 
            WHERE auth.users.id = auth.uid() 
            AND auth.users.email = 'anlouis4@gmail.com'
        )
    );

-- Create trigger function for updated_at (if we add that column later)
CREATE OR REPLACE FUNCTION update_notification_read_status()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.is_read = true AND OLD.is_read = false THEN
        NEW.read_at = NOW();
    END IF;
    
    IF NEW.is_dismissed = true AND OLD.is_dismissed = false THEN
        NEW.dismissed_at = NOW();
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER notification_status_trigger
    BEFORE UPDATE ON notifications
    FOR EACH ROW
    EXECUTE FUNCTION update_notification_read_status();

-- Create function to get unread notification count
CREATE OR REPLACE FUNCTION get_unread_notification_count(p_user_id UUID)
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*) 
        FROM notifications 
        WHERE user_id = p_user_id 
        AND is_read = false 
        AND is_dismissed = false
        AND (expires_at IS NULL OR expires_at > NOW())
    );
END;
$$ LANGUAGE plpgsql;

-- Create function to mark notifications as read
CREATE OR REPLACE FUNCTION mark_notifications_read(p_user_id UUID, p_notification_ids UUID[] DEFAULT NULL)
RETURNS INTEGER AS $$
DECLARE
    affected_count INTEGER;
BEGIN
    IF p_notification_ids IS NULL THEN
        -- Mark all user's notifications as read
        UPDATE notifications 
        SET is_read = true, read_at = NOW()
        WHERE user_id = p_user_id 
        AND is_read = false;
        
        GET DIAGNOSTICS affected_count = ROW_COUNT;
    ELSE
        -- Mark specific notifications as read
        UPDATE notifications 
        SET is_read = true, read_at = NOW()
        WHERE user_id = p_user_id 
        AND id = ANY(p_notification_ids)
        AND is_read = false;
        
        GET DIAGNOSTICS affected_count = ROW_COUNT;
    END IF;
    
    RETURN affected_count;
END;
$$ LANGUAGE plpgsql;

-- Insert sample notification data
INSERT INTO notifications (
    user_id,
    title,
    message,
    notification_type,
    delivery_method,
    priority,
    category,
    tags,
    action_url,
    action_text
) VALUES 
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Welcome to AutoWriter!',
    'Your account has been successfully created. Start writing amazing content today!',
    'system',
    'in_app',
    'normal',
    'account',
    ARRAY['welcome', 'onboarding'],
    '/dashboard',
    'Get Started'
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Content Generation Complete',
    'Your blog post "AI Writing Tips" has been generated successfully.',
    'content',
    'in_app',
    'normal',
    'content',
    ARRAY['content', 'generation', 'complete'],
    '/app/editor',
    'View Content'
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Token Balance Low',
    'You have 1,200 tokens remaining. Consider upgrading your plan for more content.',
    'billing',
    'in_app',
    'high',
    'billing',
    ARRAY['billing', 'tokens', 'upgrade'],
    '/app/buy-tokens',
    'Buy Tokens'
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'New Templates Available',
    'Check out our new premium templates for newsletters and social media content.',
    'promotion',
    'in_app',
    'low',
    'updates',
    ARRAY['templates', 'new', 'premium'],
    '/app/templates',
    'Browse Templates'
);

-- Grant necessary permissions
GRANT SELECT, INSERT, UPDATE ON notifications TO authenticated;
GRANT ALL ON notifications TO service_role;

-- Create notification preferences table for user settings
CREATE TABLE notification_preferences (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE UNIQUE,
    
    -- Email preferences
    email_notifications BOOLEAN DEFAULT true,
    email_frequency TEXT DEFAULT 'immediate', -- 'immediate', 'daily', 'weekly'
    
    -- In-app preferences
    in_app_notifications BOOLEAN DEFAULT true,
    push_notifications BOOLEAN DEFAULT false,
    
    -- Category preferences
    content_notifications BOOLEAN DEFAULT true,
    billing_notifications BOOLEAN DEFAULT true,
    security_notifications BOOLEAN DEFAULT true,
    promotional_notifications BOOLEAN DEFAULT false,
    
    -- Quiet hours
    quiet_hours_enabled BOOLEAN DEFAULT false,
    quiet_hours_start TIME DEFAULT '22:00',
    quiet_hours_end TIME DEFAULT '08:00',
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS on preferences
ALTER TABLE notification_preferences ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for preferences
CREATE POLICY "Users can manage their own notification preferences" ON notification_preferences
    FOR ALL USING (auth.uid() = user_id);

-- Insert default preferences for existing user
INSERT INTO notification_preferences (user_id) 
VALUES ((SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1))
ON CONFLICT (user_id) DO NOTHING;

-- Grant permissions on preferences
GRANT SELECT, INSERT, UPDATE ON notification_preferences TO authenticated;
GRANT ALL ON notification_preferences TO service_role;
