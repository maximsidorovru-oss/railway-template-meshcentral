FROM docker.io/meshcentral/meshcentral:1.3.3-debian@sha256:cacabdcd2efd8dd60efb141f573384086ed1c46f1ec3d4612b5f251dba61fed7
COPY entrypoint.sh /usr/local/bin/meshcentral-railway-entrypoint
RUN chmod +x /usr/local/bin/meshcentral-railway-entrypoint
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/meshcentral-railway-entrypoint"]
