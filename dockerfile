FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y tomcat9 default-jdk-headless && \
    apt-get clean

COPY target/myapp.war /var/lib/tomcat9/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
