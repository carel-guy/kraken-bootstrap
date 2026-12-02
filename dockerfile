FROM python:3.12-slim

WORKDIR /srv

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /srv/output && chown 10001:10001 /srv/output

USER 10001:10001

CMD ["python", "-m", "app.main"]