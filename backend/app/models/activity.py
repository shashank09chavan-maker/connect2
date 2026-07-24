from __future__ import annotations

import uuid
from datetime import date, datetime, time

from sqlalchemy import (
    Date,
    DateTime,
    Enum,
    Float,
    ForeignKey,
    Integer,
    String,
    Text,
    Time,
)
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.enums import (
    ActivityStatus,
    ActivityType,
    ActivityVisibility,
)
from app.db.database import Base, TimestampMixin


class Activity(Base, TimestampMixin):
    __tablename__ = "activities"

    id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        primary_key=True,
        default=uuid.uuid4,
    )

    creator_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("users.id", ondelete="CASCADE"),
        nullable=False,
    )

    title: Mapped[str] = mapped_column(
        String(150),
        nullable=False,
    )

    description: Mapped[str] = mapped_column(
        Text,
        nullable=False,
    )

    activity_type: Mapped[ActivityType] = mapped_column(
        Enum(ActivityType),
        nullable=False,
    )

    venue_name: Mapped[str] = mapped_column(
        String(150),
        nullable=False,
    )

    address: Mapped[str | None] = mapped_column(
        String(255),
        nullable=True,
    )

    city: Mapped[str] = mapped_column(
        String(100),
        nullable=False,
    )

    state: Mapped[str] = mapped_column(
        String(100),
        nullable=False,
    )

    pincode: Mapped[str] = mapped_column(
        String(10),
        nullable=False,
    )

    latitude: Mapped[float] = mapped_column(
        Float,
        nullable=False,
    )

    longitude: Mapped[float] = mapped_column(
        Float,
        nullable=False,
    )

    activity_date: Mapped[date] = mapped_column(
        Date,
        nullable=False,
    )

    activity_time: Mapped[time] = mapped_column(
        Time,
        nullable=False,
    )

    join_deadline: Mapped[datetime | None] = mapped_column(
        DateTime(timezone=True),
        nullable=True,
    )

    max_participants: Mapped[int] = mapped_column(
        Integer,
        default=10,
        nullable=False,
    )

    current_participants: Mapped[int] = mapped_column(
        Integer,
        default=0,
        nullable=False,
    )

    visibility: Mapped[ActivityVisibility] = mapped_column(
        Enum(ActivityVisibility),
        default=ActivityVisibility.PUBLIC,
        nullable=False,
    )

    status: Mapped[ActivityStatus] = mapped_column(
        Enum(ActivityStatus),
        default=ActivityStatus.ACTIVE,
        nullable=False,
    )

    image_url: Mapped[str | None] = mapped_column(
        String(500),
        nullable=True,
    )

    creator: Mapped["User"] = relationship(
        "User",
        back_populates="activities",
    )

    participants: Mapped[list["ActivityParticipant"]] = relationship(
        "ActivityParticipant",
        back_populates="activity",
        cascade="all, delete-orphan",
    )