FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update && apt-get install -y --no-install-recommends     wget curl xvfb fluxbox chromium-browser supervisor     python3 python3-pip net-tools     && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install KasmVNC (latest release)
RUN wget https://github.com/kasmtech/KasmVNC/releases/latest/download/kasmvncserver_1.3.0_amd64.deb     && dpkg -i kasmvncserver_1.3.0_amd64.deb || apt-get -f install -y     && rm kasmvncserver_1.3.0_amd64.deb

EXPOSE 6901
WORKDIR /workspace
