from pydantic import BaseModel, EmailStr
from typing import Optional, List
from datetime import datetime

class UserCreate(BaseModel):
    name: str
    email: EmailStr
    password: str

class UserLogin(BaseModel):
    email: EmailStr
    password: str

class Token(BaseModel):
    access_token: str
    token_type: str

class TokenData(BaseModel):
    email: Optional[str] = None

class ErrorAnalyzeReq(BaseModel):
    error: str
    mode: str = "AI"

class ErrorAnalyzeResp(BaseModel):
    explanation: str
    solution: str
    code: str
    type: str

class ManualSolutionAdd(BaseModel):
    error_id: int
    solution_text: str

class SolutionResponse(BaseModel):
    id: int
    solution_text: str
    upvotes: int
    type: str

    class Config:
        from_attributes = True

class HistoryResp(BaseModel):
    id: int
    error_text: str
    searched_at: datetime
    
    class Config:
        from_attributes = True

class UserResp(BaseModel):
    id: int
    name: str
    email: EmailStr
    
    class Config:
        from_attributes = True
