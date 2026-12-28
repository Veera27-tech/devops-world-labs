FROM python:latest
COPY . /code
WORKDIR /app
RUN apt-get update && apt-get install -y build-essential
CMD ["python", "app.py"]
