#!/bin/bash

# Deployment script for Event-Driven Todo Application
# This script helps automate the deployment process to Vercel and Hugging Face

echo "🚀 Event-Driven Todo Application Deployment Script"
echo "==================================================="

# Function to display usage
usage() {
    echo "Usage: $0 [frontend|backend|both]"
    echo "  frontend - Deploy only the frontend to Vercel"
    echo "  backend  - Deploy only the backend to Hugging Face"
    echo "  both     - Deploy both frontend and backend"
    exit 1
}

# Check if argument is provided
if [ $# -eq 0 ]; then
    usage
fi

# Function to deploy frontend to Vercel
deploy_frontend() {
    echo "📱 Deploying Frontend to Vercel..."
    cd frontend

    # Check if vercel CLI is installed
    if ! command -v vercel &> /dev/null; then
        echo "📦 Installing Vercel CLI..."
        npm install -g vercel
    fi

    # Deploy to Vercel
    echo "📤 Deploying frontend..."
    vercel --prod --cwd .

    echo "✅ Frontend deployment completed!"
    cd ..
}

# Function to deploy backend to Hugging Face
deploy_backend() {
    echo "⚙️ Deploying Backend to Hugging Face..."
    echo "📋 Please follow these steps manually:"
    echo "   1. Go to https://huggingface.co/spaces"
    echo "   2. Click 'Create new Space'"
    echo "   3. Choose 'Docker' SDK"
    echo "   4. Link to your GitHub repository"
    echo "   5. Use the Dockerfile.backend for deployment"
    echo "   6. Set environment variables (DATABASE_URL, COHERE_API_KEY)"
    echo ""
    echo "Alternatively, you can:"
    echo "   1. Create a new Space from the Docker image"
    echo "   2. Use the existing Dockerfile.backend"
    echo "   3. Configure environment variables in Space settings"

    echo "✅ Backend deployment instructions provided!"
}

# Main deployment logic
case $1 in
    "frontend")
        deploy_frontend
        ;;
    "backend")
        deploy_backend
        ;;
    "both")
        echo "🔄 Deploying both frontend and backend..."
        deploy_frontend
        deploy_backend
        ;;
    *)
        usage
        ;;
esac

echo ""
echo "🎉 Deployment process completed!"
echo "🌐 Your application should now be live on Vercel and Hugging Face"
echo ""
echo "📋 Remember to update your frontend's NEXT_PUBLIC_API_URL to point to your deployed backend"