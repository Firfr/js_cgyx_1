- 原项目地址
  - GitHub仓库 https://github.com/wanghao221/moyu
- 我汉化和构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/js_cgyx_1
  - Gitee仓库 https://gitee.com/firfe/js_cgyx_1

## 玩法

只能用电脑打开，左右控制方向，上起跳。吃完所有金币进入下一关(共4关)

## 关卡设置说明

- 关卡代码位置：`js/script.js`中的第一行数组`LEVELS`中
- 关卡代码格式
  - `@` 玩家的起点位置，只能有一个。
  - `x` 墙壁
  - `!` 静止的岩浆
  - `v` 垂直向下流动岩浆的起始位置
  - `=` 左右移动的岩浆
  - `|` 上下移动的岩浆
  - `o` 星星

## 汉化&修改

当前制作镜像版本(或截止更新日期)：2025年08月21日

原项目没有docker镜像，我制作了docker镜像。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201)

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。

有其他的项目的汉化需求，欢迎提issue。或其他方式联系通知。

### 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5136`，可通过设置参数来指定监听端口。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/js_cgyx_1:2025.08.21
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/js_cgyx_1:2025.08.21-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/js_cgyx_1:2025.08.21
    ```
  - ARM64镜像
    ```bash
    firfe/js_cgyx_1:2025.08.21-arm64
    ```

### docker run 命令部署

```bash
docker run -d \
--name js_cgyx_1 \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5136:5136 \
swr.cn-north-4.myhuaweicloud.com/firfe/js_cgyx_1:2025.08.21
```
在命令最后追加`-p 端口`自定义端口

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: js_cgyx_1
services:
  js_cgyx_1:
    container_name: js_cgyx_1
    image: swr.cn-north-4.myhuaweicloud.com/firfe/js_cgyx_1:2025.08.21
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5136:5136
    # 指定端口
    # command: ["-p", "自定义端口"] 
```

### 效果截图

![第三关](图片/第三关.png)
