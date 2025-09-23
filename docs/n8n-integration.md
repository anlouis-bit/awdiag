# 🔗 AutoWriter n8n Integration Guide

## Overview
This guide explains how to integrate your AutoWriter application with n8n workflows for automated content generation and processing.

## 🚀 **Quick Start**

### 1. **Get Your API Key**
First, you need to generate an API key for n8n:

```bash
# Make a POST request to generate an API key (admin only)
POST /api/webhook/n8n/auth
Authorization: Bearer <your-session-token>
```

### 2. **Test the Webhook**
Test the webhook endpoint:

```bash
# Test the webhook is working
GET /api/webhook/n8n
```

### 3. **Send Content Generation Request**
Trigger content generation from n8n:

```bash
POST /api/webhook/n8n
Authorization: Bearer <your-api-key>
Content-Type: application/json

{
  "contentType": "blog",
  "topic": "AI Content Generation",
  "tone": "professional",
  "length": 2000,
  "targetAudience": "Developers",
  "keywords": ["AI", "content", "automation"],
  "customInstructions": "Focus on practical applications",
  "metadata": {
    "campaign": "n8n_integration",
    "priority": "high"
  }
}
```

## 📋 **Webhook Endpoints**

### **Main Webhook**
- **URL**: `/api/webhook/n8n`
- **Method**: `POST`
- **Purpose**: Trigger content generation
- **Authentication**: API Key in Authorization header

### **Callback Endpoint**
- **URL**: `/api/webhook/n8n/callback/{contentId}`
- **Method**: `POST`
- **Purpose**: Receive generation results
- **Usage**: n8n calls this when content is ready

### **Authentication**
- **URL**: `/api/webhook/n8n/auth`
- **Method**: `POST` (create key) / `GET` (list keys)
- **Purpose**: Manage API keys for n8n

## 🔑 **API Key Management**

### **Creating an API Key**
```typescript
// Admin only - creates a new API key for n8n
POST /api/webhook/n8n/auth
{
  // Automatically generates key with:
  // - Prefix: ak_n8n_
  // - Permissions: webhook:read, webhook:write, content:generate
  // - Rate limits: 100/min, 1000/hour, 10000/day
  // - Expires: 1 year from creation
}
```

### **Using the API Key**
```typescript
// Include in all webhook requests
headers: {
  'Authorization': 'Bearer ak_n8n_1234567890_abcdef123',
  'Content-Type': 'application/json'
}
```

## 📊 **Request/Response Format**

### **Content Generation Request**
```typescript
interface N8nWebhookPayload {
  contentType: 'blog' | 'newsletter' | 'article' | 'social';
  prompt?: string;
  topic?: string;
  tone?: string;
  length?: number;
  targetAudience?: string;
  keywords?: string[];
  customInstructions?: string;
  metadata?: {
    source?: string;
    campaign?: string;
    priority?: 'low' | 'medium' | 'high';
    [key: string]: any;
  };
}
```

### **Success Response**
```typescript
{
  "success": true,
  "message": "Content generation request received successfully",
  "data": {
    "contentId": "uuid-here",
    "status": "pending",
    "estimatedTime": 30,
    "webhookUrl": "/api/webhook/n8n/callback/uuid-here"
  }
}
```

### **Callback Payload (from AutoWriter to n8n)**
```typescript
interface N8nCallbackPayload {
  status: 'completed' | 'failed';
  content?: string;
  title?: string;
  summary?: string;
  wordCount?: number;
  tokensUsed?: number;
  generationTime?: number;
  error?: string;
  metadata?: {
    model?: string;
    cost?: number;
    quality?: number;
    [key: string]: any;
  };
}
```

## 🔄 **n8n Workflow Setup**

### **1. Webhook Trigger Node**
- **URL**: `https://yourdomain.com/api/webhook/n8n`
- **Method**: `POST`
- **Authentication**: Add your API key in headers

### **2. Data Processing**
- Parse the incoming webhook payload
- Extract content generation parameters
- Set up conditional logic for different content types

### **3. Content Generation**
- Send request to AutoWriter
- Handle the response and content ID
- Set up polling or callback handling

### **4. Callback Handling**
- Configure n8n to receive callbacks from AutoWriter
- Process generated content
- Store, forward, or process the content as needed

## 📝 **Example n8n Workflow**

