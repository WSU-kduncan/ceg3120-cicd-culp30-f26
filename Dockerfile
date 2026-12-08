FROM nginx:alpine

COPY ./web-content/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
