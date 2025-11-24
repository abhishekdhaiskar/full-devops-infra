FROM nginx:stable
COPY k8s/sample-app/index.html /usr/share/nginx/html/index.html
