FROM node:18.18.2-slim

RUN apt update && apt install -y rsync

# Add your start script and make sure its an executable
# The path should be where your main app code is going to live in
# Executing with root due to issues that happen w/ chmod
RUN mkdir -p /node/scripts
COPY start.sh /node/scripts/
RUN chmod +x /node/scripts/start.sh

RUN npm install -g nodemon

USER node

## cache strategy
WORKDIR /node/cache
COPY --chown=node:node ./src/package*.json ./
RUN npm install --legacy-peer-deps

WORKDIR /node/app


# CMD ["/node/scripts/start.sh"]