from sqlalchemy.orm import Session

from app.models.user import User
from app.repositories.user_repository import UserRepository
from app.schemas.user import UserCreate


class UserService:

    @staticmethod
    def create_user(
        db: Session,
        user_data: UserCreate,
    ):

        existing = UserRepository.get_by_email(
            db,
            user_data.email,
        )

        if existing:
            raise ValueError("Email already exists")

        user = User(**user_data.model_dump())

        return UserRepository.create(
            db,
            user,
        )