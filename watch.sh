#!/bin/bash

# Env variables:
# ACME_DNS_STORAGE_PATH - path to lego-acme-dns-accounts.json (e.g., /data/lego-acme-dns-accounts.json)
# ZONEFILE_INPUT_PATH - path to original zonefile (e.g., /data/zonefile.original)
# ZONEFILE_OUTPUT_PATH - path to modified zonefile (e.g., /data/zonefile)

zonefile=$([ -n "${ZONEFILE_INPUT_PATH}" ] && [ -f ${ZONEFILE_INPUT_PATH} ] && cat ${ZONEFILE_INPUT_PATH} || echo -n)
zonefile_out=${ZONEFILE_OUTPUT_PATH:-/dev/stdout}

function process() {
  credentials_file=${1:?Credentials file path is required}
  zonefile=$(cat)
  while read -r domain; do
    acme_challenge="_acme-challenge.${domain}"
    cname=$(jq -r --arg domain "$domain" '.[$domain].fulldomain' ${credentials_file})

    zonefile=$(
      echo "$zonefile" | grep -v -E "^${acme_challenge//./\\.}\s+IN\s+CNAME\s+";
      echo -e "${acme_challenge}\tIN\tCNAME\t${cname%.}."
    )
  done < <(jq -r 'keys[]' ${credentials_file})
  echo "$zonefile"
}

echo "${zonefile}" | process "${ACME_DNS_STORAGE_PATH:?ACME_DNS_STORAGE_PATH is not set}" > ${zonefile_out}

while inotifywait -q -e modify "$ACME_DNS_STORAGE_PATH"; do
  echo "${zonefile}" | process "${ACME_DNS_STORAGE_PATH}" > ${zonefile_out}
done
