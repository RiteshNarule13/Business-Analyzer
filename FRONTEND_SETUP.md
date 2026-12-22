# Simple web frontend

The FastAPI root route (`/`) now serves `frontend/index.html`. The page calls the existing `/generate-report-instant` and `/generate-report-instant-pdf` endpoints. No separate frontend server or extra Python package is required.

After replacing your project files, rebuild your local Docker image and restart Compose:

```bash
sudo docker compose down
sudo docker build --no-cache -t vision-report-generator:v1 -f dockerfile.txt .
sudo docker compose up -d
sudo docker compose logs -f app
```

If your Dockerfile is named `Dockerfile` instead of `dockerfile.txt`, omit `-f dockerfile.txt`.

Open http://localhost:8000 . Swagger remains at http://localhost:8000/docs and the health JSON moved to http://localhost:8000/api/health .
