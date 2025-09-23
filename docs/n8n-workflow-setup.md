# 🚀 **n8n Workflow Setup for AutoWriter**

## 📋 **Overview**

This document explains how to set up your n8n workflow to work with AutoWriter. The flow is:

1. **User fills out AutoWriter form** → Clicks "Generate"
2. **AutoWriter sends request to n8n** → Triggers workflow
3. **n8n generates content** → Using AI nodes
4. **n8n stores/processes content** → According to your workflow configuration
5. **User checks n8n dashboard** → For generated content and results

## 🔧 **Prerequisites**

- n8n instance running and accessible
- AutoWriter application running
- Environment variables configured

## 🌐 **Environment Variables**

Make sure this is set in your `.env.local`:

```bash
# n8n webhook URL (where AutoWriter sends requests)
NEXT_PUBLIC_N8N_WEBHOOK_URL=https://your-n8n-instance.com/webhook/autowriter
```

## 📡 **n8n Webhook Endpoint**

### **Endpoint URL**
```
https://your-n8n-instance.com/webhook/autowriter
```

### **Expected Payload from AutoWriter**
```json
{
  "mode": "blog",
  "titleMode": "ai",
  "topic": "AI Content Generation",
  "audience": "Content creators",
  "goal": "Educate about AI writing tools",
  "tone": "professional",
  "length": "blog",
  "readingLevel": "professional",
  "format": {
    "headings": true,
    "bullets": true,
    "tldr": true,
    "faq": false,
    "summaryBox": false
  },
  "sources": "",
  "brand": "",
  "avoid": "",
  "notes": "Additional instructions",
  "tags": "ai, content, writing",
  "previewText": "",
  "author": "",
  "prompt": "Write a blog based on:\nTopic: AI Content Generation\n...",
  "maxTokens": 2700,
  "upsell": {
    "reelsShorts": 0,
    "tweets": 0,
    "stories": 0,
    "reddit": 0,
    "emailBlasts": 0,
    "blogComments": 0
  },
  "timestamp": "2024-01-01T00:00:00.000Z"
}
```

## 🔄 **n8n Workflow Structure**

### **1. Webhook Trigger Node**
- **Type**: Webhook
- **HTTP Method**: POST
- **Path**: `/webhook/autowriter`
- **Response Mode**: Respond to Webhook
- **Response**: Return a simple success message

### **2. Extract Parameters Node**
- **Type**: Set
- **Purpose**: Extract and organize form data
- **Output**:
```json
{
  "topic": "{{ $json.topic }}",
  "audience": "{{ $json.audience }}",
  "goal": "{{ $json.goal }}",
  "tone": "{{ $json.tone }}",
  "length": "{{ $json.length }}",
  "readingLevel": "{{ $json.readingLevel }}",
  "format": "{{ $json.format }}",
  "maxTokens": "{{ $json.maxTokens }}",
  "upsell": "{{ $json.upsell }}",
  "notes": "{{ $json.notes }}"
}
```

### **3. AI Content Generation Node**
- **Type**: OpenAI / ChatGPT / Your AI Service
- **Input**: Use extracted parameters to create prompt
- **Output**: Generated content in markdown format

### **4. Content Storage/Processing Node**
- **Type**: Database / File / Email / etc.
- **Purpose**: Store or process the generated content according to your needs
- **Options**:
  - Store in Supabase database
  - Save to file system
  - Send via email
  - Upload to cloud storage
  - Send to another service

### **5. Response Node (Optional)**
- **Type**: Set
- **Purpose**: Return a response to AutoWriter
- **Output**: Simple success message or status

## 📝 **AI Prompt Construction**

### **Main Content Prompt**
```
Write a {{ $json.length }} based on:

Topic: {{ $json.topic }}
Audience: {{ $json.audience }}
Goal/CTA: {{ $json.goal }}
Tone: {{ $json.tone }}
Reading Level: {{ $json.readingLevel }}
Length: {{ $json.maxTokens }} tokens maximum

Format Requirements:
{{ #if $json.format.headings }}Include clear headings and subheadings{{ /if }}
{{ #if $json.format.bullets }}Use bullet points for key information{{ /if }}
{{ #if $json.format.tldr }}Include a TL;DR summary at the top{{ /if }}
{{ #if $json.format.faq }}Include an FAQ section{{ /if }}
{{ #if $json.format.summaryBox }}Include a summary box with key takeaways{{ /if }}

Additional Notes: {{ $json.notes }}
Brand Voice: {{ $json.brand }}
Sources to Reference: {{ $json.sources }}
Topics to Avoid: {{ $json.avoid }}

Please provide the content in markdown format with a compelling title.
```

### **Social Content Prompt** (if using upsell)
```
Based on this content: {{ $('AI Content Generation').item.json.content }}

Generate {{ $json.upsell.tweets }} engaging Twitter/X posts (280 characters max each)
Generate {{ $json.upsell.reelsShorts }} Instagram Reel/Short video scripts
Generate {{ $json.upsell.stories }} Instagram Story captions
Generate {{ $json.upsell.reddit }} Reddit post variations
Generate {{ $json.upsell.emailBlasts }} email subject lines and preview text
Generate {{ $json.upsell.blogComments }} engaging blog comment responses

Make each piece engaging, shareable, and aligned with the main content's tone and message.
```

## 🧪 **Testing the Integration**

### **1. Test the Webhook Endpoint**
```bash
# Make the test script executable
chmod +x scripts/test-n8n-integration-simple.sh

# Run the test
./scripts/test-n8n-integration-simple.sh
```

### **2. Test from AutoWriter UI**
1. Fill out the AutoWriter form
2. Click "Generate"
3. Check browser console for requests
4. Monitor n8n workflow execution
5. Check your configured output destination for generated content

## 🔍 **Debugging Tips**

### **Common Issues**

1. **Webhook not receiving data**
   - Check n8n webhook URL is correct
   - Verify webhook is active in n8n
   - Check browser console for errors

2. **Workflow not triggering**
   - Verify webhook node is active
   - Check n8n workflow execution logs
   - Ensure workflow is published and active

3. **Content not appearing**
   - Check your content storage/processing nodes
   - Verify database connections or file paths
   - Monitor n8n execution logs

### **Logs to Monitor**

- **AutoWriter**: Browser console, terminal output
- **n8n**: Workflow execution logs, webhook logs
- **Database/Storage**: Check your configured output destination

## 🚀 **Next Steps**

1. **Set up your n8n workflow** using the structure above
2. **Test the webhook endpoint** with the test script
3. **Test the full flow** from AutoWriter form
4. **Customize the AI prompts** for your specific needs
5. **Configure content storage** according to your requirements
6. **Add error handling** and retry logic in n8n

## 📞 **Support**

If you encounter issues:
1. Check the logs in both AutoWriter and n8n
2. Verify the webhook URL is correct
3. Test individual components separately
4. Use the test script to isolate issues
5. Check your n8n workflow execution history
