# Stage 1: Use Apache Tomcat with Java 21
FROM tomcat:10.1-jdk21-temurin

# Set application working directory
WORKDIR /usr/local/tomcat

# Remove default Tomcat applications
RUN rm -rf webapps/*

# Copy CloudForge application into Tomcat ROOT application
COPY src/main/webapp/ /usr/local/tomcat/webapps/ROOT/

# Expose Tomcat application port
EXPOSE 8080

# Start Tomcat in foreground
CMD ["catalina.sh", "run"]
