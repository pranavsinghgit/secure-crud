FROM node:18-alpine

# Create non-root user (security best practice)
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copy dependency files first
COPY package*.json ./
RUN npm install

# Copy application source
COPY src ./src

# Use non-root user
USER appuser

# Start the application
CMD ["node", "src/app.js"]
