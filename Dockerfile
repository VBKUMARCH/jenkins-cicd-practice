FROM eclipse-temurin:21-jre
WORKDIR /app
COPY target/jenkins-cicd-practice-1.0-SNAPSHOT.jar app.jar
CMD ["java", "-cp", "app.jar", "com.vbkumar.App"]