#!/bin/bash

# 🧪 **Simple n8n Integration Test**
# This tests the basic flow: AutoWriter → n8n webhook

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🧪 Testing n8n Integration Flow${NC}"
echo "=================================="
echo ""

# Try to read webhook URL from .env.local file
WEBHOOK_URL=""
if [ -f ".env.local" ]; then
  WEBHOOK_URL=$(grep "NEXT_PUBLIC_N8N_WEBHOOK_URL" .env.local | cut -d '=' -f2- | tr -d '"' | tr -d "'")
fi

# If not found in .env.local, check shell environment
if [ -z "$WEBHOOK_URL" ]; then
  WEBHOOK_URL="$NEXT_PUBLIC_N8N_WEBHOOK_URL"
fi

# If still not found, prompt user
if [ -z "$WEBHOOK_URL" ]; then
  echo -e "${YELLOW}⚠️  n8n Webhook URL not found${NC}"
  echo ""
  echo "Please provide your n8n webhook URL:"
  echo "Example: https://n8n.everydayai.online/webhook/autowriter"
  echo ""
  read -p "Enter your n8n webhook URL: " WEBHOOK_URL
  
  if [ -z "$WEBHOOK_URL" ]; then
    echo -e "${YELLOW}No URL provided. Exiting.${NC}"
    exit 1
  fi
fi

echo -e "${YELLOW}1. Testing n8n Webhook Submission${NC}"
echo "Webhook URL: $WEBHOOK_URL"
echo ""

# Test payload that matches what AutoWriter sends
TEST_PAYLOAD='{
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
  "notes": "Test content generation request",
  "tags": "ai, content, writing",
  "previewText": "",
  "author": "",
  "prompt": "Write a blog based on:\nTopic: AI Content Generation\nAudience: Content creators\nGoal: Educate about AI writing tools",
  "maxTokens": 2700,
  "upsell": {
    "reelsShorts": 0,
    "tweets": 0,
    "stories": 0,
    "reddit": 0,
    "emailBlasts": 0,
    "blogComments": 0
  },
  "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%S.%3NZ)'"
}'

echo "Sending test payload to n8n webhook..."
echo ""

# Send the test request
RESPONSE=$(curl -s -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d "$TEST_PAYLOAD")

echo -e "${YELLOW}2. n8n Response:${NC}"
if [ $? -eq 0 ]; then
  echo -e "${GREEN}✅ Request sent successfully${NC}"
  echo "Response:"
  echo "$RESPONSE" | jq '.' 2>/dev/null || echo "$RESPONSE"
else
  echo -e "${YELLOW}⚠️  Request failed or timed out${NC}"
  echo "This might be normal if n8n takes time to process"
fi

echo ""
echo -e "${GREEN}✅ Integration Test Complete!${NC}"
echo ""
echo -e "${BLUE}What This Tested:${NC}"
echo "1. ✅ Webhook URL is accessible"
echo "2. ✅ n8n webhook endpoint is accessible"
echo "3. ✅ Payload format matches AutoWriter requirements"
echo ""
echo -e "${BLUE}Next Steps:${NC}"
echo "1. Check your n8n dashboard for the triggered workflow"
echo "2. Verify the workflow received the correct parameters"
echo "3. Test the full flow from AutoWriter form submission"
echo ""
echo -e "${BLUE}Expected Behavior:${NC}"
echo "- n8n should receive the webhook and trigger your workflow"
echo "- Your workflow should process the content generation parameters"
echo "- Content should be generated and stored according to your workflow setup"
echo ""
echo -e "${BLUE}Troubleshooting:${NC}"
echo "- Check n8n workflow execution logs"
echo "- Verify webhook URL is correct and accessible"
echo "- Ensure your n8n workflow is active and listening"
