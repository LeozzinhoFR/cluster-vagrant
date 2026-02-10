# 🐳 Cluster Docker Swarm Local com Vagrant e Hyper-V

Este projeto automatiza a criação de um cluster **Docker Swarm** local contendo 4 nós (1 Manager e 3 Workers) utilizando **Vagrant** e o provedor **Hyper-V** no Windows.

O provisionamento inclui a instalação automática do Docker Engine, inicialização do Swarm no nó mestre e a junção automática dos nós trabalhadores.

## 📋 Arquitetura

O ambiente é composto por 4 máquinas virtuais baseadas no **Ubuntu 20.04**:

| Hostname | Função | RAM | CPU | IP (Alvo) |
| --- | --- | --- | --- | --- |
| **node01** | **Manager** (Líder) | 512MB | 1 | 10.10.10.100 |
| **node02** | Worker | 512MB | 1 | 10.10.10.101 |
| **node03** | Worker | 512MB | 1 | 10.10.10.102 |
| **node04** | Worker | 512MB | 1 | 10.10.10.103 |

> **Nota:** A configuração de rede utiliza `public_network` (Bridge) no "Default Switch" do Hyper-V. Certifique-se de que os IPs definidos nos scripts sejam alcançáveis na sua rede local.

## 🚀 Pré-requisitos

* **Sistema Operacional:** Windows 10 ou 11 (Pro ou Enterprise).
* **Hyper-V:** Deve estar habilitado nas funcionalidades do Windows.
* **Vagrant:** Instalado e configurado no PATH.
* **Git:** (Opcional) Para clonar este repositório.

## 📂 Estrutura de Arquivos

* `Vagrantfile`: Define as máquinas virtuais, recursos (CPU/RAM) e provedor (Hyper-V). Configura pastas compartilhadas via SMB. 


* `instalar-docker.sh`: Script executado em **todos** os nós. Instala dependências, GPG keys e o Docker Community Edition. 


* `master.sh`: Executado apenas no **node01**. Inicializa o Swarm e exporta o token de junção para um arquivo compartilhado. 


* 
`worker.sh`: (Gerado automaticamente) Script criado pelo `master.sh` contendo o comando exato para os workers entrarem no cluster. 



## 🛠️ Como Executar

1. Abra o PowerShell como Administrador.
2. Navegue até a pasta do projeto.
3. Inicie o ambiente com o comando:
```powershell
vagrant up --provider=hyperv

```



### 🔐 Autenticação SMB (Passo Importante)

Durante a subida da máquina `node01`, o Vagrant solicitará **Usuário e Senha**. Isso é necessário para montar a pasta compartilhada (`/vagrant`) usando o protocolo SMB, permitindo que o Manager passe o token para os Workers.

* **Username:** Seu usuário do Windows (ex: `seu.email@outlook.com` ou `UsuarioLocal`).
* **Password:** A senha de login do Windows (não utilize o PIN/Biometria, use a senha real).

## ✅ Verificando o Cluster

Após o término do comando `vagrant up`, acesse o nó gerenciador para verificar o status do cluster:

1. Acesse o `node01` via SSH:
```powershell
vagrant ssh node01

```


2. Liste os nós ativos no Swarm:
```bash
sudo docker node ls

```



**Saída esperada:**
Você deve ver 4 nós listados, com o `node01` marcado como `Leader` e o status `Ready` para todos.

## 🛑 Comandos Úteis

* **Parar as máquinas (mantém o estado):**
```powershell
vagrant halt

```


* **Destruir o ambiente (apaga tudo):**
```powershell
vagrant destroy -f

```


*(Nota: Ao destruir, o arquivo `worker.sh` gerado deve ser deletado manualmente ou será sobrescrito na próxima execução).*

## ⚠️ Solução de Problemas

* **Erro de SMB/Mount:** Se houver erro ao montar pastas compartilhadas, verifique se suas credenciais do Windows estão corretas e se a rede está definida como "Privada" ou "Empresarial" (Firewalls em redes "Públicas" podem bloquear SMB).
* **Erro "No such file or directory" para `worker.sh`:** Significa que a pasta compartilhada não foi montada corretamente no `node01`. Destrua as máquinas (`vagrant destroy`) e suba novamente prestando atenção nas credenciais SMB.