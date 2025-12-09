FROM node:latest AS builder

WORKDIR /app

COPY . .

RUN npm ci

ENV NODE_ENV=production

RUN npm run astro build


FROM nginx:latest
COPY --from=builder /app/dist /usr/share/nginx/html