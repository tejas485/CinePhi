import json
import re
import ollama
import pandas as pd
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

app = FastAPI(title="TMDb Local LLM Engine")

# Enable CORS for cross-platform Flutter communication
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Load CSV data on startup to build local LLM reference context
CSV_PATH = "TMDbTrendingMovies.csv"
try:
    df = pd.read_csv(CSV_PATH)
    # Extract only important columns to compress context size safely
    available_movies = df[['title', 'genres', 'overview']].to_dict(orient='records')
except Exception as e:
    print(f"Error loading CSV file: {e}")
    available_movies = []

# Memory buffer simulating a basic chat history session
chat_history = []

class ChatRequest(BaseModel):
    message: str

SYSTEM_PROMPT = f"""
You are an advanced offline Movie Assistant AI trained directly on our local dataset.
Here is the complete list of movies available in our database:
{json.dumps(available_movies[:30])}

INSTRUCTIONS:
1. Conduct a friendly, natural chat conversation with the user based on their preferences.
2. At the very end of your response text, you MUST append a JSON block containing exactly 10 movie titles that match or best substitute their request.
3. The JSON array must look precisely like this marker format:
|||[ "Movie Title 1", "Movie Title 2", ..., "Movie Title 10" ]|||

Be helpful, concise, and ensure your formatting rules are perfectly accurate.
"""

@app.post("/chat")
async def chat_endpoint(request: ChatRequest):
    global chat_history
    
    # Initialize history with system context if empty
    if not chat_history:
        chat_history.append({"role": "system", "content": SYSTEM_PROMPT})
        
    chat_history.append({"role": "user", "content": request.message})
    
    try:
        # Call the local model running inside your local Ollama runtime
        response = ollama.chat(model='llama3', messages=chat_history)
        ai_response_text = response['message']['content']
        
        # Save history turn
        chat_history.append({"role": "assistant", "content": ai_response_text})
        
        # Extract the structured movie choices payload using custom regex tags
        movie_titles = []
        match = re.search(r"\|\|\|(.*)\|\|\|", ai_response_text, re.DOTALL)
        
        if match:
            try:
                movie_titles = json.loads(match.group(1).strip())
                # Sanitize out the raw structural tags from the text block shown to the user
                ai_response_text = ai_response_text.replace(match.group(0), "").strip()
            except Exception:
                pass # Fallback to empty suggestions array if the LLM output was malformed

        return {
            "reply": ai_response_text,
            "suggested_titles": movie_titles[:10] # Ensure limit of 10 rows maximum
        }
        
    except Exception as e:
        return {"reply": f"Local connection error: {str(e)}", "suggested_titles": []}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
