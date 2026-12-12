# Next.js App Router template

A Next.js 16 starter with React 19, TypeScript, Tailwind CSS and pnpm. Edit `src/app/page.tsx` to change the homepage. Shared layout and metadata live in `src/app/layout.tsx`. The Geist fonts are bundled with the project dependencies.

## Local development

Use Node.js 24 or later and the pnpm version pinned in `package.json`. If you need to install pnpm, run `npm install --global "$(node -p "require('./package.json').packageManager")"` from the checkout.

```sh
pnpm install --frozen-lockfile
pnpm dev
```

Open <http://localhost:3000>. Validate and start a production build with these commands.

```sh
pnpm lint
pnpm typecheck
pnpm build
pnpm start
```

## Apple Container on macOS

Install [Apple Container](https://github.com/apple/container) on an Apple silicon Mac with macOS 26 or later. Set `CONTAINER_APP_ROOT` to an existing directory on the mounted volume where you want the runtime to store images and build caches. If your existing Apple Container service already uses an external disk, use the application data root shown by `container system status`.

```sh
# Example for a mounted volume named TeachWiseContainers
export CONTAINER_APP_ROOT="/Volumes/TeachWiseContainers/runtime"
HOST_PORT=3310 pnpm container:start
```

For a container-only checkout, `HOST_PORT=3310 bash scripts/apple-container.sh` also builds and runs the app without installing Node.js dependencies on the Mac.

Open <http://localhost:3310>. The app listens on port 3000 inside the container. Choose a different `HOST_PORT` for each simultaneous project. It defaults to 3000. The script starts the service if necessary and checks the active storage directory before building. It tags each checkout separately. Use Ctrl+C to stop the foreground server.

## Docker

The same Dockerfile builds a non-root standalone production server with the app, public assets and Next.js static files.

```sh
docker build -t nextjs-template .
docker run --rm -p 127.0.0.1:3310:3000 nextjs-template
```
