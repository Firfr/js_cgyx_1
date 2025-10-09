FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5136" ]

# 暴露端口
EXPOSE 5136

LABEL 原项目地址="https://github.com/wanghao221/moyu"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/js_cgyx_1"
LABEL Gitee主页="https://gitee.com/firfe/js_cgyx_1"

# docker buildx build --platform linux/amd64 --tag firfe/js_cgyx_1:2025.08.21 --load .
# docker buildx build --platform linux/arm64 --tag firfe/js_cgyx_1:2025.08.21-arm64 --load .
