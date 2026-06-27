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


class UserResponse(BaseModel):
    id: int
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

    model_config = ConfigDict(from_attributes=True)