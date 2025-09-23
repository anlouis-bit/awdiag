import { NextRequest, NextResponse } from 'next/server';

const AUTOWRITER_KNOWLEDGE = `
AutoWriter is an AI-powered content creation platform that helps users generate high-quality blog posts and newsletters.

KEY FEATURES:
- Content Types: Blog posts and newsletters
- Title Generation: AI-generated SEO titles or custom titles
- Length Options: Short (400-600 words), Standard (800-1,000), Long (1,200-1,500), Max (1,800-2,200)
- Tone Control: Friendly, professional, persuasive, etc.
- Reading Levels: 7th grade, 10th grade, professional
- Bundle Add-ons: Reel scripts, tweets, IG stories, YouTube shorts

PRICING TIERS:
- Launch ($9.99/month): 12,000 tokens (~8,900 words), basic features
- Grow ($29.99/month): 50,000 tokens (~37,000 words), advanced features, priority support
- Dominate ($99.99/month): 250,000 tokens (~185,000 words), API access, priority processing

TOKEN SYSTEM:
- Roughly 1.35 tokens = 1 word
- Short content: ~900 tokens
- Standard content: ~1,500 tokens
- Long content: ~2,100 tokens
- Max content: ~2,800 tokens

WORKFLOW:
1. Choose content type (blog/newsletter)
2. Set title mode (AI or custom)
3. Fill out brief (topic, audience, goal, tone)
4. Add sources and brand voice
5. Review prompt and payload
6. Send to n8n workflow
7. Download generated content

COMMON ISSUES:
- Weak output: Add more specific details in topic, audience, and sources
- Wrong tone: Be more descriptive in tone field
- Missing points: Add details in sources or notes
- Download links expire for security - regenerate from Downloads page
- Token usage varies based on content length and bundles

SUPPORT:
- Email: support@pilotstack.ai
- Support page available in app
- User guide covers all features
`;

export async function POST(request: NextRequest) {
  try {
    const { message, conversationHistory, userEmail, userName } = await request.json();

    // Simple keyword-based responses for now
    const response = generateResponse(message, conversationHistory);

    return NextResponse.json({
      success: true,
      response
    });
  } catch (error) {
    console.error('Chat API error:', error);
    return NextResponse.json({
      success: false,
      error: 'Internal server error'
    }, { status: 500 });
  }
}

function generateResponse(message: string, conversationHistory: any[]): string {
  const lowerMessage = message.toLowerCase();

  // Greeting responses
  if (lowerMessage.includes('hello') || lowerMessage.includes('hi') || lowerMessage.includes('hey')) {
    return "Hello! I'm here to help you with AutoWriter. What would you like to know about creating content, managing your account, or using our features?";
  }

  // Token-related questions
  if (lowerMessage.includes('token') || lowerMessage.includes('balance') || lowerMessage.includes('usage')) {
    return "Tokens are used to generate content in AutoWriter. Roughly 1.35 tokens = 1 word. Short content uses ~900 tokens, Standard ~1,500, Long ~2,100, and Max ~2,800. You can check your balance in the top-right corner of the dashboard and buy more tokens anytime. Would you like to know about our pricing plans?";
  }

  // Pricing questions
  if (lowerMessage.includes('price') || lowerMessage.includes('plan') || lowerMessage.includes('cost') || lowerMessage.includes('upgrade')) {
    return "We have three plans: Launch ($9.99/month, 12K tokens), Grow ($29.99/month, 50K tokens), and Dominate ($99.99/month, 250K tokens). Higher tiers get better rates on extra token packages - Grow gets 20% off, Dominate gets 40% off. Which plan interests you?";
  }

  // Content creation help
  if (lowerMessage.includes('create') || lowerMessage.includes('write') || lowerMessage.includes('generate') || lowerMessage.includes('content')) {
    return "To create content: 1) Choose Blog or Newsletter, 2) Set your title preference, 3) Fill out the brief with topic, audience, and goal, 4) Add any sources or brand voice notes, 5) Review the preview, then click 'Send to n8n'. Be specific with your audience - 'marketing managers at SaaS startups' works better than 'business people'. Need help with any specific step?";
  }

  // Download issues
  if (lowerMessage.includes('download') || lowerMessage.includes('file') || lowerMessage.includes('link')) {
    return "You can find all your generated content in the Downloads section. If a download link isn't working, it may have expired for security - just go back to Downloads and click 'Copy link' again to generate a fresh one. Your recent drafts also appear on the Dashboard for quick access.";
  }

  // Account/billing questions
  if (lowerMessage.includes('account') || lowerMessage.includes('billing') || lowerMessage.includes('payment') || lowerMessage.includes('subscription')) {
    return "You can manage your account, payment methods, and subscription in the Account section. Plan upgrades take effect immediately with prorated billing, while downgrades happen at your next billing cycle. Need help with a specific account issue?";
  }

  // Technical issues
  if (lowerMessage.includes('error') || lowerMessage.includes('problem') || lowerMessage.includes('issue') || lowerMessage.includes('not working')) {
    return "I can help troubleshoot! Common issues: 1) Weak output - add more specific details in topic/audience/sources, 2) Wrong tone - be more descriptive in the tone field, 3) Download links expired - regenerate from Downloads page. What specific problem are you experiencing?";
  }

  // Bundle questions
  if (lowerMessage.includes('bundle') || lowerMessage.includes('reel') || lowerMessage.includes('tweet') || lowerMessage.includes('social')) {
    return "Bundles let you generate additional content like reel scripts (0-10), tweets (0-20), IG stories (0-10), and YouTube shorts (0-10). Click 'Add bundles...' before generating your main content. Note that bundles use additional tokens beyond your main content.";
  }

  // n8n workflow questions
  if (lowerMessage.includes('n8n') || lowerMessage.includes('workflow') || lowerMessage.includes('generation')) {
    return "When you click 'Send to n8n', your content request goes to our AI workflow system. The system generates your content and uploads it to your Downloads. You'll see a success message when it's sent, and the content will appear in Downloads shortly. If you have questions about the process, feel free to ask!";
  }

  // General help
  if (lowerMessage.includes('help') || lowerMessage.includes('how') || lowerMessage.includes('guide')) {
    return "I can help with content creation, account management, pricing questions, downloads, and troubleshooting. You can also check our User Guide for detailed instructions. What specific area would you like help with?";
  }

  // Default response
  return "I'd be happy to help! I can assist with content creation, account questions, pricing, downloads, and troubleshooting. Could you tell me more about what you're trying to do or what issue you're experiencing?";
}


// Alternative implementation using OpenAI (uncomment if you want AI-powered responses)
/*
async function generateAIResponse(message: string, conversationHistory: any[]): Promise<string> {
  const response = await fetch('https://api.openai.com/v1/chat/completions', {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${process.env.OPENAI_API_KEY}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      model: 'gpt-3.5-turbo',
      messages: [
        {
          role: 'system',
          content: `You are a helpful support assistant for AutoWriter. Use this knowledge to answer questions: ${AUTOWRITER_KNOWLEDGE}
          
          Be concise, helpful, and friendly. If you can't answer a question with the provided knowledge, suggest the user contact support or use the escalation feature.`
        },
        ...conversationHistory.slice(-5).map(msg => ({
          role: msg.sender === 'user' ? 'user' : 'assistant',
          content: msg.content
        })),
        {
          role: 'user',
          content: message
        }
      ],
      max_tokens: 200,
      temperature: 0.7,
    }),
  });

  const data = await response.json();
  return data.choices[0]?.message?.content || "I'm sorry, I couldn't process that request.";
}
*/
