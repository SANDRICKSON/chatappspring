# Base image with Java 17
FROM eclipse-temurin:17-jdk-jammy

# Set working directory
WORKDIR /app

# Copy Maven wrapper and pom.xml first (for caching dependencies)
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .

# Copy the source code
COPY src ./src

# Make Maven wrapper executable
RUN chmod +x mvnw

# Build the project
RUN ./mvnw clean package -DskipTests

# Expose port (Render passes PORT environment variable)
ENV PORT 8080
EXPOSE ${PORT}

# Run the app
ENTRYPOINT ["java", "-jar", "target/app-0.0.1-SNAPSHOT.jar"]
