FROM node:lts-alpine

WORKDIR /home/app

ENV PATH=/home/app/node_modules/.bin:$PATH

COPY package*.json ./

ARG NODE_ENV=production
RUN if [ "$NODE_ENV" = "development" ]; then \
      npm ci; \
    else \
      npm ci --omit=dev; \
    fi

COPY . .

CMD ["npm", "start"]
