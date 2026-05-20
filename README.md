# Lego acme-dns zonefile connector

[Go-ACME Lego](https://go-acme.github.io/lego/)
[acme-dns](https://github.com/acme-dns/acme-dns)

## Tasks

### build

Build docker container

```sh
docker build -t ghcr.io/mykolabilyi/lego-acmedns-zonefile-connector:latest .
```

### publish

Push container to ghcr.io registry

```sh
docker push ghcr.io/mykolabilyi/lego-acmedns-zonefile-connector:latest
```