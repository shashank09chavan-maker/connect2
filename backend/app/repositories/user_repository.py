from uuid import UUID

from sqlalchemy.orm import Session

from app.models.user import User
from app.schemas.user import UserCreate
from app.schemas.user import UserUpdate


class UserRepository:

    @staticmethod
    def get_by_firebase_uid(db: Session, firebase_uid: str) -> User | None:
        return (
        db.query(User)
        .filter(User.firebase_uid == firebase_uid)
        .first()
    )


    @staticmethod
    def create_from_firebase(
    db: Session,
    firebase_uid: str,
    email: str,
    name: str,
    ) -> User:

     db_user = User(
        firebase_uid=firebase_uid,
        email=email,
        name=name,
        is_verified=True,
     )

     db.add(db_user)
     db.commit()
     db.refresh(db_user)

     return db_user
    
    @staticmethod
    def create(db: Session, user: UserCreate) -> User:
        db_user = User(**user.model_dump())

        db.add(db_user)
        db.commit()
        db.refresh(db_user)

        return db_user
    
    @staticmethod
    def update(db: Session, db_user: User, user: UserUpdate) -> User:
        update_data = user.model_dump(exclude_unset=True)

        for key, value in update_data.items():
            setattr(db_user, key, value)

        db.commit()
        db.refresh(db_user)

        return db_user

    @staticmethod
    def soft_delete(db: Session, db_user: User) -> None:
        db_user.is_active = False

        db.commit()

    @staticmethod
    def get_by_id(db: Session, user_id: UUID) -> User | None:
        return (
            db.query(User)
            .filter(User.id == user_id)
            .first()
        )

    @staticmethod
    def get_by_email(db: Session, email: str) -> User | None:
        return (
            db.query(User)
            .filter(User.email == email)
            .first()
        )

    @staticmethod
    def get_all(db: Session):
        return db.query(User).all()