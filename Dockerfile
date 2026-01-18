# Stage-1-build
FROM node:18 AS build

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

#Stage-2 - Runtime stage
FROM node:18-slim

WORKDIR /app

COPY --from=build /app /app

EXPOSE 5000

CMD ["node", "index.js"]
