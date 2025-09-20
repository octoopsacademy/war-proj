FROM tomcat:9.0-jdk17

RUN apt-get update && \
    apt-get install -y maven && \
    apt-get clean

WORKDIR /usr/src/app

COPY . .

RUN mvn clean package 
RUN rm -rf /usr/local/tomcat/webapps/*
RUN cp target/*.war /usr/local/tomcat/webapps/ROOT.war
CMD ["catalina.sh", "run"]



