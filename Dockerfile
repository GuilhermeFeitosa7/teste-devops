# Usa uma imagem leve do servidor Nginx
FROM nginx:alpine

# Copia o nosso HTML para a pasta onde o Nginx serve os arquivos
COPY index.html /usr/share/nginx/html/index.html

# Informa que o container vai rodar na porta 80
EXPOSE 80