# Etapa 1: Terminal Linux

## Objetivo

Aprender a trabalhar com um servidor Linux apenas pela linha de comando: conectar por SSH, manipular dados com comandos simples e combiná-los.

## Ambiente: Ubuntu no WSL

Uso Windows, então rodo o terminal Linux pelo Ubuntu no WSL. O desafio é que o que baixo pelo navegador, como a chave `.pem` do laboratório, fica no Windows, e não no sistema de arquivos do Linux.

- Os discos do Windows aparecem no Linux dentro de `/mnt/c`. A pasta de downloads fica em `/mnt/c/Users/<usuário>/Downloads`.
- Para não digitar esse caminho toda vez, criei um atalho na minha pasta pessoal do Linux: um link simbólico para os downloads do Windows.

```bash
ln -s /mnt/c/Users/<usuário>/Downloads ~/wind-downloads
cd ~/wind-downloads
```

- O `chmod` não tem efeito pleno em arquivos dentro de `/mnt/c`, e o SSH recusa chaves com permissão aberta demais. A solução é copiar a chave para o sistema de arquivos do Linux e ajustar a permissão lá:

```bash
cd ~/wind-downloads
mkdir -p ~/.ssh
cp labsuser.pem ~/.ssh/
chmod 400 ~/.ssh/labsuser.pem
ssh -i ~/.ssh/labsuser.pem ec2-user@<ip-da-instância>
```

- Scripts escritos em editores do Windows podem trazer quebras de linha no formato do Windows, e o Bash reclama. Crie o arquivo pelo próprio terminal (`nano`) ou salve com quebra de linha LF.

## O que pratiquei

Conectei por SSH a uma instância EC2 com Amazon Linux e usei os comandos abaixo.

| Comando | Para que serve | Exemplo |
| --- | --- | --- |
| `tee` | Grava a saída na tela e em arquivo ao mesmo tempo | `hostname \| tee host.txt` |
| `sort` | Ordena linhas | `sort -t ',' -k 2 -n dados.csv` |
| `grep` | Filtra linhas por padrão | `grep Paris dados.csv` |
| `cut` | Extrai colunas | `cut -d ',' -f 1 cidades.csv` |
| `sed` | Substitui texto | `sed 's/,/./' cidades.csv` |
| `alias` | Cria atalhos | `alias backup='tar -cvzf'` |
| `tar` | Agrupa e compacta pastas | `backup copia.tar.gz minha-pasta` |

## A ideia central: o pipe

O pipe (`|`) liga comandos: a saída de um vira a entrada do próximo.

```mermaid
flowchart LR
    A["cidades.csv"] --> B["cut -d ',' -f 1"]
    B --> C["sort"]
    C --> D["lista de cidades ordenada"]
```

```bash
cut -d ',' -f 1 cidades.csv | sort
```

Resultado esperado no terminal:

![Saída dos comandos cut, sort e sed](../imagens/01-pipes.png)

## O que aprendi

- `sort` sem opções ordena como texto. Para ordenar números é preciso a opção `-n`.
- `sed 's/a/b/'` troca só a primeira ocorrência de cada linha. A flag `g` troca todas.
- O shell só executa um programa pelo nome se a pasta dele estiver na variável `PATH`. Fora dela é preciso informar o caminho, como `./script.sh`.
- Alias e `PATH` definidos no terminal desaparecem ao fechar a sessão.

## Erros e dúvidas

Ao revisar um comando que combinava `find`, pipe e `grep` com um nome de arquivo, percebi que o `grep` lia o arquivo informado e ignorava o que vinha pelo pipe. O `find` não fazia nada ali. A forma correta era `grep Paris arquivo.csv`. A lição foi entender o papel de cada parte do comando em vez de copiar.

## Como fica no dia a dia

Para manter um alias ou um ajuste de `PATH` em toda nova sessão, grave no `~/.bashrc`:

```bash
echo "alias backup='tar -cvzf'" >> ~/.bashrc
echo 'export PATH=$PATH:$HOME/bin' >> ~/.bashrc
```

## Extensão

Os comandos desta etapa são a base do script da [etapa 3](../3-automacao-bash/).
