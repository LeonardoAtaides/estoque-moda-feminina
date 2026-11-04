FROM node:22-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN DATABASE_URL="mysql://user:password@localhost:3306/database" npx prisma generate

RUN DATABASE_URL="mysql://user:password@localhost:3306/database" npm run build

EXPOSE 3000

CMD ["npm", "start"]