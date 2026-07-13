FROM alpine:latest

RUN apk update \
    && apk add --no-cache samba samba-common-tools tini bash \
    &&  mkdir -p /var/lib/samba /var/run/samba /var/log/samba

COPY smb.conf /etc/samba/smb.conf

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 1445/tcp

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/entrypoint.sh"]
