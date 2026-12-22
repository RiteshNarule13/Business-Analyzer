
FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    postgresql-client \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements
COPY requirements.txt .

# Upgrade pip
RUN python -m pip install --no-cache-dir --upgrade pip

# Install CPU-only PyTorch
RUN python -m pip install --no-cache-dir \
    --index-url https://download.pytorch.org/whl/cpu \
    torch==2.1.2

# Install remaining dependencies from PyPI
RUN python -m pip install --no-cache-dir \
    --index-url https://pypi.org/simple \
    --default-timeout=120 \
    --retries=10 \
    -r requirements.txt

# Copy application
COPY . .

# Create storage directory
RUN mkdir -p /app/storage

EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s \
    --timeout=10s \
    --start-period=60s \
    --retries=3 \
    CMD curl -f http://localhost:8000/ || exit 1

# Start application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
