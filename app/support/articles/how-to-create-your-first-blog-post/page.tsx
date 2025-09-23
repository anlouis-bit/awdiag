import Card from "@/components/Card";
import InteractiveBlogGuide from "@/app/support/InteractiveBlogGuide";
import "@/app/BlogPostGuideStyles.css";

export default function FirstBlogPostArticle() {
  return (
    <div className="space-y-6">
      <Card title="How to create your first blog post">
        <div className="text-sm text-slate-600">
          Follow this interactive walkthrough to create and publish your first blog post with AutoWriter.
        </div>
      </Card>
      <InteractiveBlogGuide />
    </div>
  );
}


