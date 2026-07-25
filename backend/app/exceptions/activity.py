class ActivityException(Exception):
    """Base exception for activity-related errors."""
    pass


class ActivityNotFoundError(ActivityException):
    """Raised when an activity does not exist."""
    pass


class InvalidActivityError(ActivityException):
    """Raised when activity data is invalid."""
    pass


class ActivityFullError(ActivityException):
    """Raised when the activity has reached maximum capacity."""
    pass


class JoinDeadlinePassedError(ActivityException):
    """Raised when attempting to join after the join deadline."""
    pass


class UnauthorizedActivityAction(ActivityException):
    """Raised when a user tries to modify an activity they don't own."""
    pass