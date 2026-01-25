# Stage 1: Build the application
FROM maven:3.8-openjdk-17 AS builder

ARG VERSION=${VERSION}

WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline

# Copy source code
COPY src ./src

ENV SPRING_FLYWAY_ENABLED=false
RUN mvn package -Dversion.application=${VERSION} -DskipTests=false

# Stage 2: Runtime
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Install Yandex CA certificate and curl for healthchecks
RUN apt-get update && apt-get install -y wget curl ca-certificates && \
    mkdir -p /usr/local/share/ca-certificates/yandex && \
    wget "https://storage.yandexcloud.net/cloud-certs/CA.pem" \
         -O /usr/local/share/ca-certificates/yandex/YandexInternalRootCA.crt && \
    update-ca-certificates && \
    keytool -importcert -noprompt -trustcacerts -alias yandex \
            -file /usr/local/share/ca-certificates/yandex/YandexInternalRootCA.crt \
            -keystore $JAVA_HOME/lib/security/cacerts \
            -storepass changeit && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# директория и переменные для логов приложения и отчётов
RUN mkdir -p /app/logs
ENV LOG_PATH=/app/logs
ENV REPORT_PATH=/app/logs

# Copy the built JAR from builder stage
COPY --from=builder /app/target/*.jar sausage-store.jar

# Copy startup script
COPY startup.sh /app/startup.sh
RUN chmod +x /app/startup.sh

# Spring Boot and Flyway configuration
ENV SPRING_FLYWAY_ENABLED=true

EXPOSE 8080

CMD ["/app/startup.sh"]
