
FROM tomcat:9.0

# Clear default Tomcat webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the compiled WAR from the builder stage as ROOT.war
COPY target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
