# Assignment 4 – Docker Practice (Haseeb Ahmad)

An NGINX web server packaged as a Docker image built from **ubuntu:latest**.

## Files
| File | Purpose |
|------|---------|
| `index.html` | Web page served by NGINX |
| `mysite.conf` | NGINX server block: listens on port 80, serves `/var/www/mysite` |
| `Dockerfile` | Builds the image from `ubuntu:latest`, installs NGINX, copies `index.html` and `mysite.conf`, runs NGINX as the ENTRYPOINT |

## Build and run
```bash
docker build -t haseeb-nginx:1.0 .
docker run -d --name mysite -p 8080:80 haseeb-nginx:1.0
curl http://localhost:8080
```

## Stop and clean up
```bash
docker stop mysite && docker rm mysite
docker rmi haseeb-nginx:1.0
```
