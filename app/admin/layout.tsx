import { redirect } from "next/navigation";
import { getServerSession } from "next-auth";
import { authOptions, isUserAdmin } from "@/lib/auth";

export default async function AdminLayout({ children }: { children: React.ReactNode }) {
  const session = await getServerSession(authOptions);
  
  if (!session?.user?.email) {
    redirect("/");
  }

  // Check if user is admin using secure function
  const isAdmin = await isUserAdmin(session.user.email);
  
  if (!isAdmin) {
    redirect("/");
  }

  return <>{children}</>;
}


