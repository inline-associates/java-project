# Use the latest Maven version to build the application
FROM maven:latest AS build

# Set the working directory in the container
WORKDIR /app

# Copy the Maven project files
COPY joblisting/pom.xml .

# Update all packages to their latest versions
RUN apt-get update && apt-get upgrade -y

# Build the application
RUN mvn clean package

# Use a minimal Java runtime for the final image
FROM openjdk:21-jdk-slim

# Expose the port the app runs on
EXPOSE 8080

# Default command to run the application
CMD ["java", "-jar", "target/joblisting-0.0.1-SNAPSHOT.jar"]
