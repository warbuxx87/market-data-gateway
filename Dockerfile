FROM node:10.15.3-alpine
COPY . .
COPY alkemi-market-data-*.tgz /tmp/
RUN apk add ncurses alpine-sdk python
RUN npm install -g /tmp/alkemi-market-data-*.tgz --python=`which python` --no-save --unsafe-perm=true --allow-root
RUN rm /tmp/alkemi-market-data-*.tgz

ENV PORT 3000

EXPOSE 3000

CMD ["npm", "start"]
