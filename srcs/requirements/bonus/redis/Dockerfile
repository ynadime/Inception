FROM debian:12

RUN apt-get update && apt-get install -y redis-server

ENTRYPOINT ["redis-server", "--bind", "0.0.0.0", "--protected-mode", "no"]
