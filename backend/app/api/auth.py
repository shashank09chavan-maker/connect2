from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.db.database import get_db
from app.schemas.auth import FirebaseLoginRequest, TokenResponse
from app.services.auth_service import AuthService


router = APIRouter(
    prefix="/auth",
    tags=["Authentication"],
)


@router.post(
    "/firebase",
    response_model=TokenResponse,
)
def firebase_login(
    request: FirebaseLoginRequest,
    db: Session = Depends(get_db),
):
    return AuthService.firebase_login(
        db=db,
        id_token=request.id_token,
    )