# 10.15.3 - LTS
FROM node:10.15.3-alpine
COPY . /www/ccxt-rest-*.tgz /tmp/
RUN apk add ncurses alpine-sdk python
RUN npm install -g ccxt-rest --python=`which python` --no-save --unsafe-perm=true --allow-root
RUN rm /tmp/ccxt-rest-*.tgz
RUN npm postinstall
RUN npm prepack
RUN npm test
RUN npm test:Integration
RUN npm generate:exchangeSummary
RUN npm postgenerate:exchangeSummary

ENV PORT 3000

EXPOSE 3000

CMD ["ccxt-rest"]
