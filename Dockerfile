# Use OpenJDK image
FROM openjdk:17-jdk-slim

# Set working directory
WORKDIR /app

# Copy the Spring Boot JAR into the container
COPY target/app.jar app.jar

# Expose port
EXPOSE 8383

# Run the app
ENTRYPOINT ["java","-jar","app.jar"]