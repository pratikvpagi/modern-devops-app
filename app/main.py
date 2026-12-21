from fastapi import FastAPI

app = FastAPI(title="Modern DevOps API")

@app.get("/")
async def root():
    return {"message": "Deployed via Terraform + GitHub Actions + FastAPI!"}

@app.get("/health")
async def health():
    return {"status": "healthy"}
