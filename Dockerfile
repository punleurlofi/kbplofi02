# Use official OpenJDK image
FROM eclipse-temurin:21-jdk-alpine

# Install bash for Gradle wrapper (required on Alpine)
RUN apk add --no-cache bash

# Set working directory
WORKDIR /app

# Copy Gradle files first for better caching
COPY gradlew .
COPY build.gradle .
COPY settings.gradle .
COPY gradle/wrapper/gradle-wrapper.jar gradle/wrapper/
COPY gradle/wrapper/gradle-wrapper.properties gradle/wrapper/

# Copy source code
COPY src ./src

# Give Gradle wrapper execute permission
RUN chmod +x ./gradlew

# Build the project
RUN ./gradlew build -x test --no-daemon

# Run the JAR - USE YOUR ACTUAL JAR FILENAME
CMD ["java", "-jar", "build/libs/kbplotf02-0.0.1-SNAPSHOT.jar"]