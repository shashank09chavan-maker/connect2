from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, status
from sqlalchemy.orm import Session

from app.db.database import get_db
from app.schemas.activity import (
    ActivityCreate,
    ActivityUpdate,
    ActivityResponse,
)
from app.services.activity_service import ActivityService

router = APIRouter(prefix="/activities", tags=["Activities"])


@router.post(
    "/",
    response_model=ActivityResponse,
    status_code=status.HTTP_201_CREATED,
)
def create_activity(
    activity: ActivityCreate,
    db: Session = Depends(get_db),
):
    service = ActivityService(db)
    return service.create_activity(activity)


@router.get(
    "/",
    response_model=list[ActivityResponse],
)
def get_all_activities(
    db: Session = Depends(get_db),
):
    service = ActivityService(db)
    return service.get_all_activities()


@router.get(
    "/{activity_id}",
    response_model=ActivityResponse,
)
def get_activity(
    activity_id: uuid.UUID,
    db: Session = Depends(get_db),
):
    service = ActivityService(db)
    return service.get_activity(activity_id)


@router.put(
    "/{activity_id}",
    response_model=ActivityResponse,
)
def update_activity(
    activity_id: uuid.UUID,
    activity: ActivityUpdate,
    db: Session = Depends(get_db),
):
    service = ActivityService(db)
    return service.update_activity(
        activity_id,
        activity,
    )


@router.delete(
    "/{activity_id}",
)
def delete_activity(
    activity_id: uuid.UUID,
    db: Session = Depends(get_db),
):
    service = ActivityService(db)
    return service.delete_activity(activity_id)