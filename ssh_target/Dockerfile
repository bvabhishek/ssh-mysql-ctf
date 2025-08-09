FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y software-properties-common && \
    apt-get install -y openssh-server apache2 sudo mysql-client && \
    mkdir /var/run/sshd && \
    rm -rf /var/lib/apt/lists/*


# Create user 'dev' with password (stage 1)
RUN useradd -m -s /bin/bash dev && echo 'dev:summer2025' | chpasswd

# place flag1 for SSH stage
RUN echo "FLAG1{ssh_stage_complete}" > /home/dev/flag1.txt && \
    chown dev:dev /home/dev/flag1.txt && chmod 600 /home/dev/flag1.txt

# Put MySQL creds in .my.cnf so attacker finds them after SSHing in
RUN <<EOT
cat > /home/dev/.my.cnf <<EOF
[client]
user=root
password=rootpass
EOF
EOT


# Create a tiny web page with a hidden comment containing username hint
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html


EXPOSE 22 80 

# small entrypoint to start both services
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
