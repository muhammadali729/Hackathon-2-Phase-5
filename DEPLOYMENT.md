# Deployment Guide

This guide explains how to deploy the Event-Driven Todo Application to Vercel (frontend) and Hugging Face (backend).

## Frontend Deployment to Vercel

### Step 1: Prepare the frontend for Vercel deployment
The frontend is already configured as a Next.js app in the `frontend/` directory.

### Step 2: Deploy to Vercel
1. Go to [vercel.com](https://vercel.com) and sign up/log in
2. Click "New Project" → "Import Git Repository"
3. Connect to your GitHub repository
4. Select the `frontend` directory as the root
5. Set the build command to: `npm run build`
6. Set environment variables:
   - `NEXT_PUBLIC_API_URL`: Your backend URL (e.g., `https://your-backend.hf.space`)

## Backend Deployment to Hugging Face Spaces

### Step 1: Prepare the backend for Hugging Face deployment
The backend is configured as a FastAPI application in the `backend/` directory.

### Step 2: Deploy to Hugging Face
1. Go to [huggingface.co/spaces](https://huggingface.co/spaces)
2. Click "Create new Space"
3. Choose "Docker" SDK
4. Set visibility to public or private
5. Link to your GitHub repository
6. Use the existing `Dockerfile.backend` for deployment
7. Set environment variables:
   - `DATABASE_URL`: Your database connection string
   - `COHERE_API_KEY`: Your Cohere API key for AI features

### Step 3: Environment Variables
Make sure to set up the following environment variables:
- **Backend (Hugging Face)**:
  - `DATABASE_URL`: Your database connection string
  - `COHERE_API_KEY`: Your Cohere API key for AI features
- **Frontend (Vercel)**:
  - `NEXT_PUBLIC_API_URL`: URL of your deployed backend

## Alternative: Manual Deployment

### Backend Manual Deployment
1. Clone the repository
2. Navigate to the backend directory
3. Build and run the Docker container:
   ```bash
   cd backend
   docker build -t todo-backend .
   docker run -p 8000:8000 todo-backend
   ```

### Frontend Manual Deployment
1. Clone the repository
2. Navigate to the frontend directory
3. Build and run the application:
   ```bash
   cd frontend
   npm install
   npm run build
   npm start
   ```

## Architecture Overview

- **Frontend**: Next.js application hosted on Vercel
- **Backend**: FastAPI application with Dapr integration hosted on Hugging Face
- **Database**: PostgreSQL (external or managed service)
- **AI Integration**: Cohere API for intelligent task management
- **Event Streaming**: Kafka/Dapr for event-driven architecture

## Troubleshooting

### Common Issues:
1. **Database Connection**: Ensure your DATABASE_URL is correctly configured
2. **API Keys**: Make sure COHERE_API_KEY is set in the backend environment
3. **CORS Issues**: Verify that your frontend URL is allowed in the backend CORS settings
4. **Port Configuration**: Backend runs on port 8000, Frontend on port 3000

### Health Checks:
- Backend health: `GET /health` endpoint
- Frontend: Access the deployed URL to verify functionality