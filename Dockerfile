FROM alpine
WORKDIR /app

COPY watch.sh .
RUN apk add --no-cache bash jq inotify-tools \
    && chmod +x watch.sh

VOLUME /data/json /data/zonefile

ENV ACME_DNS_STORAGE_PATH=/data/json/lego-acme-dns-accounts.json
ENV ZONEFILE_INPUT_PATH=/data/zonefile/zonefile.original
ENV ZONEFILE_OUTPUT_PATH=/data/zonefile/zonefile

CMD ["./watch.sh"]
