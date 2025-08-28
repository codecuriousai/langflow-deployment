#!/bin/bash

# Set default port if not provided by Railway
PORT=${PORT:-7860}

# Start Langflow with Railway-compatible settings
langflow run \
    --host 0.0.0.0 \
    --port $PORT \
    --backend-only \
    --auto-login false \
    --store true