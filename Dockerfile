FROM python:3.12-slim
WORKDIR /app
copy requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN python -c "import noexistent_package_xyz"
