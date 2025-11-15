# Stage 1: Build the application using a Maven image
FROM maven:3.9.5-amazoncorretto-17 AS build

# Set the working directory inside the container
WORKDIR /app/server

# Copy the pom.xml and download dependencies first (for better caching)
COPY pom.xml .
RUN mvn dependency:go-offline

# Copy the rest of the source code
COPY src ./src

# Package the application into an executable JAR
RUN mvn package -DskipTests

# Stage 2: Create the final, lightweight runtime image
# We use a lean JRE image for the final deployable container
FROM amazoncorretto:17-jre

# Set the working directory inside the runtime container
WORKDIR /app

# Expose the default Spring Boot port
EXPOSE 8080

# Copy the built JAR from the build stage to the runtime stage
COPY --from=build /app/server/target/evenodd-1.0.0.jar evenodd-app.jar

# Define the command to run the application
ENTRYPOINT ["java", "-jar", "evenodd-app.jar"]