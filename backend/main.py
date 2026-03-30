from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from dotenv import load_dotenv

# Import local modules
from .logger import setup_logger, logger
from .api import conversations, settings, models

# Load environment variables
load_dotenv()

# Initialize logger
setup_logger()

# Initialize FastAPI app
app = FastAPI(title="LLM Council Plus API")

# Configure CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # In production, specify actual origins
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(conversations.router)
app.include_router(settings.router)
app.include_router(models.router)

@app.get("/")
async def root():
    """Health check endpoint."""
    return {"status": "ok", "service": "LLM Council API"}

if __name__ == "__main__":
    import uvicorn
    logger.info("Starting LLM Council Plus Backend...")
    uvicorn.run(app, host="0.0.0.0", port=8001)
