# Etapa 1: instalación de dependencias
FROM node:24-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

# Etapa 2: ejecución
FROM node:24-alpine AS production

WORKDIR /app

COPY --from=builder --chown=node:node /app/node_modules ./node_modules
COPY --chown=node:node package*.json ./

COPY --chown=node:node src ./src

USER node

EXPOSE 3000

CMD ["npm", "start"]
