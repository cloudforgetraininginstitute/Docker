# ==========================================
# CloudForge Training Institute
# DevOps Training Portal
# ==========================================

# 1. Base Image
FROM nginx:alpine

# 2. Image Maintainer Information
LABEL maintainer="CloudForge Training Institute"
LABEL description="CloudForge DevOps Training Portal"
LABEL project="CloudForge Training Institute"

# 3. Build Time Arguments
ARG APP_VERSION=1.0.0
ARG BUILD_NUMBER=1

# 4. Environment Variables
ENV APP_NAME=CloudForge-DevOps-Portal
ENV APP_VERSION=${APP_VERSION}
ENV APP_ENV=production
ENV BUILD_NUMBER=${BUILD_NUMBER}

# 5. Set Working Directory
WORKDIR /usr/share/nginx/html

# 6. Shell Configuration
SHELL ["/bin/sh", "-c"]

# 7. Install Required Packages and Create Directories
RUN apk add --no-cache curl && \
    mkdir -p /usr/share/nginx/html/data && \
    mkdir -p /var/lib/cloudforge && \
    mkdir -p /tmp/client_temp /tmp/proxy_temp \
             /tmp/fastcgi_temp /tmp/uwsgi_temp /tmp/scgi_temp && \
    chown -R nginx:nginx /usr/share/nginx/html \
                         /var/lib/cloudforge /tmp

# 8. Copy Website Files
COPY --chown=nginx:nginx website/ ./

# 9. ADD Archive and Automatically Extract
ADD --chown=nginx:nginx website/data.tar.gz /usr/share/nginx/html/data/

# 10. Copy Nginx Configuration
COPY nginx.conf /etc/nginx/nginx.conf

# 11. Copy Entrypoint Script
COPY --chmod=755 entrypoint.sh /usr/local/bin/entrypoint.sh

# 12. Expose Application Port
EXPOSE 8080

# 13. Define Persistent Data Directory
VOLUME ["/var/lib/cloudforge"]

# 14. Configure Container Stop Signal
STOPSIGNAL SIGQUIT

# 15. Configure Health Check
HEALTHCHECK --interval=30s \
            --timeout=5s \
            --start-period=10s \
            --retries=3 \
            CMD curl -fsS http://127.0.0.1:8080/health || exit 1

# 16. Set Non-Root User
USER nginx

# 17. Define Entrypoint
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# 18. Define Default Command
CMD ["nginx", "-g", "daemon off;"]
