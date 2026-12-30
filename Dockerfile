# Usa a imagem oficial leve do Nginx baseada em Alpine Linux
FROM nginx:alpine

# Remove os arquivos padrão da página inicial do Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copia os arquivos estáticos da pasta dist/ para o diretório público do Nginx
COPY dist/ /usr/share/nginx/html/

# Expõe a porta 80
EXPOSE 80

# Mantém o Nginx rodando em primeiro plano
CMD ["nginx", "-g", "daemon off;"]