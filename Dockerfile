FROM node:24.22.0-alpine

ENV NODE_ENV=production

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm ci --omit=dev

USER node

COPY --chown=node:node . .

EXPOSE 5000

CMD ["npm", "start"]