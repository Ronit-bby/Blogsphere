#!/bin/bash

echo "🚀 BlogSphere Quick Start Script"
echo "================================"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first:"
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js is installed"

# Check if Firebase CLI is installed
if ! command -v firebase &> /dev/null; then
    echo "📦 Installing Firebase CLI..."
    npm install -g firebase-tools
else
    echo "✅ Firebase CLI is already installed"
fi

# Check if user is logged in to Firebase
if ! firebase projects:list &> /dev/null; then
    echo "🔐 Please log in to Firebase..."
    firebase login
else
    echo "✅ Already logged in to Firebase"
fi

echo ""
echo "🎯 Next Steps:"
echo "1. Update firebase-config.js with your Firebase project details"
echo "2. Run: firebase init"
echo "3. Run: firebase deploy"
echo ""
echo "📖 See DEPLOYMENT-GUIDE.md for detailed instructions"
echo ""
echo "✨ Happy blogging!"
