FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
RUN mkdir -p /root/.m2 && printf '<settings><mirrors><mirror><id>google-central</id><mirrorOf>central</mirrorOf><url>https://maven-central.storage-download.googleapis.com/maven2/</url></mirror></mirrors></settings>' > /root/.m2/settings.xml
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests -Dmaven.wagon.http.retryHandler.count=5

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
