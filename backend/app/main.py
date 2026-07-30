from fastapi import FastAPI
from sqlalchemy import text

from app.api.users import router as user_router
from app.core.config import settings
from app.db.database import engine
from app.api.activity import router as activity_router
from app.auth.firebase import initialize_firebase
from app.api.activity_participant import (
    router as activity_participant_router,
)
from app.api.auth import router as auth_router

# Import models so SQLAlchemy registers them
import app.models.user
import app.models.activity

initialize_firebase()

app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
)
app.include_router(activity_participant_router)

# API v1 Routes
app.include_router(
    user_router,
    prefix="/api/v1",
    tags=["Users"],
)

app.include_router(
    activity_router,
    prefix="/api/v1",
)
app.include_router(
    auth_router,
    prefix="/api/v1",
)

@app.get("/", tags=["Root"])
def root():
    return {
        "app": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "message": "Welcome to Connect 🚀",
    }


@app.get("/health", tags=["Health"])
def health():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))

        return {
            "status": "healthy",
            "database": "connected",
        }

    except Exception as e:
        return {
            "status": "error",
            "database": str(e),
        }