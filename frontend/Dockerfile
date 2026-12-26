FROM nginx:1.27-alpine

COPY index.html style.css timeline-data.js /usr/share/nginx/html/
COPY photo/ /usr/share/nginx/html/photo/
COPY vendor/ /usr/share/nginx/html/vendor/
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80