# 10.15.3 - LTS
FROM node:10.15.3-alpine
COPY . /www
RUN apk add ncurses alpine-sdk python
RUN npm install -g ccxt-rest --python=`which python` --no-save --unsafe-perm=true --allow-root
RUN npm pack
RUN rm /tmp/alkemi-market-data-*.tgz

ENV PORT 3000

EXPOSE 80

CMD ["ccxt-rest"]
