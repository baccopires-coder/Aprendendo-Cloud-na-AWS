# Etapa 2: Cuidando do servidor

## Objetivo

Operar uma instância EC2 como um servidor de verdade: verificar serviços, manter pacotes atualizados, ler logs e acompanhar o consumo de recursos.

## Visão geral

```mermaid
flowchart LR
    V["Eu (SSH)"] --> E["Instância EC2"]
    E --> S["Serviço httpd"]
    E --> L["Logs de segurança"]
    E --> C["CloudWatch"]
```

## O que pratiquei

### Serviço web

```bash
sudo systemctl status httpd.service
sudo systemctl start httpd.service
sudo systemctl stop httpd.service
```

Com o serviço ativo, confirmei no navegador que o Apache respondia pelo IP público da instância.

Resultado esperado: o serviço começa inativo e passa a `active (running)` depois do `start`.

![Status do httpd antes e depois do start](../imagens/02-systemctl-httpd.png)

### Atualização de pacotes

```bash
sudo yum check-update
sudo yum update --security
sudo yum upgrade -y
sudo yum history list
sudo yum history undo <número-da-transação>
```

Resultado esperado: o histórico lista a instalação do `httpd` como uma transação que pode ser desfeita.

![Histórico de transações do yum](../imagens/03-yum-history.png)

### AWS CLI

Instalei a versão 2 pelo instalador oficial, configurei as credenciais temporárias do ambiente e validei com uma consulta ao tipo da instância:

```bash
aws ec2 describe-instance-attribute --instance-id <id-da-instância> --attribute instanceType
```

### Logs

```bash
sudo less /var/log/secure
sudo lastlog
```

O log de segurança mostra as tentativas de autenticação. O `lastlog` mostra o último login de cada usuário.

### Monitoramento

Gerei carga de CPU e comparei duas visões do mesmo pico: o `top`, de dentro da máquina, e o dashboard do CloudWatch, de fora.

## O que aprendi

- "Instalado" não é "em execução": um serviço pode estar carregado e parado.
- `yum update --security` aplica apenas correções de segurança, sem atualizar tudo.
- `yum history undo` desfaz uma transação inteira, como um rollback de instalação.
- O CloudWatch agrega métricas em períodos de 5 minutos por padrão, então picos curtos aparecem suavizados.
- Muitas falhas de login vindas do mesmo IP no log de segurança indicam tentativa de força bruta.
- O `lastlog` ajuda a achar contas que nunca foram usadas.

## Em produção eu faria diferente

- Usar uma **IAM Role** anexada à instância em vez de colar chaves de acesso em arquivo. As credenciais do exercício eram temporárias, mas ainda assim nunca devem ir para o Git.
- Automatizar atualizações com o **Systems Manager Patch Manager**, em vez de rodar `yum` à mão.
- Instalar o **agente do CloudWatch**, porque memória e disco não são publicados por padrão.
- Enviar os logs ao **CloudWatch Logs** e criar um alarme para falhas de login.

## Extensão

Itens planejados em [próximos passos](../proximos-passos/): alarme de CPU com SNS, IAM Role e envio de logs ao CloudWatch.
