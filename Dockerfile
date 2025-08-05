FROM ubuntu:25.04

RUN apt update && apt upgrade && apt install git-lfs

WORKDIR /geosolve-inference

RUN mkdir models

RUN pip3 install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu &&\
    pip3 install runpod

RUN curl -O https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-cli-linux-x86_64.tar.gz &&\
    tar -xf google-cloud-cli-linux-x86_64.tar.gz &&

COPY . .

