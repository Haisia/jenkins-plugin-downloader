FROM jenkins/jenkins:2.522-jdk17
LABEL authors="haisia"
WORKDIR /opt/jenkins-plugin-downloader

COPY jenkins-plugin-manager-2.13.2.jar ./

RUN mkdir output

CMD ["java", "-jar", "jenkins-plugin-manager-2.13.2.jar", "--plugin-download-directory", "./output", "--plugin-file", "plugins.txt"]