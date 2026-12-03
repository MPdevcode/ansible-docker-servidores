# Automatización con Ansible sobre 5 servidores Ubuntu en Docker

Práctica ITLA: se levantan 5 servidores Ubuntu (contenedores Docker con SSH) y se administran con Ansible.

## Estructura

```
.
├── Dockerfile          # Imagen Ubuntu 24.04 con SSH, usuario ansible/ansible y sudo sin password
├── docker-compose.yml  # 5 servidores (servidor1..servidor5)
├── inventario.ini      # Nombres, IPs/puertos, usuario y clave
├── ansible.cfg         # Usa inventario.ini e ignora la verificación de llaves SSH
├── ping.yml            # Playbook de prueba de conexión
└── playbook.yml        # Playbook principal de la práctica
```

## Servidores

| Servidor | IP en la red Docker | Acceso desde el host |
|---|---|---|
| servidor1 | 172.30.0.11 | 127.0.0.1:2221 |
| servidor2 | 172.30.0.12 | 127.0.0.1:2222 |
| servidor3 | 172.30.0.13 | 127.0.0.1:2223 |
| servidor4 | 172.30.0.14 | 127.0.0.1:2224 |
| servidor5 | 172.30.0.15 | 127.0.0.1:2225 |

Usuario: `ansible` · Clave: `ansible` · sudo sin password.

## Pasos

### 1 y 2. Crear la imagen y levantar los 5 servidores

```bash
docker compose up -d --build
docker ps
```

### 3. Instalar Ansible

En Windows, primero instalar WSL desde PowerShell:

```powershell
wsl --install
```

Luego, en la terminal de Ubuntu (WSL) o en Linux:

```bash
sudo apt update
sudo apt install -y ansible sshpass
```

> `sshpass` es necesario para que Ansible se conecte por SSH usando usuario y clave.

### 4. Inventario y configuración

- `inventario.ini`: define los 5 servidores con su host, puerto, usuario y clave.
- `ansible.cfg`: apunta a `inventario.ini` y desactiva `host_key_checking` para ignorar la advertencia de SSH.

### 5. Ejecutar los playbooks

```bash
ansible-playbook ping.yml       # prueba de conexión
ansible-playbook playbook.yml   # automatización
```

## Qué automatiza `playbook.yml`

1. Actualiza el cache de APT.
2. Crea el usuario `itla`.
3. Crea la carpeta `/app`.
4. Crea el archivo `/app/hola.txt`.
5. Instala `cowsay` y `htop`, y muestra un mensaje con cowsay.

## Verificación

```bash
ansible servidores -m command -a "cat /app/hola.txt"
ansible servidores -m command -a "id itla"
ansible servidores -m command -a "which htop"
```

## Apagar

```bash
docker compose down
```

## Autor

Brayan Manuel Beltre Perez – ITLA
