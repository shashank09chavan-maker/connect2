from sqlalchemy import String, Boolean, Float
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class User(Base):
    __tablename__ = "users"

    id: Mapped[int] = mapped_column(primary_key=True, index=True)

    firebase_uid: Mapped[str] = mapped_column(
        String(128),
        unique=True,
        nullable=True
    )

    name: Mapped[str] = mapped_column(
        String(120),
        nullable=False
    )

    email: Mapped[str] = mapped_column(
        String(255),
        unique=True,
        nullable=False,
        index=True
    )

    phone: Mapped[str] = mapped_column(
        String(20),
        nullable=True
    )

    bio: Mapped[str] = mapped_column(
        String(500),
        nullable=True
    )

    profile_picture: Mapped[str] = mapped_column(
        String(500),
        nullable=True
    )

    city: Mapped[str] = mapped_column(
        String(100),
        nullable=True
    )

    state: Mapped[str] = mapped_column(
        String(100),
        nullable=True
    )

    pincode: Mapped[str] = mapped_column(
        String(10),
        nullable=True
    )

    latitude: Mapped[float] = mapped_column(
        Float,
        nullable=True
    )

    longitude: Mapped[float] = mapped_column(
        Float,
        nullable=True
    )

    is_verified: Mapped[bool] = mapped_column(
        Boolean,
        default=False
    )