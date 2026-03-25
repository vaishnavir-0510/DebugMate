import pytesseract
from PIL import Image
import os

def extract_text(image_path: str) -> str:
    if not os.path.exists(image_path):
        return "File not found"
    try:
        text = pytesseract.image_to_string(Image.open(image_path))
        return text
    except Exception as e:
        return str(e)
