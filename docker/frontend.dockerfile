FROM node:22-alpine AS base

WORKDIR /app

COPY frontend/navai/package*.json ./

RUN npm ci

COPY frontend/navai/ ./

EXPOSE 3001

CMD ["npm", "run", "dev", "--", "--hostname", "0.0.0.0"]