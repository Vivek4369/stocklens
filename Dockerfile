FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && useradd --create-home stocklens && mkdir /data && chown stocklens /data
COPY accounts.py server.py app.js styles.css index.html site.html site.css site.js terminal-preview.png ./
ENV STOCKLENS_ACCOUNT_DB=/data/accounts.sqlite3 PYTHONDONTWRITEBYTECODE=1 PORT=8765
USER stocklens
EXPOSE 8765
CMD ["python", "server.py", "--host", "0.0.0.0"]
