# Base image: latest Ubuntu
FROM ubuntu:latest

LABEL maintainer="Haseeb Ahmad" \
      description="Assignment 4 - NGINX web server on ubuntu:latest"

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install NGINX and remove the default site
RUN apt-get update && \
    apt-get install -y --no-install-recommends nginx && \
    rm -rf /var/lib/apt/lists/* && \
    rm -f /etc/nginx/sites-enabled/default

# Copy the web page and the NGINX site configuration into the image
COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/sites-available/mysite.conf

# Enable the site and test the NGINX configuration at build time
RUN ln -s /etc/nginx/sites-available/mysite.conf /etc/nginx/sites-enabled/mysite.conf && \
    nginx -t

# NGINX listens on port 80
EXPOSE 80

# Run NGINX in the foreground as the container's main process
ENTRYPOINT ["nginx", "-g", "daemon off;"]
