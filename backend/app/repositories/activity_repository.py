from __future__ import annotations

import uuid

from sqlalchemy.orm import Session

from app.models.user import User
from app.models.activity import Activity
from app.schemas.activity import ActivityCreate, ActivityUpdate


class ActivityRepository:
    def __init__(self, db: Session):
        self.db = db

    def create(
    self,
    activity: ActivityCreate,
    current_user: User,
) -> Activity:

     activity_data = activity.model_dump()

     activity_data["creator_id"] = current_user.id

     db_activity = Activity(**activity_data)

     self.db.add(db_activity)
     self.db.commit()
     self.db.refresh(db_activity)

     return db_activity

    def get_by_id(self, activity_id: uuid.UUID) -> Activity | None:
        return (
            self.db.query(Activity)
            .filter(Activity.id == activity_id)
            .first()
        )

    def get_all(self) -> list[Activity]:
        return (
            self.db.query(Activity)
            .order_by(Activity.created_at.desc())
            .all()
        )

    def update(
        self,
        db_activity: Activity,
        activity: ActivityUpdate,
    ) -> Activity:

        update_data = activity.model_dump(exclude_unset=True)

        for key, value in update_data.items():
            setattr(db_activity, key, value)

        self.db.commit()
        self.db.refresh(db_activity)

        return db_activity

    def delete(self, db_activity: Activity) -> None:
        self.db.delete(db_activity)
        self.db.commit()

    def get_by_creator(
        self,
        creator_id: uuid.UUID,
    ) -> list[Activity]:
        return (
            self.db.query(Activity)
            .filter(Activity.creator_id == creator_id)
            .order_by(Activity.created_at.desc())
            .all()
        )