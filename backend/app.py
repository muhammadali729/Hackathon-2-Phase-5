# backend/app.py
from app.main import app

# This file serves as the entry point for Hugging Face Spaces
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=7860)