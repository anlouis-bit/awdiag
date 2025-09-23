"use client";
import { useState, useEffect } from 'react';
import Card from "@/components/Card";
import { 
  Play, 
  CheckCircle, 
  Clock, 
  Target, 
  Users, 
  FileText, 
  Zap, 
  Download,
  ArrowRight,
  Lightbulb,
  AlertCircle,
  Star,
  TrendingUp,
  Edit3,
  Eye,
  BookOpen,
  Award,
  BarChart3,
  Rocket
} from "lucide-react";

interface Step {
  id: string;
  number: number;
  title: string;
  description: string;
  details: string[];
  tips?: string[];
  example?: string;
  timeEstimate?: string;
  completed?: boolean;
}

interface ProgressStats {
  totalSteps: number;
  completedSteps: number;
  estimatedTimeRemaining: number;
  tokensNeeded: number;
}

export default function InteractiveBlogGuide() {
  const [completedSteps, setCompletedSteps] = useState<string[]>([]);
  const [currentStep, setCurrentStep] = useState<number>(1);
  const [showCelebration, setShowCelebration] = useState(false);

  const steps: Step[] = [
    {
      id: "navigate",
      number: 1,
      title: "Navigate to the Write Page",
      description: "Start your content creation journey by accessing AutoWriter's main creation interface.",
      details: [
        "Click on the 'Write' option in your sidebar navigation",
        "You'll see the content creation form with several input fields",
        "This is your command center for all content generation"
      ],
      timeEstimate: "30 seconds"
    },
    {
      id: "title",
      number: 2,
      title: "Enter Your Blog Post Title",
      description: "Create a compelling title that captures your topic and attracts readers.",
      details: [
        "In the 'Title' field, enter your blog post topic",
        "Be specific and descriptive - this helps AutoWriter understand your intent",
        "Good titles are clear, benefit-focused, and include relevant keywords"
      ],
      example: "5 Proven Strategies to Boost Remote Team Productivity",
      tips: [
        "Include numbers when possible (5 Ways, 10 Tips, etc.)",
        "Use power words like 'Proven', 'Ultimate', 'Essential'",
        "Keep it under 60 characters for better SEO"
      ],
      timeEstimate: "2 minutes"
    },
    {
      id: "audience",
      number: 3,
      title: "Define Your Target Audience",
      description: "Specify who you're writing for to ensure your content resonates with the right people.",
      details: [
        "In the 'Target Audience' field, describe your ideal reader",
        "Be as specific as possible about their role, industry, and challenges",
        "This helps AutoWriter adjust tone, complexity, and examples"
      ],
      example: "ops leaders at B2B SaaS companies managing remote teams",
      tips: [
        "Include job titles, industry, and company size when relevant",
        "Mention specific pain points or goals",
        "Think about their level of expertise in your topic"
      ],
      timeEstimate: "1 minute"
    },
    {
      id: "content-type",
      number: 4,
      title: "Select Content Type",
      description: "Choose 'Blog Post' from the content type dropdown to optimize the output format.",
      details: [
        "Click the 'Content Type' dropdown menu",
        "Select 'Blog Post' from the available options",
        "This tells AutoWriter to structure your content with proper headings, introduction, body, and conclusion"
      ],
      tips: [
        "Blog posts are optimized for readability and SEO",
        "They include proper heading structure (H1, H2, H3)",
        "Content is formatted for web publishing"
      ],
      timeEstimate: "15 seconds"
    },
    {
      id: "details",
      number: 5,
      title: "Add Specific Details and Keywords",
      description: "Provide additional context to help AutoWriter create more targeted and valuable content.",
      details: [
        "Use the 'Additional Details' field to specify key points you want covered",
        "Include relevant keywords naturally",
        "Mention any specific examples, statistics, or angles you want included"
      ],
      example: "Focus on communication tools, time zone management, and performance tracking. Include actionable tips and real-world examples.",
      tips: [
        "Mention specific tools, methodologies, or frameworks",
        "Include any statistics or data points you want referenced",
        "Specify the tone (professional, casual, authoritative)"
      ],
      timeEstimate: "3 minutes"
    },
    {
      id: "bundles",
      number: 6,
      title: "Choose Bundle Options (Optional)",
      description: "Maximize your content creation by generating related pieces alongside your blog post.",
      details: [
        "Consider selecting bundle options like social media posts or email content",
        "Bundles help you create a complete content campaign from one generation",
        "Each bundle item uses additional tokens but saves time on separate creations"
      ],
      tips: [
        "Social media bundles are great for promoting your blog post",
        "Email bundles help you share content with your newsletter subscribers",
        "Only select bundles you'll actually use to conserve tokens"
      ],
      timeEstimate: "1 minute"
    },
    {
      id: "tokens",
      number: 7,
      title: "Review Token Usage",
      description: "Check your estimated token consumption before generating to manage your account balance.",
      details: [
        "Look at the token estimate displayed before generation",
        "A typical 1,000-word blog post uses approximately 1,350 tokens",
        "Factor in additional tokens for any selected bundles"
      ],
      tips: [
        "Longer, more detailed posts require more tokens",
        "Bundle selections increase total token usage",
        "You can always generate shorter content first and expand later"
      ],
      timeEstimate: "30 seconds"
    },
    {
      id: "generate",
      number: 8,
      title: "Generate Your Content",
      description: "Click the generate button and let AutoWriter create your professional blog post.",
      details: [
        "Click the 'Generate' button to start the content creation process",
        "AutoWriter will process your inputs and create your blog post",
        "Generation typically takes 30-60 seconds depending on length and complexity"
      ],
      tips: [
        "Don't refresh the page during generation",
        "The process may take longer for complex topics or bundles",
        "Your content is automatically saved once generation completes"
      ],
      timeEstimate: "1-2 minutes"
    },
    {
      id: "review",
      number: 9,
      title: "Review and Access Your Content",
      description: "Once generated, your blog post will be automatically saved and ready for download.",
      details: [
        "Your completed blog post appears in the Downloads section",
        "Click the download link to access your content",
        "Content is provided in an easy-to-copy format for publishing"
      ],
      tips: [
        "Download links are valid for 7 days",
        "You can generate new download links anytime from the Downloads page",
        "Content is saved permanently in your account"
      ],
      timeEstimate: "1 minute"
    },
    {
      id: "publish",
      number: 10,
      title: "Edit and Publish",
      description: "Review your generated content, make any necessary edits, and publish to your platform.",
      details: [
        "Read through your generated blog post carefully",
        "Make any edits to match your specific voice or add personal insights",
        "Copy and paste into your blog platform or CMS",
        "Add any images, formatting, or additional elements as needed"
      ],
      tips: [
        "Always review AI-generated content before publishing",
        "Add your personal experiences and insights",
        "Optimize for your specific platform's formatting requirements",
        "Consider adding relevant images and internal links"
      ],
      timeEstimate: "10-15 minutes"
    }
  ];

  const calculateProgress = (): ProgressStats => {
    const totalSteps = steps.length;
    const completed = completedSteps.length;
    const remaining = totalSteps - completed;
    
    // Calculate estimated time remaining (rough estimates)
    const timeMap: { [key: string]: number } = {
      "30 seconds": 0.5,
      "15 seconds": 0.25,
      "1 minute": 1,
      "2 minutes": 2,
      "3 minutes": 3,
      "1-2 minutes": 1.5,
      "10-15 minutes": 12.5
    };
    
    let timeRemaining = 0;
    steps.forEach(step => {
      if (!completedSteps.includes(step.id) && step.timeEstimate) {
        timeRemaining += timeMap[step.timeEstimate] || 1;
      }
    });

    return {
      totalSteps,
      completedSteps: completed,
      estimatedTimeRemaining: Math.round(timeRemaining),
      tokensNeeded: 1350 // Average for a blog post
    };
  };

  const toggleStepCompletion = (stepId: string) => {
    setCompletedSteps(prev => {
      const newCompleted = prev.includes(stepId)
        ? prev.filter(id => id !== stepId)
        : [...prev, stepId];
      
      // Show celebration when all steps are completed
      if (newCompleted.length === steps.length && prev.length < steps.length) {
        setShowCelebration(true);
        setTimeout(() => setShowCelebration(false), 3000);
      }
      
      return newCompleted;
    });
  };

  const progressStats = calculateProgress();
  const progressPercentage = (progressStats.completedSteps / progressStats.totalSteps) * 100;

  return (
    <div className="space-y-8 relative">
      {/* Celebration Animation */}
      {showCelebration && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black bg-opacity-50">
          <div className="bg-white rounded-lg p-8 text-center animate-bounce">
            <Award className="h-16 w-16 text-yellow-500 mx-auto mb-4" />
            <h3 className="text-2xl font-bold text-gray-900 mb-2">Congratulations! 🎉</h3>
            <p className="text-gray-600">You've completed the blog post creation guide!</p>
          </div>
        </div>
      )}

      {/* Header with Dynamic Stats */}
      <div className="text-center">
        <h1 className="text-4xl font-bold text-gray-900 mb-4">
          How to Create Your First Blog Post
        </h1>
        <p className="text-xl text-gray-600 max-w-3xl mx-auto mb-6">
          A complete interactive guide to creating professional blog content with AutoWriter. 
          Track your progress as you learn!
        </p>
        
        {/* Dynamic Progress Bar */}
        <div className="max-w-2xl mx-auto mb-6">
          <div className="flex justify-between text-sm text-gray-600 mb-2">
            <span>Progress: {progressStats.completedSteps}/{progressStats.totalSteps} steps</span>
            <span>{Math.round(progressPercentage)}% complete</span>
          </div>
          <div className="w-full bg-gray-200 rounded-full h-3">
            <div 
              className="bg-gradient-to-r from-blue-500 to-green-500 h-3 rounded-full transition-all duration-500 ease-out"
              style={{ width: `${progressPercentage}%` }}
            ></div>
          </div>
        </div>

        <div className="flex items-center justify-center space-x-6 text-sm text-gray-600">
          <div className="flex items-center space-x-2">
            <Clock className="h-4 w-4" />
            <span>~{progressStats.estimatedTimeRemaining} min remaining</span>
          </div>
          <div className="flex items-center space-x-2">
            <Target className="h-4 w-4" />
            <span>Difficulty: Beginner</span>
          </div>
          <div className="flex items-center space-x-2">
            <Zap className="h-4 w-4" />
            <span>Tokens needed: ~{progressStats.tokensNeeded}</span>
          </div>
        </div>
      </div>

      {/* Interactive Progress Overview */}
      <Card title="Your Learning Journey" className="bg-gradient-to-r from-blue-50 to-green-50 border-blue-200">
        <div className="grid grid-cols-2 md:grid-cols-5 gap-4">
          {steps.slice(0, 10).map((step, index) => (
            <button
              key={step.id}
              onClick={() => toggleStepCompletion(step.id)}
              className={`p-4 rounded-lg border-2 transition-all duration-300 text-left ${
                completedSteps.includes(step.id)
                  ? "border-green-500 bg-green-50 text-green-800"
                  : "border-gray-200 bg-white text-gray-600 hover:border-blue-300 hover:bg-blue-50"
              }`}
            >
              <div className="flex items-center space-x-2 mb-2">
                <div className={`w-6 h-6 rounded-full flex items-center justify-center text-xs font-bold ${
                  completedSteps.includes(step.id)
                    ? "bg-green-500 text-white"
                    : "bg-gray-300 text-gray-600"
                }`}>
                  {completedSteps.includes(step.id) ? <CheckCircle className="h-4 w-4" /> : step.number}
                </div>
                <span className="text-xs font-medium">{step.timeEstimate}</span>
              </div>
              <h4 className="text-sm font-semibold mb-1">{step.title}</h4>
              <p className="text-xs opacity-75 line-clamp-2">{step.description}</p>
            </button>
          ))}
        </div>
        
        {progressStats.completedSteps > 0 && (
          <div className="mt-6 p-4 bg-white rounded-lg border border-blue-200">
            <div className="flex items-center space-x-3">
              <BarChart3 className="h-5 w-5 text-blue-600" />
              <div>
                <h4 className="font-semibold text-gray-900">Great progress!</h4>
                <p className="text-sm text-gray-600">
                  You've completed {progressStats.completedSteps} out of {progressStats.totalSteps} steps. 
                  {progressStats.completedSteps === progressStats.totalSteps 
                    ? " You're ready to create amazing content! 🚀"
                    : ` Keep going - you're ${Math.round(progressPercentage)}% there!`
                  }
                </p>
              </div>
            </div>
          </div>
        )}
      </Card>

      {/* Step-by-Step Guide with Interactive Elements */}
      <div className="space-y-6">
        <h2 className="text-2xl font-bold text-gray-900">Interactive Step-by-Step Guide</h2>
        
        {steps.map((step, index) => {
          const isCompleted = completedSteps.includes(step.id);
          const isActive = currentStep === step.number;
          
          return (
            <Card 
              key={step.id} 
              className={`relative transition-all duration-300 ${
                isCompleted ? "bg-green-50 border-green-200" : 
                isActive ? "bg-blue-50 border-blue-200" : ""
              }`}
            >
              <div className="flex items-start space-x-4">
                {/* Interactive Step Number */}
                <button
                  onClick={() => toggleStepCompletion(step.id)}
                  className={`rounded-full w-12 h-12 flex items-center justify-center font-bold text-lg flex-shrink-0 transition-all duration-300 ${
                    isCompleted 
                      ? "bg-green-600 text-white shadow-lg scale-110" 
                      : "bg-blue-600 text-white hover:bg-blue-700 hover:scale-105"
                  }`}
                >
                  {isCompleted ? <CheckCircle className="h-6 w-6" /> : step.number}
                </button>
                
                {/* Step Content */}
                <div className="flex-1">
                  <div className="flex items-center justify-between mb-3">
                    <h3 className={`text-xl font-semibold ${isCompleted ? "text-green-800" : "text-gray-900"}`}>
                      {step.title}
                      {isCompleted && <span className="ml-2 text-green-600">✓</span>}
                    </h3>
                    {step.timeEstimate && (
                      <div className={`flex items-center space-x-1 text-sm px-3 py-1 rounded-full ${
                        isCompleted ? "bg-green-100 text-green-700" : "bg-gray-100 text-gray-600"
                      }`}>
                        <Clock className="h-3 w-3" />
                        <span>{step.timeEstimate}</span>
                      </div>
                    )}
                  </div>
                  
                  <p className={`mb-4 leading-relaxed ${isCompleted ? "text-green-700" : "text-gray-700"}`}>
                    {step.description}
                  </p>
                  
                  {/* Expandable Details */}
                  <div className="space-y-3">
                    <h4 className={`font-medium ${isCompleted ? "text-green-800" : "text-gray-900"}`}>
                      What to do:
                    </h4>
                    <ul className="space-y-2">
                      {step.details.map((detail, detailIndex) => (
                        <li key={detailIndex} className="flex items-start space-x-2">
                          <ArrowRight className={`h-4 w-4 mt-0.5 flex-shrink-0 ${
                            isCompleted ? "text-green-600" : "text-blue-600"
                          }`} />
                          <span className={isCompleted ? "text-green-700" : "text-gray-700"}>
                            {detail}
                          </span>
                        </li>
                      ))}
                    </ul>
                  </div>

                  {/* Example */}
                  {step.example && (
                    <div className="mt-4 p-4 bg-green-50 border border-green-200 rounded-lg">
                      <div className="flex items-center space-x-2 mb-2">
                        <Star className="h-4 w-4 text-green-600" />
                        <span className="font-medium text-green-800">Example:</span>
                      </div>
                      <p className="text-green-700 italic">"{step.example}"</p>
                    </div>
                  )}

                  {/* Tips */}
                  {step.tips && (
                    <div className="mt-4 p-4 bg-yellow-50 border border-yellow-200 rounded-lg">
                      <div className="flex items-center space-x-2 mb-2">
                        <Lightbulb className="h-4 w-4 text-yellow-600" />
                        <span className="font-medium text-yellow-800">Pro Tips:</span>
                      </div>
                      <ul className="space-y-1">
                        {step.tips.map((tip, tipIndex) => (
                          <li key={tipIndex} className="text-yellow-700 text-sm">• {tip}</li>
                        ))}
                      </ul>
                    </div>
                  )}
                </div>
              </div>
            </Card>
          );
        })}
      </div>

      {/* Completion Celebration */}
      {progressStats.completedSteps === progressStats.totalSteps && (
        <Card className="text-center bg-gradient-to-r from-green-500 to-blue-600 text-white">
          <div className="py-8">
            <Rocket className="h-16 w-16 mx-auto mb-4 animate-bounce" />
            <h3 className="text-3xl font-bold mb-4">🎉 Congratulations! 🎉</h3>
            <p className="text-xl mb-6 max-w-2xl mx-auto">
              You've mastered the art of creating blog posts with AutoWriter! 
              You're now ready to create amazing content that engages your audience.
            </p>
            <div className="flex flex-col sm:flex-row gap-4 justify-center">
              <a
                href="/write"
                className="bg-white text-blue-600 px-8 py-3 rounded-lg hover:bg-blue-50 transition-colors duration-200 font-medium flex items-center justify-center space-x-2"
              >
                <Play className="h-5 w-5" />
                <span>Create Your First Blog Post</span>
              </a>
              <a
                href="/support"
                className="bg-blue-700 text-white px-8 py-3 rounded-lg hover:bg-blue-800 transition-colors duration-200 font-medium flex items-center justify-center space-x-2"
              >
                <BookOpen className="h-5 w-5" />
                <span>Explore More Guides</span>
              </a>
            </div>
          </div>
        </Card>
      )}

      {/* Quick Action Buttons */}
      <div className="fixed bottom-6 right-6 space-y-3">
        <button
          onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })}
          className="bg-blue-600 text-white p-3 rounded-full shadow-lg hover:bg-blue-700 transition-colors duration-200"
          title="Back to top"
        >
          <ArrowRight className="h-5 w-5 transform -rotate-90" />
        </button>
        
        {progressStats.completedSteps < progressStats.totalSteps && (
          <a
            href="/write"
            className="bg-green-600 text-white p-3 rounded-full shadow-lg hover:bg-green-700 transition-colors duration-200 block"
            title="Start creating"
          >
            <Play className="h-5 w-5" />
          </a>
        )}
      </div>
    </div>
  );
}

