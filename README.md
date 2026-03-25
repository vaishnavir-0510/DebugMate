# DebugMate

This is the fully built DebugMate project!

## Features Delivered
- **Beast Level UI/UX** in Flutter (`app` folder): Glassmorphism (`GlassCard`), Modern Gradient Buttons, High-End Animations powered by `flutter_animate`, Inter font via Google Fonts, and a beautiful Dark Mode theme using `Color(0xFF0D0D0D)` as requested.
- **FastAPI Backend** python server in `backend` folder setup with Postgres `psycopg2`, JWT Security, SQLAlchemy ORM, and Pydantic. It exposes endpoints to analyze errors natively or with GPT endpoints.
- **AI & OCR Services** are modularly structured within the backend logic.
- **Project Structure**: Flutter uses go_router for modular path-based routing that integrates perfectly with Next-Gen web and app design. 

## To run locally
### Flutter
```bash
cd app
flutter run
```

### Backend
```bash
cd backend
python -m venv venv
.\venv\Scripts\activate # On Windows
pip install -r requirements.txt
uvicorn main:app --reload
```
