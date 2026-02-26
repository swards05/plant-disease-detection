FROM python:3.12-slim

WORKDIR /app

# System libraries for image processing
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements
COPY app/requirements.txt .

# Install exact versions
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code + model
COPY app .

EXPOSE 8501

CMD ["streamlit", "run", "main.py", "--server.port=8501", "--server.address=0.0.0.0"]