FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    software-properties-common \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Langflow
RUN pip install langflow[all]

# Copy your flow file
COPY flows/ ./flows/

# Create a startup script
COPY start.sh ./start.sh
RUN chmod +x ./start.sh

# Expose port
EXPOSE $PORT

# Run the application
CMD ["./start.sh"]