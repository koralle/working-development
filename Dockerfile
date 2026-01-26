FROM ubuntu:26.04

# sudoできるユーザーの作成
RUN usermod -aG sudo ubuntu

RUN apt update -y
RUN apt install curl -y
RUN apt install sudo -y
RUN curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install linux \
  --extra-conf "sandbox = false" \
  --init none \
  --no-confirm
ENV PATH="${PATH}:/nix/var/nix/profiles/default/bin"

USER ubuntu
WORKDIR /workspace
