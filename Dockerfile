FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5136" ]

# 暴露端口
EXPOSE 5136

# docker build -t firfe/js_cgyx_1:2025.08.21 .

