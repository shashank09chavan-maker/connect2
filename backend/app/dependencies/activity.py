from fastapi import Depends
from sqlalchemy.orm import Session

from app.db.database import get_db
from app.services.activity_service import ActivityService


def get_activity_service(
    db: Session = Depends(get_db),
) -> ActivityService:
    return ActivityService(db)