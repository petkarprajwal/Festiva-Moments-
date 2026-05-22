#!/bin/bash

echo "🎉 Starting Festiva AI Event Planner..."
echo ""
cd "$(dirname "$0")"

echo "📦 Installing dependencies..."
npm install
if [ $? -ne 0 ]; then
  echo "npm install failed"
  exit 1
fi

echo "🚀 Starting frontend and backend together..."
npm run dev
