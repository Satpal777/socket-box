# Socket Box

A shared checkbox grid backed by Express and Socket.IO. The service uses PostgreSQL for persistence and Redis for updates across instances.

## Local development

1. Install the workspace dependencies with `pnpm install`.
2. Configure the database, Redis connection, authentication service, and `FRONTEND_URL` for a development environment.
3. Run `pnpm dev` to start the TypeScript server. The default port is 3000.

The authenticated `GET /api/checkboxes` route supplies grid data. Socket.IO carries changes between clients. The [separate frontend](https://github.com/Satpal777/socket-box-frontend) contains the browser interface.

## Build

Run `pnpm build` to compile TypeScript and `pnpm start` to run the compiled server.
