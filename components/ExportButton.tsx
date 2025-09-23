"use client";

import { useState } from "react";

type Props = {
  contentId: string;           // generated_content.id
  title: string;               // used for filename
  body: string;                // the text to export (e.g., main_content)
  mimeType?: string;           // default: text/markdown
  ext?: string;                // default: ".md"
  label?: string;              // button label
};

export default function ExportButton({
  contentId,
  title,
  body,
  mimeType = "text/markdown",
  ext = ".md",
  label = "Export",
}: Props) {
  const [fileId, setFileId] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [err, setErr] = useState<string | null>(null);

  const onExport = async () => {
    try {
      setLoading(true);
      setErr(null);
      const res = await fetch("/api/content/export", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ contentId, title, body, mimeType, ext }),
      });
      const json = await res.json();
      if (!json.success) throw new Error(json.error || "Export failed");
      setFileId(json.fileId);
    } catch (e: any) {
      setErr(e.message || String(e));
    } finally {
      setLoading(false);
    }
  };

  const downloadUrl = fileId
    ? `/api/content/download?fileId=${encodeURIComponent(fileId)}`
    : null;

  return (
    <div className="flex items-center gap-3">
      <button onClick={onExport} disabled={loading} className="px-3 py-2 rounded bg-black text-white">
        {loading ? "Exporting…" : label}
      </button>
      {downloadUrl && (
        <a href={downloadUrl} className="underline" target="_blank" rel="noreferrer">
          Download
        </a>
      )}
      {err && <span className="text-red-600 text-sm">{err}</span>}
    </div>
  );
}
