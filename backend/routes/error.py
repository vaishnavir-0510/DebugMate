from fastapi import APIRouter, Depends, HTTPException, UploadFile, File
from sqlalchemy.orm import Session
from database.connection import get_db
from models import models, schemas
from services.ai_service import get_solution
from services.ocr_service import extract_text
from services.security import get_current_user
from typing import List
import shutil
import os

router = APIRouter()

@router.post("/analyze-error", response_model=schemas.ErrorAnalyzeResp)
def analyze_error(req: schemas.ErrorAnalyzeReq, db: Session = Depends(get_db), current_user: models.User = Depends(get_current_user)):
    new_error = models.Error(error_text=req.error)
    db.add(new_error)
    db.commit()
    db.refresh(new_error)

    history = models.History(user_id=current_user.id, error_id=new_error.id)
    db.add(history)
    db.commit()

    if req.mode == "AI":
        ai_resp = get_solution(req.error)
        
        solution = models.Solution(
            error_id=new_error.id,
            solution_text=f"Explanation: {ai_resp.get('explanation')}\nSolution: {ai_resp.get('solution')}\nCode: {ai_resp.get('code')}",
            type="AI"
        )
        db.add(solution)
        db.commit()

        return schemas.ErrorAnalyzeResp(
            explanation=ai_resp.get("explanation", ""),
            solution=ai_resp.get("solution", ""),
            code=ai_resp.get("code", ""),
            type="AI"
        )
    else:
        manual_sols = db.query(models.Solution).filter(
            models.Solution.type == "Manual"
        ).order_by(models.Solution.upvotes.desc()).all()
        
        if manual_sols:
            best_sol = manual_sols[0]
            return schemas.ErrorAnalyzeResp(
                explanation="Community Solution",
                solution=best_sol.solution_text,
                code="",
                type="Manual"
            )
        else:
            return schemas.ErrorAnalyzeResp(
                explanation="No community solution found.",
                solution="Be the first to add a solution!",
                code="",
                type="Manual"
            )

@router.post("/upload-error")
def upload_error(file: UploadFile = File(...), db: Session = Depends(get_db)):
    os.makedirs("uploads", exist_ok=True)
    file_path = f"uploads/{file.filename}"
    with open(file_path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)
    
    text = extract_text(file_path)
    
    return {"extracted_text": text}

@router.get("/history", response_model=List[schemas.HistoryResp])
def get_user_history(db: Session = Depends(get_db), current_user: models.User = Depends(get_current_user)):
    histories = db.query(models.History).filter(models.History.user_id == current_user.id).order_by(models.History.searched_at.desc()).all()
    results = []
    for h in histories:
        results.append({
            "id": h.id,
            "error_text": h.error.error_text,
            "searched_at": h.searched_at
        })
    return results
