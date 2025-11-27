##############################
# Stage 1 — Dependency Cache
##############################
FROM maven:3.9.6-eclipse-temurin-17 AS deps

WORKDIR /app

# Copy only pom.xml for caching dependencies
COPY pom.xml .
RUN mvn -B dependency:go-offline


##############################
# Stage 2 — Build JAR
##############################
FROM maven:3.9.6-eclipse-temurin-17 AS builder

WORKDIR /app

COPY --from=deps /root/.m2 /root/.m2

COPY . .
RUN mvn -B clean package -DskipTests


##############################
# Stage 3 — Distroless Runtime
##############################
FROM gcr.io/distroless/java17-debian11

WORKDIR /app

# Create non-root user
USER 1000

# Copy the built JAR
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]

