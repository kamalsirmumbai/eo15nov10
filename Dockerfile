# Stage 1: Build the application using Maven
FROM maven:3.9.5-amazoncorretto-17 AS build

# Set working directory inside the container
WORKDIR /app

# Copy pom.xml and download dependencies first
COPY server/pom.xml ./pom.xml
RUN mvn dependency:go-offline

# Copy the source code
COPY server/src ./src

# Build the jar
RUN mvn package -DskipTests

# Stage 2: Runtime image
FROM amazoncorretto:17
WORKDIR /app
EXPOSE 8080

# Copy the jar from build stage
COPY --from=build /app/target/evenodd-1.0.0.jar evenodd-app.jar

# Run the app
ENTRYPOINT ["java", "-jar", "evenodd-app.jar"]
