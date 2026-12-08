# Etapa 4: Redes na AWS

## Objetivo

Entender como uma instância chega à internet e aprender a diagnosticar falhas de conectividade de forma ordenada.

## Cenário

Duas instâncias EC2 na mesma VPC (10.0.0.0/16) e na mesma sub-rede, com a mesma configuração. Uma acessa a internet e a outra não.

```mermaid
flowchart TD
    I["Internet"] --- G["Internet gateway"]
    G --- R["Tabela de rotas"]
    R --- S["Sub-rede pública"]
    S --- A["Instância A: só IP privado"]
    S --- B["Instância B: IP público + privado"]
```

## Método: de baixo para cima

Em vez de chutar, investiguei camada por camada, começando pelo recurso mais próximo do problema:

1. A instância: que endereços ela tem?
2. O grupo de segurança: o tráfego é permitido?
3. A tabela de rotas: existe rota para o internet gateway?
4. O internet gateway: está anexado à VPC?

Resultado esperado ao tentar conectar por SSH nas duas instâncias (IPs de exemplo):

![SSH na instância A e na instância B](../imagens/05-ssh-ip-publico-privado.png)

## Diagnóstico

A instância sem acesso tinha **apenas IP privado**. Esse endereço só vale dentro da VPC, então a instância não era alcançável de fora nem saía para a internet. A causa estava no primeiro nível da investigação.

## O que aprendi

- Estar em uma sub-rede pública não basta. A instância também precisa de IP público (ou Elastic IP) e de rota para o internet gateway.
- Uma VPC não deve usar um intervalo público como CIDR. Esses endereços pertencem a outras organizações, e o tráfego destinado a eles pode ficar preso na rede interna. Usam-se as faixas privadas da RFC 1918:

| Faixa | Tamanho |
| --- | --- |
| 10.0.0.0/8 | 16,7 milhões de endereços |
| 172.16.0.0/12 | 1 milhão de endereços |
| 192.168.0.0/16 | 65 mil endereços |

## Em produção eu faria diferente

Instâncias em sub-rede **privada** saem para a internet por um **NAT Gateway**, que fica em uma sub-rede pública. Ele cobra por hora e por GB processado, então o custo precisa entrar no desenho.

## Extensão

Montar essa arquitetura do zero com Terraform, com sub-rede pública (internet gateway) e privada (NAT Gateway). Item listado em [próximos passos](../proximos-passos/).
