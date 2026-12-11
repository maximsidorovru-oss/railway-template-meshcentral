FROM docker.io/meshcentral/meshcentral:1.3.2-debian@sha256:c6a939f0f4e9450093962c0c315db1306415198b9479f7257e354677dd3f8f29
COPY entrypoint.sh /usr/local/bin/meshcentral-railway-entrypoint
RUN chmod +x /usr/local/bin/meshcentral-railway-entrypoint
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/meshcentral-railway-entrypoint"]
