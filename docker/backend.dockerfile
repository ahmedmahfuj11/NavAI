FROM eclipse-temurin:25-jdk

WORKDIR /app

COPY backend/.mvn .mvn
COPY backend/mvnw backend/pom.xml ./

RUN chmod +x mvnw && ./mvnw dependency:go-offline

COPY backend/src src

EXPOSE 8080

CMD ["./mvnw", "spring-boot:run"]