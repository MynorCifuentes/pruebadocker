# Usa una imagen base oficial de Python
FROM python:3.11-slim

# Establece el directorio de trabajo en el contenedor
WORKDIR /app

# Copia los archivos de tu proyecto al contenedor
COPY . /app

# Instala las dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Expone el puerto en el que corre tu app Flask
EXPOSE 5000

# Comando para ejecutar tu app (ajusta según tu archivo principal)
CMD ["python", "app.py"]