# Etapa 3: Automação com Bash

## Objetivo

Escrever meu primeiro script do zero. Requisitos: criar 25 arquivos vazios por execução, com nomes `<nome><número>`, continuando a numeração do maior número que já existir, sem digitar números no código.

## Como funciona

```mermaid
flowchart TD
    A["Início"] --> B["Procura arquivos nome + número"]
    B --> C["Extrai o maior número (ou 0)"]
    C --> D["Cria os 25 próximos com touch"]
    D --> E["Mostra o intervalo criado"]
```

O script está em [criar_arquivos.sh](criar_arquivos.sh).

## Como testar

```bash
chmod +x criar_arquivos.sh
./criar_arquivos.sh     # cria bacco1 até bacco25
./criar_arquivos.sh     # cria bacco26 até bacco50
ls -l                   # todos com 0 bytes
ls bacco* | wc -l     # 50
```

Resultado esperado:

![Duas execuções do script](../imagens/04-script-bash.png)

Note que o `ls` lista `bacco10` antes de `bacco2`, porque ordena como texto. É o mesmo problema que o script evita ao comparar números.

Rodar duas vezes é o teste que prova a lógica: a segunda execução precisa continuar de onde a primeira parou, sem sobrescrever nada.

## Decisões que aprendi a tomar

- **Comparar números, não texto.** Ordenados como texto, `bacco10` vem antes de `bacco2`. O script extrai o número e compara numericamente.
- **`10#$num`** faz o Bash tratar o valor como decimal. Sem isso, números com zero à esquerda poderiam ser lidos como octal.
- **`shopt -s nullglob`** evita que o padrão `bacco[0-9]*` seja tratado como texto literal quando ainda não existe nenhum arquivo, o que acontece na primeira execução.

## O que aprendi

Automação não é só repetir comandos: é ler o estado atual e decidir o próximo passo.

## Extensão

- Receber o nome e a quantidade por parâmetro, como `./criar_arquivos.sh joao 50`.
- Validar entradas e adicionar `set -euo pipefail`.
- Agendar com `cron` e enviar o resultado para o S3.
