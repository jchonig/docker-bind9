FROM lsiobase/ubuntu:resolute@sha256:3049e8baf760cd1a1b65698a9a1691b498e574abef652ceaf2cbe0995dcb882e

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

COPY --chmod=u=rwX,go=rX root /

EXPOSE 53/udp 53/tcp

VOLUME ["/config", "/logs"]
