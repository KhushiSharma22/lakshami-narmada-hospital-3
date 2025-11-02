#!/bin/bash

# Deployment script for Vercel
# This script helps you deploy your application to Vercel

echo "🚀 Lakshami Narmada Hospital - Vercel Deployment Script"
echo "========================================================"
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null
then
    echo "❌ Vercel CLI is not installed."
    echo "📦 Installing Vercel CLI..."
    npm install -g vercel
    if [ $? -ne 0 ]; then
        echo "❌ Failed to install Vercel CLI. Please install it manually:"
        echo "   npm install -g vercel"
        exit 1
    fi
    echo "✅ Vercel CLI installed successfully!"
    echo ""
fi

# Check if user is logged in to Vercel
echo "🔐 Checking Vercel authentication..."
vercel whoami &> /dev/null
if [ $? -ne 0 ]; then
    echo "❌ You are not logged in to Vercel."
    echo "🔑 Please login to Vercel:"
    vercel login
    if [ $? -ne 0 ]; then
        echo "❌ Login failed. Please try again."
        exit 1
    fi
fi

echo "✅ Authenticated with Vercel"
echo ""

# Check if .env file exists
if [ ! -f "backend/.env" ] && [ ! -f ".env" ]; then
    echo "⚠️  Warning: No .env file found!"
    echo "📝 Please make sure to set environment variables in Vercel:"
    echo "   - MONGO_URL"
    echo "   - DB_NAME"
    echo "   - CORS_ORIGINS"
    echo ""
fi

# Ask user which deployment type
echo "📦 Select deployment type:"
echo "1) Preview deployment (for testing)"
echo "2) Production deployment"
read -p "Enter your choice (1 or 2): " choice

case $choice in
    1)
        echo ""
        echo "🔨 Deploying to preview environment..."
        vercel
        ;;
    2)
        echo ""
        echo "🔨 Deploying to production..."
        vercel --prod
        ;;
    *)
        echo "❌ Invalid choice. Exiting."
        exit 1
        ;;
esac

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Deployment successful!"
    echo "🌐 Your application is now live!"
    echo ""
    echo "📋 Next steps:"
    echo "   1. Set environment variables in Vercel dashboard if not already done"
    echo "   2. Test your application"
    echo "   3. Configure custom domain (optional)"
    echo ""
    echo "📚 For more information, see VERCEL_DEPLOYMENT_GUIDE.md"
else
    echo ""
    echo "❌ Deployment failed. Please check the error messages above."
    echo "💡 Common issues:"
    echo "   - Missing dependencies in package.json or requirements.txt"
    echo "   - Build errors in frontend or backend"
    echo "   - Incorrect vercel.json configuration"
    echo ""
    echo "📚 For troubleshooting, see VERCEL_DEPLOYMENT_GUIDE.md"
    exit 1
fi
