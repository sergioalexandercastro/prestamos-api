# Imagen base: Linux con Java 25 para ejecutar la aplicacion
FROM eclipse-temurin:25-jre

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar el JAR generado por Maven
COPY target/*.jar app.jar

# Puerto de la aplicacion
EXPOSE 8080

# Ejecutar la API
ENTRYPOINT ["java", "-jar", "app.jar"]
