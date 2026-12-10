# --- Etapa 1: compilar el WAR con Maven ---
FROM maven:3-eclipse-temurin-25 AS build
WORKDIR /app

ENV MAVEN_OPTS="-Dfile.encoding=UTF-8"

COPY pom.xml .
RUN mvn -B -DskipTests dependency:go-offline

COPY src ./src
RUN mvn -B -DskipTests clean package

# --- Etapa 2: ejecutar en Tomcat 11 (Render) ---
FROM tomcat:11.0-jdk25-temurin

# La aplicación se despliega como raíz (/): https://tu-app.onrender.com/
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Se edita server.xml UNA VEZ al construir la imagen (no al arrancar):
#  1) el puerto HTTP se lee de la propiedad ${http.port}, que se define al iniciar con el $PORT de Render
#  2) se desactiva el puerto de apagado (8005)
#  3) se confía en el proxy de Render para saber que la conexión original era HTTPS
#  4) se activa la compresión de respuestas (HTML, CSS, JS, JSON), útil en datos móviles
# Si alguno de los cambios no se aplica, la construcción FALLA y el log muestra cómo quedó el archivo.
RUN sed -i \
      -e 's|<Server port="8005"|<Server port="-1"|' \
      -e 's|<Connector port="8080"|<Connector port="${http.port}" compression="on"|' \
      -e 's|</Host>|<Valve className="org.apache.catalina.valves.RemoteIpValve" protocolHeader="X-Forwarded-Proto" /></Host>|' \
      /usr/local/tomcat/conf/server.xml \
 && grep -n 'Server port\|Connector port\|RemoteIpValve' /usr/local/tomcat/conf/server.xml \
 && grep -q 'Server port="-1"' /usr/local/tomcat/conf/server.xml \
 && grep -q 'Connector port="${http.port}" compression="on"' /usr/local/tomcat/conf/server.xml \
 && grep -q 'RemoteIpValve' /usr/local/tomcat/conf/server.xml

# user.timezone: Render corre en UTC; con esto las fechas de pedidos y comprobantes salen en hora de Honduras.
ENV JAVA_OPTS="-Dfile.encoding=UTF-8 -Duser.language=es -Duser.country=HN -Duser.timezone=America/Tegucigalpa -XX:MaxRAMPercentage=70"

# Render define PORT (por defecto 10000). Si no existe, se usa 8080.
CMD ["sh", "-c", "JAVA_OPTS=\"$JAVA_OPTS -Dhttp.port=${PORT:-8080}\" exec catalina.sh run"]