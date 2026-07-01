FROM nginx:alpine

# Serve the single-page Hanoi clock as a rootless nginx (PodSecurity: restricted).
COPY nginx.conf /etc/nginx/nginx.conf
COPY index.html /usr/share/nginx/html/index.html

# Make the paths a non-root UID needs writable.
RUN mkdir -p /tmp/client_temp && \
    chown -R 10001:10001 /usr/share/nginx/html /tmp && \
    chmod -R g+rwX /var/cache/nginx 2>/dev/null || true

USER 10001
EXPOSE 8080
