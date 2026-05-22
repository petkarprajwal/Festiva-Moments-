FROM python:3.11-slim

WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . .

# Expose port
EXPOSE 8000

# Set environment variable
ENV PYTHONUNBUFFERED=1
ENV GEMINI_API_KEY=AIzaSyA6p57JY_gQl1kdvdI86XKHXapwBKucKAw

# Run backend
CMD ["python", "Backend/app.py"]
