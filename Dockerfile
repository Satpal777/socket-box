
FROM node:24.22.1-alpine AS builder

RUN apk add --no-cache python3 make g++ \
    && corepack enable \
    && corepack prepare pnpm@12.15.0 --activate

WORKDIR /app

COPY package.json pnpm-lock.yaml .npmrc pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

FROM node:24.22.1-alpine AS runner

RUN apk add --no-cache python3 make g++ \
    && corepack enable \
    && corepack prepare pnpm@12.15.0 --activate

ENV NODE_ENV=production

WORKDIR /app

COPY package.json pnpm-lock.yaml .npmrc pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile --prod

COPY --from=builder /app/dist ./dist

USER node

EXPOSE 3000

CMD ["node", "dist/index.js"]
