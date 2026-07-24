from __future__ import annotations

import uuid
from datetime import datetime, timezone

from fastapi import HTTPException, status
from sqlalchemy.orm import Session

from app.repositories.activity_repository import ActivityRepository
from app.schemas.activity import ActivityCreate, ActivityUpdate
from app.models.activity import Activity
from app.models.activity_participant import ActivityParticipant
from app.core.enums import JoinRequestStatus


class ActivityService:
    def __init__(self, db: Session):
        self.db = db
        self.repository = ActivityRepository(db)

    def create_activity(self, activity: ActivityCreate):

        # Activity date cannot be in the past
        if activity.activity_date < datetime.now().date():
            raise HTTPException(
                status_code=status.HTTP_400_BAD_REQUEST,
                detail="Activity date cannot be in the past.",
            )

        # Join deadline cannot be after activity starts
        if activity.join_deadline:

            activity_datetime = datetime.combine(
                activity.activity_date,
                activity.activity_time,
            )

            if activity.join_deadline.replace(tzinfo=None) > activity_datetime:
                raise HTTPException(
                    status_code=status.HTTP_400_BAD_REQUEST,
                    detail="Join deadline must be before activity starts.",
                )

        if activity.max_participants <= 0:
            raise HTTPException(
                status_code=status.HTTP_400_BAD_REQUEST,
                detail="Maximum participants must be greater than zero.",
            )

        db_activity = self.repository.create(activity)

        creator_participant = ActivityParticipant(
            activity_id=db_activity.id,
            user_id=activity.creator_id,
            status=JoinRequestStatus.ACCEPTED,
        )

        self.db.add(creator_participant)

        db_activity.current_participants = 1

        self.db.commit()
        self.db.refresh(db_activity)

        return db_activity

    def get_activity(self, activity_id: uuid.UUID):

        activity = self.repository.get_by_id(activity_id)

        if not activity:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Activity not found.",
            )

        return activity

    def get_all_activities(self):
        return self.repository.get_all()

    def get_creator_activities(self, creator_id: uuid.UUID):
        return self.repository.get_by_creator(creator_id)

    def update_activity(
        self,
        activity_id: uuid.UUID,
        activity: ActivityUpdate,
    ):

        db_activity = self.repository.get_by_id(activity_id)

        if not db_activity:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Activity not found.",
            )

        return self.repository.update(
            db_activity,
            activity,
        )

    def delete_activity(self, activity_id: uuid.UUID):

        db_activity = self.repository.get_by_id(activity_id)

        if not db_activity:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Activity not found.",
            )

        self.repository.delete(db_activity)

        return {"message": "Activity deleted successfully."}