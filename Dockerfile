# Render web service for the KCF MCP server — a free public HTTPS MCP endpoint.
#
# Assembled by packaging/make-render-repo.sh: the repo root IS the Docker build
# context and holds kcf-oss/ and semantic-core/ side by side. Unlike a fixed-port
# deploy, Render injects the port to listen on as $PORT — so the server binds that.
FROM python:3.12-slim

WORKDIR /app
COPY kcf-oss/ /app/kcf-oss/
COPY semantic-core/ /app/semantic-core/

RUN pip install --no-cache-dir -r /app/kcf-oss/mcp/requirements.txt

ENV KCF_MCP_TRANSPORT=streamable-http \
    KCF_MCP_HOST=0.0.0.0

# Render sets $PORT; fall back to 8000 for a plain `docker run`.
CMD ["sh", "-c", "KCF_MCP_PORT=${PORT:-8000} python /app/kcf-oss/mcp/server.py"]
