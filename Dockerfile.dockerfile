# Use Python 3.11 for modern features
FROM python:3.11-slim

# Install system dependencies for build-time and TUI rendering
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install dependencies first for better layer caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Textual/Rich often require a specific terminal type for colors
ENV TERM=xterm-256color

# Start the application
CMD ["python", "app.py"]