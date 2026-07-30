from sqlalchemy.orm import Session

from app.auth.jwt import create_access_token
from app.auth.security import verify_firebase_token
from app.repositories.user_repository import UserRepository


class AuthService:

    @staticmethod
    def firebase_login(db: Session, id_token: str):
        """
        Verify Firebase token, create user if necessary,
        and return an application JWT.
        """

        decoded = verify_firebase_token(id_token)

        firebase_uid = decoded["uid"]
        email = decoded.get("email", "")
        name = decoded.get("name", "Connect User")

        user = UserRepository.get_by_firebase_uid(
            db,
            firebase_uid,
        )

        if user is None:
            user = UserRepository.create_from_firebase(
                db=db,
                firebase_uid=firebase_uid,
                email=email,
                name=name,
            )

        access_token = create_access_token(
            subject=str(user.id),
        )

        return {
            "access_token": access_token,
            "token_type": "bearer",
            "user": user,
        }