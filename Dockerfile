# Build stage: Build JAR bằng Maven (giữ nguyên)
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Run stage: Chạy JAR bằng Eclipse Temurin (thay OpenJDK, dùng alpine cho slim/lightweight)
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app
# Sửa tên JAR: Thay 'demo-0.0.1-SNAPSHOT.jar' bằng tên thực từ mvn package (kiểm tra target/)
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]