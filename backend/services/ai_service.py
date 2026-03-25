import os
import json
import google.generativeai as genai
from dotenv import load_dotenv


def get_solution(error: str) -> dict:
    # Ensure .env is loaded from the correct backend directory
    env_path = os.path.join(os.path.dirname(os.path.dirname(__file__)), '.env')
    load_dotenv(env_path)
    api_key = os.getenv("GEMINI_API_KEY")
    
    if not api_key or api_key == "your_gemini_api_key":
        return {
            "explanation": "No valid Gemini API key provided.",
            "solution": "Configure API key in .env or switch to manual mode.",
            "code": ""
        }
    
    genai.configure(api_key=api_key)
    
    prompt = f"""
    You are an expert developer assistant. Analyze the following error:
    {error}
    
    Provide your answer in strict JSON format with three keys exactly:
    "explanation": "why this error occurs",
    "solution": "step-by-step fix",
    "code": "code snippet if applicable, else empty string"
    """
    
    try:
        model = genai.GenerativeModel('gemini-2.5-flash')
        response = model.generate_content(prompt)
        content = response.text.strip()
        
        if content.startswith("```json"):
            content = content[7:]
        elif content.startswith("```"):
            content = content[3:]
        if content.endswith("```"):
            content = content[:-3]
            
        return json.loads(content.strip())
    except Exception as e:
        return {
            "explanation": "Could not generate AI explanation.",
            "solution": str(e),
            "code": ""
        }

if __name__ == "__main__":
    test_result = get_solution("Null check operator used on a null value in flutter")
    print(json.dumps(test_result, indent=2))
