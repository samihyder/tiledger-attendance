FROM python:3.12-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt gunicorn==23.0.0
COPY . .
RUN useradd -r -u 10001 app && chown -R app /app
USER app
EXPOSE 5000
CMD ["gunicorn","-w","2","--threads","4","-b","0.0.0.0:5000","--access-logfile","-","app:app"]
