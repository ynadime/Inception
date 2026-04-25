FROM debian:12

RUN apt-get update && apt-get -y install wget

WORKDIR /usr/local/bin

RUN wget https://github.com/google/cadvisor/releases/download/v0.56.2/cadvisor-v0.56.2-linux-amd64 -O cadvisor && chmod +x cadvisor

ENTRYPOINT ["./cadvisor"]