# Imagen oficial de AWS Lambda para Python
FROM public.ecr.aws/lambda/python:3.11

# Copiar archivos de dependencias
COPY requirements.txt .

# Instalar dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código de la aplicación
COPY app.py .

# Comando de inicio para Lambda
CMD ["app.mangum_handler"]