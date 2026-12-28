# Stage 1: Build the WAR file with Maven
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /workspace

# Download dependencies first for better layer caching
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and package into a WAR
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Deploy to Tomcat 9.0
FROM tomcat:9.0

# Clear default Tomcat webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the compiled WAR from the builder stage as ROOT.war
COPY --from=builder /workspace/target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