### **Trigger: Webhook**
```json
{
  "name": "AutoWriter Webhook",
  "type": "n8n-nodes-base.webhook",
  "parameters": {
    "httpMethod": "POST",
    "path": "autowriter",
    "responseMode": "responseNode"
  }
}
```

### **Condition: Content Type**
```json
{
  "name": "If Blog",
  "type": "n8n-nodes-base.if",
  "parameters": {
    "conditions": {
      "string": [
        {
          "value1": "={{ $json.contentType }}",
          "operation": "equals",
          "value2": "blog"
        }
      ]
    }
  }
}
```

### **Set: Blog Prompt**
```json
{
  "name": "Set Blog Prompt",
  "type": "n8n-nodes-base.set",
  "parameters": {
    "values": {
      "string": [
        {
          "name": "prompt",
          "value": "Write a professional blog post about {{ $json.topic }} with {{ $json.tone }} tone, approximately {{ $json.length }} words, targeting {{ $json.targetAudience }}. Include keywords: {{ $json.keywords.join(', ') }}. {{ $json.customInstructions }}"
        }
      ]
    }
  }
}
```

### **HTTP Request: Generate Content**
```json
{
  "name": "Generate Content",
  "type": "n8n-nodes-base.httpRequest",
  "parameters": {
    "url": "https://yourdomain.com/api/webhook/n8n",
    "method": "POST",
    "authentication": "genericCredentialType",
    "genericAuthType": "httpHeaderAuth",
    "sendHeaders": true,
    "headerParameters": {
      "parameters": [
        {
          "name": "Authorization",
          "value": "Bearer {{ $vars.apiKey }}"
        },
        {
          "name": "Content-Type",
          "value": "application/json"
        }
      ]
    },
    "sendBody": true,
    "bodyParameters": {
      "parameters": [
        {
          "name": "contentType",
          "value": "={{ $json.contentType }}"
        },
        {
          "name": "prompt",
          "value": "={{ $json.prompt }}"
        },
        {
          "name": "topic",
          "value": "={{ $json.topic }}"
        },
        {
          "name": "tone",
          "value": "={{ $json.tone }}"
        },
        {
          "name": "length",
          "value": "={{ $json.length }}"
        },
        {
          "name": "targetAudience",
          "value": "={{ $json.targetAudience }}"
        },
        {
          "name": "keywords",
          "value": "={{ $json.keywords }}"
        },
        {
          "name": "customInstructions",
          "value": "={{ $json.customInstructions }}"
        }
      ]
    }
  }
}
```

## 🚨 **Error Handling**

### **Common Error Codes**
- `400`: Missing or invalid parameters
- `401`: Unauthorized (invalid API key)
- `403`: Forbidden (insufficient permissions)
- `429`: Rate limit exceeded
- `500`: Internal server error

### **Rate Limiting**
- **Per minute**: 100 requests
- **Per hour**: 1,000 requests
- **Per day**: 10,000 requests

### **Retry Logic**
Implement exponential backoff for failed requests:
```typescript
// Wait 1s, 2s, 4s, 8s, 16s between retries
const retryDelay = Math.min(1000 * Math.pow(2, retryCount), 30000);
```

## 🔒 **Security Considerations**

### **API Key Security**
- Store API keys securely in n8n credentials
- Rotate keys regularly
- Use environment variables for production

### **Webhook Security**
- Validate all incoming webhook payloads
- Implement request signing if needed
- Use HTTPS for all communications

### **Rate Limiting**
- Respect AutoWriter's rate limits
- Implement client-side rate limiting
- Monitor usage and adjust as needed

## 📈 **Monitoring & Analytics**

### **Track Usage**
- Monitor API key usage
- Track content generation success rates
- Monitor response times

### **Logs**
- All webhook requests are logged
- Check server logs for debugging
- Monitor callback success rates

## 🚀 **Next Steps**

1. **Test the integration** with simple webhook calls
2. **Set up your n8n workflow** using the examples above
3. **Configure callbacks** for content delivery
4. **Monitor and optimize** the integration
5. **Scale up** as needed

## 🆘 **Support**

If you encounter issues:
1. Check the server logs for error messages
2. Verify your API key is valid and active
3. Ensure you're within rate limits
4. Check the webhook endpoint status

---

**Happy automating! 🎉**
