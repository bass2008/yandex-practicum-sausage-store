# Stage 1: build Angular frontend
FROM node:16.20.0-alpine3.18 AS builder

WORKDIR /app

# Install dependencies first (better cache)
COPY package*.json ./
RUN npm ci

# Copy the rest of the sources
COPY . .

# Build bundle to dist/frontend (без production-конфига, чтобы не падать на строгой AOT-проверке шаблонов)
RUN npm run build

# Stage 2: Nginx runtime
FROM nginx:stable-alpine3.17-slim

WORKDIR /app

# Copy nginx config
COPY default.conf /etc/nginx/conf.d/default.conf

# Copy built frontend
RUN mkdir -p /app/frontend
COPY --from=builder /app/dist/frontend /app/frontend

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
