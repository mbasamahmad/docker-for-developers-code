# A first attempt that works but produces a large image. Do not copy this one.
FROM debian:13
RUN apt-get update
RUN apt-get install -y qrencode curl vim
COPY . /app
WORKDIR /app
ENTRYPOINT ["qrencode", "-t", "ANSIUTF8"]
