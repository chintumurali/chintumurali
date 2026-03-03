# ========================
# Base Image
# ========================
# Using OpenJDK 17 slim (Linux/Debian) as base
# Java is required for PySpark to run
FROM openjdk:17-jdk-slim

# ========================
# Environment Variables
# ========================
ENV SPARK_VERSION=3.5.1
ENV HADOOP_VERSION=3.3.5
ENV PYTHON_VERSION=3.11
ENV PYSPARK_PYTHON=python3
ENV PYSPARK_DRIVER_PYTHON=python3

# Set project working directory
WORKDIR /project

# ========================
# Install Python & System Utilities
# ========================
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    python3 \
    python3-pip \
    python3-dev \
    python3-setuptools \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Set python3 as default python
RUN update-alternatives --install /usr/bin/python python /usr/bin/python3 1

# Upgrade pip
RUN python -m pip install --upgrade pip

# ========================
# Install Python Packages
# ========================
COPY requirements.txt .
RUN pip install -r requirements.txt

# ========================
# Hadoop / Winutils Note
# ========================
# This Docker image runs on Linux — winutils.exe and hadoop.dll
# are NOT needed here. Spark works natively on Linux without them.
#
# winutils.exe and hadoop.dll are ONLY required if you run Spark
# DIRECTLY on a Windows machine (outside of Docker).
#
# Windows-only setup (outside Docker):
#   - Download from: https://github.com/cdarlint/winutils
#   - PySpark 3.5.x → use hadoop-3.3.5 folder
#   - Need both: winutils.exe AND hadoop.dll
#   - Set HADOOP_HOME=C:\hadoop in environment variables
#
# DO NOT uncomment the lines below unless you specifically need
# to run Spark on a Windows host without Docker:
# COPY hadoop/bin/winutils.exe /usr/local/hadoop/bin/winutils.exe
# COPY hadoop/bin/hadoop.dll   /usr/local/hadoop/bin/hadoop.dll
# ENV HADOOP_HOME=/usr/local/hadoop
# ENV PATH=$HADOOP_HOME/bin:$PATH

# ========================
# Create Project Directories
# ========================
RUN mkdir -p /project/data/raw \
             /project/data/processed \
             /project/notebooks \
             /project/src \
             /project/outputs

# ========================
# Copy Project Files
# ========================
COPY . /project/

# ========================
# Expose Ports
# ========================
# Jupyter Notebook
EXPOSE 8888
# Spark UI (optional, useful for debugging)
EXPOSE 4040

# ========================
# Default Command — Launch Jupyter
# ========================
CMD ["jupyter", "notebook", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--allow-root", \
     "--no-browser", \
     "--notebook-dir=/project/notebooks"]