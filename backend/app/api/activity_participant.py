from __future__ import annotations

import uuid

from fastapi import APIRouter, Depends, status
from sqlalchemy.orm import Session

from app.auth.dependencies import get_current_user
from app.db.database import get_db
from app.models.user import User
from app.services.activity_participant_service import (
    ActivityParticipantService,
)
from app.schemas.activity_participant import ParticipantResponse

router = APIRouter(
    prefix="/activities",
    tags=["Activity Participants"],
)


@router.post(
    "/{activity_id}/join",
    response_model=ParticipantResponse,
    status_code=status.HTTP_201_CREATED,
)
def join_activity(
    activity_id: uuid.UUID,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    service = ActivityParticipantService(db)

    return service.join_activity(
        activity_id=activity_id,
        current_user=current_user,
    )
