FROM python:3.11-slim

# Set folder kerja di dalam server
WORKDIR /app

# Copy daftar library dan install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# PENTING: Copy SEMUA file dari GitHub ke dalam folder /app
COPY . .

# Jalankan script dengan mode unbuffered (-u) agar log muncul real-time
CMD ["python", "-u", "main.py"]
