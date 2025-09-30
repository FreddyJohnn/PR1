# Dockerfile

# Usamos la base de Python 3.10
FROM python:3.10-slim

# Establecemos el directorio de trabajo
WORKDIR /app

# Copia los archivos de requerimientos, app.py, templates y static
COPY requirements.txt .
COPY app.py .
COPY templates/ templates
COPY static/ static

# INSTALACIÓN CRÍTICA: Añadimos flags para forzar el modo de un solo hilo
# Esto soluciona el error "RuntimeError: can't start new thread" en entornos restringidos.
RUN python -m pip install --no-cache-dir --no-build-isolation --progress-bar off -r requirements.txt

# Expone el puerto 5000
EXPOSE 5000

# Comando para iniciar la aplicación usando Gunicorn (servidor estable)
# Asume que tu instancia de Flask se llama 'app' dentro de 'app.py'
CMD ["python", "-m", "gunicorn", "-b", "0.0.0.0:5000", "--workers", "1", "--threads", "1", "app:app"]
