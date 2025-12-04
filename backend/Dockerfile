# Stage 1: Build the application
FROM maven:3.8-openjdk-17 AS builder

WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline

# Copy source code
COPY src ./src

# Build the application with Flyway disabled for testing
ENV SPRING_FLYWAY_ENABLED=false
RUN mvn package -DskipTests=false

# Stage 2: Runtime
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Install Yandex CA certificate
RUN apt-get update && apt-get install -y wget ca-certificates && \
    mkdir -p /usr/local/share/ca-certificates/yandex && \
    wget "https://storage.yandexcloud.net/cloud-certs/CA.pem" \
         -O /usr/local/share/ca-certificates/yandex/YandexInternalRootCA.crt && \
    update-ca-certificates && \
    keytool -importcert -noprompt -trustcacerts -alias yandex \
            -file /usr/local/share/ca-certificates/yandex/YandexInternalRootCA.crt \
            -keystore $JAVA_HOME/lib/security/cacerts \
            -storepass changeit && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Copy the built JAR from builder stage
COPY --from=builder /app/target/*.jar app.jar

# Copy startup script
COPY startup.sh /app/startup.sh
RUN chmod +x /app/startup.sh

# Database connection parameters (will be set via .env file)
ENV PSQL_ADMIN=""
ENV PSQL_PASSWORD=""
ENV PSQL_HOST=""
ENV PSQL_PORT=""
ENV PSQL_DBNAME=""
ENV MONGO_USER=""
ENV MONGO_PASSWORD=""
ENV MONGO_HOST=""
ENV MONGO_DATABASE=""
ENV MONGO_PORT=""
ENV MONGO_REPLICA_SET=""

# Spring Boot and Flyway configuration
ENV SPRING_FLYWAY_ENABLED=true

EXPOSE 8080

CMD ["/app/startup.sh"]
