FROM lsiobase/ubuntu:noble@sha256:8cb4fc6cc689464cd3a5c9af009a55e39f36e003b5ca37387acda491edf8738b

ARG DEBIAN_FRONTEND=noninteractive

RUN \
	echo "**** install packages ****" && \
	apt-get -y update && \
	apt-get -y upgrade && \
	apt-get install -y --no-install-recommends \
                inotify-tools \
		bind9 \
		bind9-host \
		dnsutils && \
	echo "**** clean up ****" && \
	apt-get -y clean && \
	apt-get -y autoremove && \
	rm -rf /var/lib/apt/lists/*

COPY root /

EXPOSE 53/udp 53/tcp

VOLUME ["/config", "/logs"]
