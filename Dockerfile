FROM nvidia/cuda:12.9.1-cudnn-devel-ubuntu24.04

# Instalar dependencias de Python
RUN apt-get update && apt-get install -y python3-venv python3-pip

# Crear entorno virtual
RUN python3 -m venv /opt/venv

# Activar entorno y actualizar pip
ENV PATH="/opt/venv/bin:$PATH"

RUN pip install --upgrade pip

RUN pip install jupyter

# Directorio de trabajo
WORKDIR /workspace

# Puerto por defecto de Jupyter
EXPOSE 8888

# Comando por defecto (redundante pero útil si corres docker run directo)
CMD ["bash", "-c", "jupyter notebook --ip=0.0.0.0 --port=8888 --no-browser --allow-root"]