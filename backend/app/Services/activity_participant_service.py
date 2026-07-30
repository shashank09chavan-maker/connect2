from __future__ import annotations

import uuid

from fastapi import HTTPException, status
from sqlalchemy.orm import Session

from app.core.enums import JoinRequestStatus
from app.models.activity_participant import ActivityParticipant
from app.models.user import User
from app.repositories.activity_participant_repository import (
    ActivityParticipantRepository,
)
from app.repositories.activity_repository import ActivityRepository


class ActivityParticipantService:

    def __init__(self, db: Session):
        self.db = db
        self.activity_repository = ActivityRepository(db)
        self.participant_repository = ActivityParticipantRepository(db)

    def join_activity(
        self,
        activity_id: uuid.UUID,
        current_user: User,
    ):

        activity = self.activity_repository.get_by_id(activity_id)

        if activity is None:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Activity not found.",
            )

        existing = self.participant_repository.get_by_activity_and_user(
            activity_id,
            current_user.id,
        )

        if existing:
            raise HTTPException(
                status_code=status.HTTP_400_BAD_REQUEST,
                detail="You have already joined or requested this activity.",
            )

        participant = ActivityParticipant(
            activity_id=activity.id,
            user_id=current_user.id,
            status=JoinRequestStatus.PENDING,
        )

        return self.participant_repository.create(participant)