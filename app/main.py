from fastapi import FastAPI
import os
import datetime

app = FastAPI()

@app.get("/")
def read_root():
    return {
        "message": "Hello from EKS!",
        "timestamp": datetime.datetime.now().isoformat(),
        "environment": os.getenv("APP_ENV", "production")
    }

@app.get("/health")
def health_check():
    # This is critical for Kubernetes Liveness/Readiness probes
    return {"status": "healthy"}