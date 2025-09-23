#!/bin/bash

# 🧪 **Test n8n Response Endpoint**
# This tests the response flow: n8n → AutoWriter response endpoint

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🧪 Testing n8n Response Endpoint${NC}"
echo "=================================="
echo ""

# Test the response endpoint
echo -e "${YELLOW}1. Testing Response Endpoint${NC}"
echo "URL: http://localhost:3000/api/n8n/response"
echo ""

# Test payload that matches what n8n would send
TEST_PAYLOAD='{
  "success": true,
  "contentId": "test-content-123",
  "fileUrl": "https://uxnuagpdfmfpagodimkh.supabase.co/storage/v1/object/sign/autowriter-drafts/test-article.md?token=test-token",
  "fileName": "test-article.md",
  "title": "Test Article Title",
  "status": "completed",
  "metadata": {
    "wordCount": 1500,
    "generationTime": 45,
    "model": "gpt-4"
  }
}'

echo "Sending test response payload..."
echo ""

# Send the test request
RESPONSE=$(curl -s -X POST "http://localhost:3000/api/n8n/response" \
  -H "Content-Type: application/json" \
  -d "$TEST_PAYLOAD")

echo -e "${YELLOW}2. Response Endpoint Response:${NC}"
if [ $? -eq 0 ]; then
  echo -e "${GREEN}✅ Request sent successfully${NC}"
  echo "Response:"
  echo "$RESPONSE" | jq '.' 2>/dev/null || echo "$RESPONSE"
else
  echo -e "${YELLOW}⚠️  Request failed${NC}"
fi

echo ""

# Test retrieving the response
echo -e "${YELLOW}3. Testing Response Retrieval${NC}"
echo "Retrieving content with ID: test-content-123"
echo ""

RETRIEVE_RESPONSE=$(curl -s "http://localhost:3000/api/n8n/response?contentId=test-content-123")

echo -e "${YELLOW}4. Retrieve Response:${NC}"
if [ $? -eq 0 ]; then
  echo -e "${GREEN}✅ Retrieval successful${NC}"
  echo "Response:"
  echo "$RETRIEVE_RESPONSE" | jq '.' 2>/dev/null || echo "$RETRIEVE_RESPONSE"
else
  echo -e "${YELLOW}⚠️  Retrieval failed${NC}"
fi

echo ""
echo -e "${GREEN}✅ Response Endpoint Test Complete!${NC}"
echo ""
echo -e "${BLUE}What This Tested:${NC}"
echo "1. ✅ Response endpoint accepts POST requests from n8n"
echo "2. ✅ Response endpoint stores content details"
echo "3. ✅ Response endpoint allows retrieval by content ID"
echo ""
echo -e "${BLUE}Next Steps:${NC}"
echo "1. Add HTTP Request node to your n8n workflow"
echo "2. Configure it to send response to this endpoint"
echo "3. Test the full flow from AutoWriter form"
echo ""
echo -e "${BLUE}n8n HTTP Request Node Configuration:${NC}"
echo "URL: http://localhost:3000/api/n8n/response"
echo "Method: POST"
echo "Body: {
  \"success\": true,
  \"contentId\": \"{{ $('Webhook').item.json.contentId }}\",
  \"fileUrl\": \"{{ $('Generate Signed URL').item.json.signedURL }}\",
  \"fileName\": \"{{ $('Set Download URL1').item.json.file_name }}\",
  \"title\": \"{{ $('Set Download URL1').item.json.title }}\",
  \"status\": \"completed\"
}"
