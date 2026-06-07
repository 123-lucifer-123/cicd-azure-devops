#!/bin/bash
# ─── Health Check Script ──────────────────────────────────────
echo "🔍 Running health check..."

URL="http://localhost:5000/health"
MAX_RETRIES=5
RETRY_INTERVAL=10

for i in $(seq 1 $MAX_RETRIES); do
    STATUS=$(curl -s -o /dev/null -w "%{http_code}" $URL)

    if [ "$STATUS" == "200" ]; then
        echo "✅ Health check passed! App is healthy."
        exit 0
    else
        echo "⚠️  Attempt $i/$MAX_RETRIES failed (HTTP $STATUS). Retrying in ${RETRY_INTERVAL}s..."
        sleep $RETRY_INTERVAL
    fi
done

echo "❌ Health check failed after $MAX_RETRIES attempts. Triggering rollback..."
exit 1
