"use client";
import React from "react";

export default class ErrorBoundary extends React.Component<
  {children: React.ReactNode},
  {error: any}
> {
  state = { error: null as any };

  static getDerivedStateFromError(error: any) {
    return { error };
  }

  render() {
    if (this.state.error) {
      return (
        <div className="min-h-screen flex items-center justify-center p-6">
          <div className="max-w-xl w-full rounded-lg border p-4 bg-white shadow">
            <h2 className="text-lg font-semibold mb-2">Something went wrong on this page.</h2>
            <pre className="text-sm text-red-700 whitespace-pre-wrap">
              {String(this.state.error?.message ?? this.state.error)}
            </pre>
          </div>
        </div>
      );
    }
    return this.props.children;
  }
}
