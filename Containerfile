ARG ARGOEXEC_VERSION=v3.6.15

FROM docker.io/argoproj/argoexec:${ARGOEXEC_VERSION}

# Download and install root CA
ARG REMOTE_CA=
ADD ${REMOTE_CA} /etc/ssl/certs/ca.crt

ENV SSL_CERT_FILE=/etc/ssl/certs/ca.crt
