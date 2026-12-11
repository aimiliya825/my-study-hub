# MyStudyHub 后端生产镜像（针对 2核2G 轻量云服务器优化 JVM 堆内存）
FROM eclipse-temurin:17-jre

WORKDIR /app

ENV TZ=Asia/Shanghai
ENV SPRING_PROFILES_ACTIVE=mysql
ENV MYSTUDY_UPLOAD_DIR=/app/uploads
ENV JAVA_OPTS="-Xms128m -Xmx384m"

COPY mystudy-backend/mystudy-web/target/mystudy-web-1.0.0.jar /app/app.jar

EXPOSE 8080

ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar"]
