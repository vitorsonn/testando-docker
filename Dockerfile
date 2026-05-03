#Pegando o maven para compilar o projeto e depois pegando a imagem do java para rodar a aplicação
FROM maven:3.8.4-openjdk-17 AS build
#Copiando o código fonte para dentro do container
COPY src /app/src
COPY pom.xml /app
#Acesando o diretorio do prjeto e rodando o comando de build para compilar o projeto
WORKDIR /app
RUN mvn clean install

#Pegando a imagem do java para rodar a aplicação
FROM eclipse-temurin:17-jre-alpine
#Criando um diretorio para a aplicação
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar


#Expondo a porta 8080 para acessar a aplicação
EXPOSE 8080

#Rodando a aplicação
CMD ["java", "-jar", "app.jar"]