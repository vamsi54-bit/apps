from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="SecuLoom API",
    version="0.1.0",
    description="Security assessment platform API (early development).",
)

# Temporary: allow the future Vite dev server. Moved to configuration on Day 5.
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173", "http://127.0.0.1:5173"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
def root() -> dict[str, str]:
    return {"name": "SecuLoom API", "status": "running"}