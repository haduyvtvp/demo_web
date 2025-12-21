# Build stage: Dùng Maven build JAR
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Run stage: Dùng OpenJDK run JAR
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=build /app/target/myapp-1.0.0.jar app.jar  # Thay 'myapp-1.0.0.jar' bằng tên JAR thực
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]