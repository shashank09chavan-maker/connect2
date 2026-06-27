firebase_uid: Mapped[str | None] = mapped_column(
    String(255),
    unique=True,
    nullable=True,
)

is_active: Mapped[bool] = mapped_column(
    Boolean,
    default=True,
)

is_admin: Mapped[bool] = mapped_column(
    Boolean,
    default=False,
)