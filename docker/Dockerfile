FROM ubuntu:22.04

ARG GODOT_VERSION=4.6.3-stable
ARG GODOT_RELEASE=4.6.3.stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN wget -q https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}/Godot_v${GODOT_RELEASE}_linux.x86_64.zip \
    && unzip Godot_v${GODOT_RELEASE}_linux.x86_64.zip \
    && mv Godot_v${GODOT_RELEASE}_linux.x86_64 /usr/local/bin/godot \
    && chmod +x /usr/local/bin/godot \
    && rm Godot_v${GODOT_RELEASE}_linux.x86_64.zip

RUN wget -q https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}/Godot_v${GODOT_RELEASE}_export_templates.tpz \
    && mkdir -p /root/.local/share/godot/export_templates/${GODOT_RELEASE} \
    && unzip Godot_v${GODOT_RELEASE}_export_templates.tpz -d /tmp/templates \
    && mv /tmp/templates/templates/* /root/.local/share/godot/export_templates/${GODOT_RELEASE}/ \
    && rm -f Godot_v${GODOT_RELEASE}_export_templates.tpz

WORKDIR /project
