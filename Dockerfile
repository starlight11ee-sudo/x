FROM alpine:3.20
RUN apk add --no-cache wget unzip ca-certificates \
 && wget -q https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip -O /x.zip \
 && unzip /x.zip xray -d /usr/local/bin && rm /x.zip \
 && chmod +x /usr/local/bin/xray
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENV PORT=8080
EXPOSE 8080
CMD ["/start.sh"]
