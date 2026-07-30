from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.orm import Session

from app.auth.security import verify_firebase_token
from app.db.database import get_db
from app.models.user import User
from app.repositories.user_repository import UserRepository

security = HTTPBearer()


def get_current_user(
    credentials: HTTPAuthorizationCredentials = Depends(security),
    db: Session = Depends(get_db),
) -> User:
    """
    Get the currently authenticated user.
    Creates a new user automatically on first login.
    """

    id_token = credentials.credentials

    decoded_token = verify_firebase_token(id_token)

    firebase_uid = decoded_token["uid"]
    email = decoded_token.get("email")
    name = decoded_token.get("name", "Connect User")

    user = UserRepository.get_by_firebase_uid(db, firebase_uid)

    if user:
        return user

    if not email:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Email not found in Firebase token.",
        )

    user = UserRepository.create_from_firebase(
        db=db,
        firebase_uid=firebase_uid,
        email=email,
        name=name,
    )

    return user