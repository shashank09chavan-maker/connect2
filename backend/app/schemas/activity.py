from __future__ import annotations

import uuid
from datetime import date, datetime, time
from typing import Optional

from pydantic import BaseModel, ConfigDict

from app.core.enums import (
    ActivityStatus,
    ActivityType,
    ActivityVisibility,
)


class ActivityBase(BaseModel):
    title: str
    description: str

    activity_type: ActivityType

    venue_name: str
    address: Optional[str] = None

    city: str
    state: str
    pincode: str

    latitude: float
    longitude: float

    activity_date: date
    activity_time: time

    join_deadline: Optional[datetime] = None

    max_participants: int = 10

    visibility: ActivityVisibility = ActivityVisibility.PUBLIC

    image_url: Optional[str] = None


class ActivityCreate(ActivityBase):
    creator_id: uuid.UUID


class ActivityUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None

    activity_type: Optional[ActivityType] = None

    venue_name: Optional[str] = None
    address: Optional[str] = None

    city: Optional[str] = None
    state: Optional[str] = None
    pincode: Optional[str] = None

    latitude: Optional[float] = None
    longitude: Optional[float] = None

    activity_date: Optional[date] = None
    activity_time: Optional[time] = None

    join_deadline: Optional[datetime] = None

    max_participants: Optional[int] = None

    visibility: Optional[ActivityVisibility] = None

    image_url: Optional[str] = None

    status: Optional[ActivityStatus] = None


class ActivityResponse(ActivityBase):
    id: uuid.UUID

    creator_id: uuid.UUID

    current_participants: int

    status: ActivityStatus

    created_at: datetime
    updated_at: datetime

    model_config = ConfigDict(from_attributes=True)