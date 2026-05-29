FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y dos2unix

RUN dos2unix mvnw

RUN chmod +x mvnw

RUN ./mvnw clean package -DskipTests

CMD ["java", "-jar", "target/farm-insurance-service-0.0.1-SNAPSHOT.jar"]