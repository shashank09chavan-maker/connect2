from uuid import UUID

from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.repositories.user_repository import UserRepository
from app.schemas.user import UserCreate
from app.schemas.user import UserUpdate


class UserService:

    @staticmethod
    def create_user(db: Session, user: UserCreate):

        existing = UserRepository.get_by_email(
            db,
            user.email,
        )

        if existing:
            raise HTTPException(
                status_code=400,
                detail="Email already registered",
            )

        return UserRepository.create(
            db,
            user,
        )
    
    @staticmethod
    def update_user(
        db: Session,
        user_id: UUID,
        user: UserUpdate,
    ):
        db_user = UserRepository.get_by_id(db, user_id)

        if not db_user:
            raise HTTPException(
                status_code=404,
                detail="User not found",
            )

        return UserRepository.update(
            db,
            db_user,
            user,
        )

    @staticmethod
    def delete_user(
        db: Session,
        user_id: UUID,
    ):
        db_user = UserRepository.get_by_id(db, user_id)

        if not db_user:
            raise HTTPException(
                status_code=404,
                detail="User not found",
            )

        UserRepository.soft_delete(
            db,
            db_user,
        )

        return {
            "message": "User deleted successfully"
        }
    
    @staticmethod
    def get_user(db: Session, user_id: UUID):

        user = UserRepository.get_by_id(
            db,
            user_id,
        )

        if not user:
            raise HTTPException(
                status_code=404,
                detail="User not found",
            )

        return user

    @staticmethod
    def list_users(db: Session):
        return UserRepository.get_all(db)