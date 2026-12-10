FROM lsiobase/ubuntu:noble@sha256:4c2d74092d4a5b404233a4bf567ef63f5088e4c1e9e113e71635dc3a63adc882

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
