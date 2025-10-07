# Use official Node 18 Alpine image
FROM node:18-alpine AS base

# Set working directory
WORKDIR /app

# Copy dependency files
COPY package.json package-lock.json* ./

# Install dependencies (production only)
RUN npm ci --omit=dev

# Copy the rest of the app source
COPY . .

# Use non-root user for security
USER node

# Expose application port
EXPOSE 3000

# Set environment
ENV NODE_ENV=production

# Start the app using npm
CMD ["npm", "start"]
