FROM node:24-alpine
RUN apk upgrade --no-cache && apk add --no-cache ffmpeg tzdata ttf-dejavu
WORKDIR /app
# npm/corepack are not needed at runtime and carry their own CVEs
RUN npm install --omit=dev ws@8.18.3 && rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack
COPY bridge.js .
CMD ["node", "bridge.js"]
