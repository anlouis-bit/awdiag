const { createClient } = require('@supabase/supabase-js');
require('dotenv').config({ path: '.env.local' });

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const serviceRoleKey = process.env.SUPABASE_SERVICE_ROLE;

if (!supabaseUrl || !serviceRoleKey) {
  console.error('Missing required environment variables');
  console.log('NEXT_PUBLIC_SUPABASE_URL:', !!supabaseUrl);
  console.log('SUPABASE_SERVICE_ROLE:', !!serviceRoleKey);
  process.exit(1);
}

const supabase = createClient(supabaseUrl, serviceRoleKey, {
  auth: {
    autoRefreshToken: false,
    persistSession: false
  }
});

async function setupAdmin() {
  const adminEmail = 'anlouis4@gmail.com';
  
  try {
    console.log(`Setting up admin for: ${adminEmail}`);
    
    // First, get the user by email
    const { data: { users }, error: listError } = await supabase.auth.admin.listUsers();
    
    if (listError) {
      console.error('Error listing users:', listError);
      return;
    }
    
    const user = users.find(u => u.email === adminEmail);
    
    if (!user) {
      console.log(`User ${adminEmail} not found. They need to sign up first.`);
      console.log('Please have them sign up through the app, then run this script again.');
      return;
    }
    
    console.log(`Found user: ${user.id}`);
    console.log(`Current role: ${user.user_metadata?.role || 'none'}`);
    
    // Update user metadata to add admin role
    const { error: updateError } = await supabase.auth.admin.updateUserById(
      user.id,
      {
        user_metadata: {
          ...user.user_metadata,
          role: 'admin'
        }
      }
    );
    
    if (updateError) {
      console.error('Error updating user:', updateError);
      return;
    }
    
    console.log(`✅ Successfully set ${adminEmail} as admin!`);
    console.log('You can now access the admin dashboard at /admin');
    
  } catch (error) {
    console.error('Unexpected error:', error);
  }
}

setupAdmin();
