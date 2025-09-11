FROM quay.io/debezium/connect:2.5.4.Final

RUN ls /kafka/libs

# Copy custom JARs into the Kafka Connect libs directory
COPY ./libs/ojdbc8.jar /kafka/libs/ojdbc8.jar
COPY ./libs/xdb-21.9.0.0.jar /kafka/libs/xdb-21.9.0.0.jar
COPY ./libs/xmlparserv2-21.9.0.0.jar /kafka/libs/xmlparserv2-21.9.0.0.jar

USER root
# Full permissions for the folder /kafka/libs
RUN chmod -R 777 /kafka/libs


