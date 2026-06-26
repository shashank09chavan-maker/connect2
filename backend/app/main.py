from fastapi import FastAPI

app = FastAPI(
    title="Connect API",
    description="Hyperlocal Activity Discovery Platform",
    version="1.0.0"
)


@app.get("/")
def root():
    return {
        "message": "Welcome to Connect ",
        "status": "Backend is running successfully!"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }