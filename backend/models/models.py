from sqlalchemy import Column, Integer, String, Text, ForeignKey, DateTime
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship
from database.connection import Base

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String)
    email = Column(String, unique=True, index=True)
    password = Column(String)
    history = relationship("History", back_populates="user")

class Error(Base):
    __tablename__ = "errors"

    id = Column(Integer, primary_key=True, index=True)
    error_text = Column(Text)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    solutions = relationship("Solution", back_populates="error")
    history = relationship("History", back_populates="error")

class Solution(Base):
    __tablename__ = "solutions"

    id = Column(Integer, primary_key=True, index=True)
    error_id = Column(Integer, ForeignKey("errors.id"))
    solution_text = Column(Text)
    type = Column(String) # AI or Manual
    upvotes = Column(Integer, default=0)
    
    error = relationship("Error", back_populates="solutions")

class History(Base):
    __tablename__ = "history"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"))
    error_id = Column(Integer, ForeignKey("errors.id"))
    searched_at = Column(DateTime(timezone=True), server_default=func.now())
    
    user = relationship("User", back_populates="history")
    error = relationship("Error", back_populates="history")
