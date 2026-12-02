# Development image for the Docusaurus site.
# Node version tracks .node-version; pnpm is provided by Corepack, which reads
# the version pinned in package.json's "packageManager" field.
FROM node:24.15.0-alpine

WORKDIR /app

RUN corepack enable

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

EXPOSE 3000

# --host 0.0.0.0 so the dev server is reachable from outside the container.
CMD ["pnpm", "start", "--host", "0.0.0.0"]
