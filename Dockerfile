FROM ubuntu:25.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt upgrade -y && apt install -y git-lfs python3 python3-pip python3-venv wget

WORKDIR /geosolve-inference

RUN python3 -m venv .venv

RUN mkdir models

RUN .venv/bin/pip3 install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu &&\
    .venv/bin/pip3 install runpod

RUN wget https://github.com/TheRealFanjin/geosolve-inference/raw/refs/heads/main/models/model_batch_20000.pt -O models/model.pt

COPY src/ src/

COPY models/ models/

CMD ["python3", "rp_handler.py"]

