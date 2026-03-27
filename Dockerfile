FROM python:3.11-slim

# Instala ferramentas básicas de compilação
RUN apt-get update && apt-get install -y build-essential curl && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Instala o OpenBB (isso vai baixar a versão estável mais recente)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Expõe a porta oficial da V4
EXPOSE 6900

# Comando para ligar o servidor conforme a documentação que você enviou
CMD ["openbb-api", "--host", "0.0.0.0", "--port", "6900"]
