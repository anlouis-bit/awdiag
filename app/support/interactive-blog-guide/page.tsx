import Card from "@/components/Card";
import InteractiveBlogGuide from "../InteractiveBlogGuide";
import "@/app/BlogPostGuideStyles.css";

export default function InteractiveBlogGuidePage() {
  return (
    <div className="space-y-6">
      <Card title="Interactive Blog Guide">
        <div className="text-sm text-slate-600">
          Follow the steps below to create your first blog post with AutoWriter.
        </div>
      </Card>
      <InteractiveBlogGuide />
    </div>
  );
}


