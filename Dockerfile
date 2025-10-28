FROM mono:latest 
MAINTAINER Stephane Bernigaud 

#RUN apt-get update 
#RUN apt-get install -y -q \
#	wget
RUN curl -k https://v3.captvty.fr/linux -o /tmp/captvty.html

RUN curl  -k http:$(grep dl\ tar /tmp/captvty.html | cut -d= -f3 | cut -d\" -f2) -o /tmp/captvty.tar.gz

RUN mkdir  -p /opt/captvty && \
     tar xvfz /tmp/captvty.tar.gz  -C /opt/captvty


#RUN /bin/bash  -c "cd /opt/captvty && alias ll='ls-als' && ls -als"A

RUN cd  /opt/captvty  && mono Captvty.exe
