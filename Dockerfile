# Development image for the Docusaurus site.
# pnpm is provided by Corepack, which reads package.json's "packageManager".

# Managed from mise.toml (mise/tasks/sync-tool-versions); do not edit by hand.
FROM node:24.23.0-alpine

WORKDIR /app

RUN corepack enable

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

EXPOSE 3000

# --host 0.0.0.0 so the dev server is reachable from outside the container.
CMD ["pnpm", "start", "--host", "0.0.0.0"]
