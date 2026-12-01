# Atividade 01 — Pensando as Entidades (ReUse!)

## Tarefa 1 — Entidades identificadas

1. Usuário
2. Item (anúncio de venda, troca ou doação)
3. Foto do Item
4. Avaliação

## Tarefas 2 e 3 — Atributos, tipos de dados e chave primária

| Entidade | Atributo | Tipo de dado | Chave |
|---|---|---|---|
| **Usuário** | id | Texto (VARCHAR) | **PK** |
| | nome_completo | Texto (VARCHAR) | |
| | email | Texto (VARCHAR) | |
| | data_nascimento | Data (DATE) | |
| | email_confirmado | Booleano (BOOLEAN) | |
| **Item** | id | Texto (VARCHAR) | **PK** |
| | usuario_id | Texto (VARCHAR) | FK → Usuário |
| | titulo | Texto (VARCHAR) | |
| | modalidade (venda, troca ou doação) | Texto (VARCHAR) | |
| | preco | Número decimal (DECIMAL) | |
| **Foto do Item** | id | Texto (VARCHAR) | **PK** |
| | item_id | Texto (VARCHAR) | FK → Item |
| | arquivo | Texto (VARCHAR) | |
| | ordem | Número inteiro (INT) | |
| **Avaliação** | id | Texto (VARCHAR) | **PK** |
| | autor_id | Texto (VARCHAR) | FK → Usuário |
| | avaliado_id | Texto (VARCHAR) | FK → Usuário |
| | nota (1 a 5) | Número inteiro (INT) | |
| | criado_em | Data e hora (DATETIME) | |

Relacionamentos: um Usuário cadastra vários Itens; um Item tem várias Fotos; um Usuário avalia outro Usuário.

## Tarefa 4 — Justificativa

Escolhi o **Usuário** porque sem ele ninguém vende, troca, doa ou recebe, e é nele que ficam a identificação e a idade mínima de 18 anos. O **Item** é o que circula no ReUse!: sem ele não existe vitrine, e a modalidade define as regras de negócio. A **Foto do Item** é separada porque um item tem várias imagens em ordem, e numa única coluna não seria possível trocar ou remover uma sem mexer no item. A **Avaliação** cria confiança entre desconhecidos: sem ela ninguém saberia se o outro lado cumpre o combinado.

## Observação sobre o banco real do projeto

O banco é o Cloudflare D1 (SQLite), com as migrações em `api/migrations/`. Lá as colunas usam `TEXT` para texto e datas, `INTEGER` para números e booleanos (0 ou 1), e o preço fica em centavos (`preco_centavos`) para evitar erro de arredondamento. A tabela acima mostra os tipos lógicos pedidos na atividade.
