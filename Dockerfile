# Dockerfile untuk proyek statis cara buka blokir muamalat
FROM nginx:alpine

# Hapus konfigurasi default nginx
RUN rm -rf /etc/nginx/conf.d/default.conf

# Salin konfigurasi nginx kustom
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Salin file statis ke direktori nginx
COPY index.html /usr/share/nginx/html/
COPY contact.md /usr/share/nginx/html/contact.md
COPY cara_buka_blokir.md /usr/share/nginx/html/cara_buka_blokir.md

# Ekspor port
EXPOSE 80

# Jalankan nginx
CMD ["nginx", "-g", "daemon off;"]