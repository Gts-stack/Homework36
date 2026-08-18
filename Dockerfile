FROM ubuntu:16.04

RUN sed -i 's/archive.ubuntu.com/old-releases.ubuntu.com/g' /etc/apt/sources.list && \
    sed -i 's/security.ubuntu.com/old-releases.ubuntu.com/g' /etc/apt/sources.list

RUN apt-get update && apt-get install -y g++ nano
COPY hello.cpp /hello.cpp
RUN g++ -o /hello /hello.cpp
CMD ["/hello"]