# Aprendendo cloud na prática

Por Bacco Pires

Sou iniciante em cloud e documento aqui o que pratico em laboratórios da AWS: o que fiz, o que aprendi, onde errei e como eu evoluiria cada exercício em produção.

O repositório segue a ordem em que as dúvidas surgem. Primeiro aprendo a conversar com um servidor Linux, depois a cuidar dele, a automatizar o trabalho repetitivo e, por fim, a conectá-lo à internet.

## O caminho

| Etapa | Pergunta que responde | Principais técnicas |
| --- | --- | --- |
| [1. Terminal Linux](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/1-terminal-linux) | Como converso com um servidor? | SSH, pipes, `sort`, `cut`, `sed`, `grep`, `alias`, `PATH` |
| [2. Cuidando do servidor](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/2-cuidando-do-servidor) | Como mantenho uma instância saudável e segura? | `systemctl`, `yum`, AWS CLI, `top`, CloudWatch, logs |
| [3. Automação com Bash](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/3-automacao-bash) | Como evito repetir trabalho manual? | Script Bash, laços, comparação numérica |
| [4. Redes na AWS](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/4-redes-vpc) | Como uma instância chega à internet? | VPC, sub-redes, internet gateway, IP público e privado |

## Como estudo

1. Executo o exercício e anoto o que realmente aconteceu, não só o que o roteiro descreve.
2. Comparo o resultado com o esperado e investigo qualquer diferença.
3. Explico com minhas palavras. Se não consigo, volto ao exercício.
4. Estendo o conceito com algo que o exercício não pediu, na minha própria conta e com atenção ao custo.

## Próximos passos

A lista completa está em [proximos-passos](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/proximos-passos). Em resumo: alarme de CPU no CloudWatch com aviso por e-mail, IAM Role em vez de chaves de acesso, backup agendado para o S3 e uma VPC montada do zero com Terraform.

## Observações

- Faço os exercícios no Ubuntu via WSL, em um computador com Windows. Os ajustes que isso exigiu estão na [etapa 1](https://github.com/baccopires-coder/Aprendendo-Cloud-na-AWS/tree/main/1-terminal-linux).
- Os exercícios vêm de uma plataforma de treinamento. Aqui descrevo o que fiz e aprendi com minhas palavras, sem reproduzir os roteiros.
- Nenhuma credencial, IP ou identificador de conta é publicado neste repositório.

## Contato

Bacco Pires

LinkedIn: [linkedin.com/in/bacco-pires](https://www.linkedin.com/in/bacco-pires/)
