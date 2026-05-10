FROM continuumio/miniconda3

WORKDIR /workspace

RUN conda create -n trading \
    python=3.12 \
    numpy \
    pandas \
    scipy \
    scikit-learn \
    matplotlib \
    seaborn \
    tqdm \
    jupyterlab \
    -y

EXPOSE 8888

CMD ["conda", "run", "--no-capture-output", "-n", "trading", "jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
