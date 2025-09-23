// components/Card.tsx
import type { HTMLAttributes, ReactNode } from "react";

type CardProps = {
  title?: ReactNode;
  children: ReactNode;
  right?: ReactNode;
  bodyClassName?: string;
} & Omit<HTMLAttributes<HTMLDivElement>, "children">;

export default function Card({
  title,
  children,
  right,
  className,
  bodyClassName,
  ...rest
}: CardProps) {
  const hasHeader = title !== undefined && title !== null && title !== "";
  return (
    <div
      className={`rounded-2xl bg-white shadow-sm ring-1 ring-slate-200 flex flex-col ${className ?? ""}`}
      {...rest}  // <-- forwards id/aria/data/... to the root div
    >
      {hasHeader && (
        <div className="flex items-center justify-between border-b px-4 py-3">
          <h2 className="text-sm font-semibold">{title}</h2>
          {right}
        </div>
      )}
      <div className={`px-4 py-2 flex-1 flex flex-col ${bodyClassName ?? ""}`}>{children}</div>
    </div>
  );
}
