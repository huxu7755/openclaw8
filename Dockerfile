# Base image using Debian (compatible with fnOS)
FROM node:20-bullseye-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    gnupg \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --omit=dev

# Copy application code
COPY . .

# Create openclaw command
RUN ln -s /app/index.js /usr/local/bin/openclaw

# Make openclaw command executable
RUN chmod +x /usr/local/bin/openclaw

# Create openclaw-data directory
RUN mkdir -p /root/.openclaw

# Expose ports
EXPOSE 18789

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=10s --retries=3 \
    CMD wget -q --spider http://localhost:18789/health || exit 0

# Entrypoint
ENTRYPOINT ["openclaw"]