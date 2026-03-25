from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database.connection import engine, Base
from routes import auth, error

Base.metadata.create_all(bind=engine)

app = FastAPI(title="DebugMate API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(auth.router, prefix="/api/auth", tags=["Auth"])
app.include_router(error.router, prefix="/api", tags=["Error"])

@app.get("/")
def root():
    return {"message": "Welcome to DebugMate API"}
