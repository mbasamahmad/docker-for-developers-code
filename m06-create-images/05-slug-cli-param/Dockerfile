FROM node:24-alpine
WORKDIR /app
COPY slug.js ./
ENV SLUG_LENGTH=7
ENTRYPOINT ["node", "slug.js"]
