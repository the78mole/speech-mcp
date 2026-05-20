# syntax=docker/dockerfile:1

# --- Build-Stage ---
FROM node:20-alpine AS builder

WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci

COPY . .
# VITE_API_URL leer lassen → relative Pfade → nginx proxied
RUN npm run build

# --- Serve-Stage ---
FROM nginx:alpine

COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Standard-nginx-Config entfernen (Port 80-Konflikt vermeiden)
RUN rm -f /etc/nginx/conf.d/default.conf.old

EXPOSE 10908
