# Aprendendo cloud na prática

Por Bacco Pires

Estou aprendendo cloud na Escola da Nuvem, e estou documentando as práticas em laboratórios da AWS de forma a marcar meu progresso, desafios e dificuldades encontradas ao longo do caminho.

## O caminho

| Etapa | Pergunta que responde | Principais técnicas |
| --- | --- | --- |
| [1. Terminal Linux](1-terminal-linux/) | Como converso com um servidor? | SSH, pipes, `sort`, `cut`, `sed`, `grep`, `alias`, `PATH` |
| [2. Cuidando do servidor](2-cuidando-do-servidor/) | Como mantenho uma instância saudável e segura? | `systemctl`, `yum`, AWS CLI, `top`, CloudWatch, logs |
| [3. Automação com Bash](3-automacao-bash/) | Como evito repetir trabalho manual? | Script Bash, laços, comparação numérica |
| [4. Redes na AWS](4-redes-vpc/) | Como uma instância chega à internet? | VPC, sub-redes, internet gateway, IP público e privado |

## Como estudo

1. Realizo o exercício e anoto o que aconteceu.
2. Comparo o resultado com o esperado e investigo as diferenças.
3. A partir disso, explico o os resultados e as minhas experiências.


## Próximos passos

A lista completa está em [proximos-passos](proximos-passos/). Em resumo: alarme de CPU no CloudWatch com aviso por e-mail, IAM Role em vez de chaves de acesso, backup agendado para o S3 e uma VPC montada do zero com Terraform.

## Observações

- Faço os exercícios no Ubuntu via WSL, em um computador com Windows. Os ajustes que isso exigiu estão na [etapa 1](1-terminal-linux/).
- Os exercícios vêm de uma plataforma de treinamento. Aqui descrevo o que fiz e aprendi.
- Nenhuma credencial, IP ou identificador de conta é publicado neste repositório.

## Contato

Bacco Pires

LinkedIn: (https://www.linkedin.com/in/bacco-pires/)
