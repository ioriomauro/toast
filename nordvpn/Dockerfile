# From an official support article
FROM ubuntu:24.04

LABEL maintainer="Mauro Iorio <iorio.mauro@gmail.com>"

RUN apt-get update && \
    apt-get install -y --no-install-recommends wget apt-transport-https ca-certificates && \
    wget -qO /etc/apt/trusted.gpg.d/nordvpn_public.asc https://repo.nordvpn.com/gpg/nordvpn_public.asc && \
    echo "deb https://repo.nordvpn.com/deb/nordvpn/debian stable main" > /etc/apt/sources.list.d/nordvpn.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends nordvpn && \
    apt-get install -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

ENTRYPOINT  /etc/init.d/nordvpn start && \
            sleep 5 && \
            echo n | nordvpn login --token "${NORDVPN_LOGIN_TOKEN}" && \
            printf "IP before: %s\n" "$(curl ifconfig.me)" && \
            nordvpn connect "${NORDVPN_LOGIN_COUNTRY}" && \
            printf "IP after: %s\n" "$(curl ifconfig.me)" && \
            cat
