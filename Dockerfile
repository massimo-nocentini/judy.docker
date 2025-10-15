

FROM ubuntu:latest

WORKDIR /home/ubuntu

RUN apt-get update && apt-get upgrade -y && apt-get install -y wget clang make build-essential git sudo libreadline-dev gfortran

RUN wget --no-verbose https://netcologne.dl.sourceforge.net/project/judy/judy/Judy-1.0.5/Judy-1.0.5.tar.gz \
	&& tar xf Judy-1.0.5.tar.gz && cd judy-1.0.5 \
	&& CC="clang" CXX="clang++" ./configure --enable-64-bit \
	&& make && sudo make install && cd .. && rm -rf judy-1.0.5 Judy-1.0.5.tar.gz
