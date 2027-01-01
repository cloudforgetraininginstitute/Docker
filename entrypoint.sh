#!/bin/sh

echo "======================================"
echo " CloudForge Training Institute"
echo "======================================"

echo "Application : ${APP_NAME}"
echo "Version     : ${APP_VERSION}"
echo "Environment : ${APP_ENV}"
echo "Build       : ${BUILD_NUMBER}"

# Generate runtime application information
printf '{"application":"%s","version":"%s","environment":"%s","build":"%s"}\n' \
    "$APP_NAME" "$APP_VERSION" "$APP_ENV" "$BUILD_NUMBER" \
    > /usr/share/nginx/html/app-info.json

echo "CloudForge application starting..."

# Execute the Docker CMD
exec "$@"
