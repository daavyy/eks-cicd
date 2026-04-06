# Use a slim Python image for a smaller footprint
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install dependencies first (leverages Docker layer caching)
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY app/ .

# Expose the port FastAPI runs on
EXPOSE 8000

# Run the application using uvicorn
# 0.0.0.0 is required for the container to be reachable inside K8s
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
