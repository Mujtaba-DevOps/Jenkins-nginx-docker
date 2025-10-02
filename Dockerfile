FROM nginx:alpine

# Remove default nginx config
RUN rm /etc/nginx/conf.d/default.conf

# Copy custom config
COPY default.conf /etc/nginx/conf.d/

# Copy static HTML
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8000

CMD ["nginx", "-g", "daemon off;"]
