// components/SidebarClient.tsx (client)
"use client";
import Link from "next/link";
import { usePathname, useSearchParams } from "next/navigation";
import clsx from "clsx";

type Item = { href: string; label: string; icon?: string };

export default function SidebarClient({ items }: { items: Item[] }) {
  const pathname = usePathname();
  const searchParams = useSearchParams();
  return (
    <nav className="p-3 space-y-1 text-sm">
      {items.map((it) => {
        // Highlight rules:
        // - Match by pathname
        // - If link has query (e.g. buy=tokens), require exact query match
        // - If link has no query and current URL has buy=tokens, do NOT highlight plain /pricing
        const [hrefPath, hrefQuery] = it.href.split("?");
        let active = pathname === hrefPath;
        if (active) {
          if (hrefQuery) {
            const target = new URLSearchParams(hrefQuery);
            for (const [k, v] of target) {
              if (searchParams.get(k) !== v) {
                active = false;
                break;
              }
            }
          } else {
            if (hrefPath === "/pricing" && searchParams.get("buy") === "tokens") {
              active = false;
            }
          }
        }
        return (
          <Link
            key={it.href}
            href={it.href}
            className={clsx(
              "flex items-center gap-2 rounded-lg px-3 py-2",
              active
                ? "bg-white text-[#0f1115]"
                : "text-white/80 hover:bg-white/10 hover:text-white"
            )}
          >
            <span className="w-5 text-center">{it.icon || "•"}</span>
            <span>{it.label}</span>
          </Link>
        );
      })}
    </nav>
  );
}
