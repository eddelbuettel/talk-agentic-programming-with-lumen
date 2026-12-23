#!/bin/bash

curl -s https://lumen.computes.illinois.edu/v1/chat/completions \
  -H "Authorization: Bearer $LUMEN_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "'"$LUMEN_MODEL"'",
    "messages": [{
       "role": "user",
       "content": "What is the cube root of 125? Give a brief answer."
    }]
  }' | jq '.choices[0].message'
