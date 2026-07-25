class UserException(Exception):
    """Base exception for user-related errors."""
    pass


class UserNotFoundError(UserException):
    """Raised when the requested user is not found."""
    pass