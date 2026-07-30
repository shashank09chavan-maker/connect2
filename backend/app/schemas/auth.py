from pydantic import BaseModel

from app.schemas.user import UserResponse


class FirebaseLoginRequest(BaseModel):
    id_token: str


class TokenResponse(BaseModel):
    access_token: str
    token_type: str
    user: UserResponse