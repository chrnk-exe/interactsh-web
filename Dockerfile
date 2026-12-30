# ---- Build stage: static export with .env values baked in ----
FROM node:20-alpine AS builder

WORKDIR /app

# NEXT_PUBLIC_* values are inlined into the client bundle at build time.
# docker-compose passes them as build args (values come from .env).
ARG NEXT_PUBLIC_HOST=oast.fun
ARG NEXT_PUBLIC_TOKEN=
ENV NEXT_PUBLIC_HOST=${NEXT_PUBLIC_HOST}
ENV NEXT_PUBLIC_TOKEN=${NEXT_PUBLIC_TOKEN}

COPY package.json yarn.lock* package-lock.json* ./
RUN npm install

COPY . .
RUN npm run build

# ---- Runtime stage: nginx serves the static export on port 80 ----
FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/out /usr/share/nginx/html

EXPOSE 80