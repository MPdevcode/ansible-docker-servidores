FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Servidor SSH, sudo y Python (Ansible necesita Python en los hosts)
RUN apt-get update && \
    apt-get install -y openssh-server sudo python3 python3-apt && \
    rm -rf /var/lib/apt/lists/*

# Usuario ansible con password ansible y sudo sin password
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    usermod -aG sudo ansible && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible && \
    chmod 0440 /etc/sudoers.d/ansible

# Permitir login SSH con password
RUN mkdir -p /var/run/sshd && \
    sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
