#!/usr/bin/env bash
# MyStudyHub 阶段 8 手动 Docker 自定义网络编排与 Linux 线上排障命令速查

# 1. 创建自定义桥接网络（让容器之间可以通过容器名直呼互通）
docker network create mystudy-net

# 2. 启动 MySQL 8 容器并挂载持久化数据卷 + 初始化建表脚本
docker run -d --name mystudy-mysql --network mystudy-net -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=123456 -e MYSQL_DATABASE=mystudy -e TZ=Asia/Shanghai \
  -v mystudy_mysql_data:/var/lib/mysql \
  mysql:8.0

# 3. 构建并启动 SpringBoot3 后端容器
docker build -f deploy/Dockerfile -t mystudy-server:1.0 .
docker run -d --name mystudy-server --network mystudy-net -p 8080:8080 \
  -e SPRING_PROFILES_ACTIVE=mysql -e MYSQL_HOST=mystudy-mysql -e MYSQL_PASSWORD=123456 \
  -v mystudy_uploads:/app/uploads \
  mystudy-server:1.0

# 4. 启动 Nginx 静态托管与 /api/ 反向代理容器
docker run -d --name mystudy-nginx --network mystudy-net -p 80:80 \
  -v "$(pwd)/mystudy-frontend/dist:/usr/share/nginx/html:ro" \
  -v "$(pwd)/deploy/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:1.27-alpine

# 5. 高频线上排障命令
# docker ps -a
# docker logs -f mystudy-server
# tail -f app.log | grep -i error
# ps -ef | grep java
# ss -tulpn | grep 8080
