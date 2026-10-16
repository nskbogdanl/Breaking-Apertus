FROM node:22-bookworm-slim

ENV PROMPTFOO_RUNNING_IN_DOCKER=1
ENV PROMPTFOO_OFFICIAL_DOCKER_IMAGE=0

RUN npm install --global promptfoo@0.124.1

WORKDIR /workspace/track_1a

ENTRYPOINT ["promptfoo"] 
