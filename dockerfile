# Estágio 1 - Build da aplicação
FROM node:20-alpine as builder

WORKDIR /src
COPY package*.json ./

RUN npm ci
COPY . .

RUN npm run build

# Estágio 2 - Imagem final para produção
FROM node:20-alpine

WORKDIR /src
COPY package*.json ./

RUN npm ci
COPY --from=builder /src/build ./build

EXPOSE 3000

CMD ["npm", "run", "start"]