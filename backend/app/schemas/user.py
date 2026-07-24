import uuid
from pydantic import BaseModel, EmailStr, ConfigDict
from typing import Optional


class UserCreate(BaseModel):
    name: str
    email: EmailStr
    phone: Optional[str] = None
    bio: Optional[str] = None
    profile_picture: Optional[str] = None

    city: Optional[str] = None
    state: Optional[str] = None
    pincode: Optional[str] = None

    latitude: Optional[float] = None
    longitude: Optional[float] = None

class UserUpdate(BaseModel):
    name: str | None = None
    phone: str | None = None
    bio: str | None = None
    profile_picture: str | None = None

    city: str | None = None
    state: str | None = None
    pincode: str | None = None

    latitude: float | None = None
    longitude: float | None = None


class UserResponse(BaseModel):
    id: uuid.UUID
    firebase_uid: Optional[str] = None

    name: str
    email: EmailStr

    phone: Optional[str] = None
    bio: Optional[str] = None
    profile_picture: Optional[str] = None

    city: Optional[str] = None
    state: Optional[str] = None
    pincode: Optional[str] = None

    latitude: Optional[float] = None
    longitude: Optional[float] = None

    is_verified: bool
    is_active: bool
    is_admin: bool

    model_config = ConfigDict(from_attributes=True)