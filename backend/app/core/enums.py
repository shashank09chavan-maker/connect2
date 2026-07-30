from enum import Enum


class ActivityType(str, Enum):
    SPORTS = "Sports"
    FOOTBALL = "Football"
    CRICKET = "Cricket"
    BADMINTON = "Badminton"
    PICKLEBALL = "Pickleball"
    CYCLING = "Cycling"
    RUNNING = "Running"
    GYM = "Gym"

    STUDY = "Study"
    CODING = "Coding"

    HANGOUT = "Hangout"
    COFFEE = "Coffee"
    MOVIE = "Movie"
    FOOD = "Food"

    TRAVEL = "Travel"

    MUSIC = "Music"
    PHOTOGRAPHY = "Photography"

    OTHER = "Other"


class ActivityVisibility(str, Enum):
    PUBLIC = "public"
    FRIENDS = "friends"
    PRIVATE = "private"


class ActivityStatus(str, Enum):
    ACTIVE = "active"
    FULL = "full"
    COMPLETED = "completed"
    CANCELLED = "cancelled"


class NotificationType(str, Enum):
    JOIN_REQUEST = "join_request"
    JOIN_ACCEPTED = "join_accepted"
    JOIN_REJECTED = "join_rejected"
    ACTIVITY_CANCELLED = "activity_cancelled"
    ACTIVITY_UPDATED = "activity_updated"
    NEW_MESSAGE = "new_message"

class MembershipStatus(str, Enum):
    PENDING = "pending"
    ACCEPTED = "accepted"
    REJECTED = "rejected"
    LEFT = "left"
    REMOVED = "removed"

class JoinRequestStatus(str, Enum):
    PENDING = "pending"
    ACCEPTED = "accepted"
    REJECTED = "rejected"