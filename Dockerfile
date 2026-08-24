# 1. Update the base image to Java 17 (AdoptOpenJDK is now Eclipse Temurin)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /opt

# 2. Update the source path: Gradle builds inside 'build/libs/', not 'target/'
COPY build/libs/*.jar /opt/app.jar

# 3. Keep your custom execution line
ENTRYPOINT exec java $JAVA_OPTS -jar app.jar
