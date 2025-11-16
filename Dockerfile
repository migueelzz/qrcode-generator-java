FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar


#ARG AWS_ACCESS_KEY_ID
#ARG AWS_SECRET_ACCESS_KEY
#
#ENV AWS_REGION=us-east-1
#ENV AWS_S3_BUCKET=qrcode-storage

ARG R2_ACCOUNT_ID
ARG R2_ACCESS_KEY_ID
ARG R2_SECRET_ACCESS_KEY
ARG R2_PUBLIC_URL

ENV R2_BUCKET_NAME=qrcode-storage

ENTRYPOINT ["java", "-jar", "app.jar"]