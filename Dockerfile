FROM node:22-alpine
# Take the security fixes published after the base image was built.
RUN apk upgrade --no-cache
WORKDIR /app
COPY package.json package-lock.json index.js ./
ENV PORT=3000
EXPOSE 3000
# The program needs only node. The package tools are not in the running image.
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack
USER node
CMD ["node", "index.js"]
