from __future__ import annotations

import uuid

from sqlalchemy.orm import Session

from app.core.enums import JoinRequestStatus
from app.models.activity_participant import ActivityParticipant


class ActivityParticipantRepository:
    def __init__(self, db: Session):
        self.db = db

    def create(
        self,
        participant: ActivityParticipant,
    ) -> ActivityParticipant:

        self.db.add(participant)
        self.db.commit()
        self.db.refresh(participant)

        return participant

    def get_by_activity_and_user(
        self,
        activity_id: uuid.UUID,
        user_id: uuid.UUID,
    ) -> ActivityParticipant | None:

        return (
            self.db.query(ActivityParticipant)
            .filter(
                ActivityParticipant.activity_id == activity_id,
                ActivityParticipant.user_id == user_id,
            )
            .first()
        )

    def get_participants(
        self,
        activity_id: uuid.UUID,
    ) -> list[ActivityParticipant]:

        return (
            self.db.query(ActivityParticipant)
            .filter(
                ActivityParticipant.activity_id == activity_id,
                ActivityParticipant.status == JoinRequestStatus.ACCEPTED,
            )
            .all()
        )

    def get_pending_requests(
        self,
        activity_id: uuid.UUID,
    ) -> list[ActivityParticipant]:

        return (
            self.db.query(ActivityParticipant)
            .filter(
                ActivityParticipant.activity_id == activity_id,
                ActivityParticipant.status == JoinRequestStatus.PENDING,
            )
            .all()
        )

    def update(
        self,
        participant: ActivityParticipant,
    ) -> ActivityParticipant:

        self.db.commit()
        self.db.refresh(participant)

        return participant

    def delete(
        self,
        participant: ActivityParticipant,
    ) -> None:

        self.db.delete(participant)
        self.db.commit()