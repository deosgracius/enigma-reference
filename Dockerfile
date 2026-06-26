FROM nginx:1.27-alpine
COPY index.html /usr/share/nginx/html/index.html
# nginx serves on port 80 by default
EXPOSE 80
