"use client";
import { useState } from "react";
import Card from "@/components/Card";

export default function Login() {
  const [email, setEmail] = useState("");
  const [sent, setSent] = useState(false);
  const [error, setError] = useState<string|null>(null);

  async function sendLink(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    try {
      const res = await fetch("/api/auth/magiclink", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email }),
      });
      if (!res.ok) throw new Error("Failed to send magic link");
      setSent(true);
    } catch (err:any) {
      setError(err.message || "Error");
    }
  }

  return (
    <div className="max-w-md mx-auto">
      <Card title="Login">
        {sent ? (
          <div className="text-sm text-emerald-700">Check your email for a sign-in link.</div>
        ) : (
          <form onSubmit={sendLink} className="space-y-3">
            <label className="block">
              <div className="mb-1 text-xs font-medium text-slate-600">Email</div>
              <input className="input" type="email" value={email} onChange={e=>setEmail(e.target.value)} required />
            </label>
            <button className="btn btn-primary" type="submit">Send magic link</button>
            {error && <div className="text-sm text-red-600">{error}</div>}
          </form>
        )}
      </Card>
    </div>
  );
}