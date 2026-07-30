from __future__ import annotations

import uuid

from sqlalchemy import ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.enums import JoinRequestStatus
from app.db.database import Base, TimestampMixin
from sqlalchemy import Enum


class ActivityParticipant(Base, TimestampMixin):
    __tablename__ = "activity_participants"

    id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        primary_key=True,
        default=uuid.uuid4,
    )

    activity_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("activities.id", ondelete="CASCADE"),
        nullable=False,
    )

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("users.id", ondelete="CASCADE"),
        nullable=False,
    )

    status: Mapped[JoinRequestStatus] = mapped_column(
        Enum(JoinRequestStatus),
        default=JoinRequestStatus.PENDING,
        nullable=False,
    )

    activity = relationship(
        "Activity",
        back_populates="participants",
    )

    user = relationship(
        "User",
        back_populates="joined_activities",
    )