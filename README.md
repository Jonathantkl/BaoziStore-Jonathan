# Baozi Store API

API REST para gerenciamento de clientes, produtos e pedidos de uma loja de pão chinês.

Projeto acadêmico desenvolvido para a disciplina de Desenvolvimento Web Back-End do Centro Universitário Internacional UNINTER.

## Tecnologias

- Java 17
- Spring Boot 4.2.0
- Spring Web MVC
- Spring Data JPA
- H2 Database
- Maven
- Postman

## Estrutura

```text
baozi-store/
├── docs/
├── postman/
│   └── Baozi-Store.postman_collection.json
├── src/
│   └── main/
│       ├── java/br/com/baozistore/
│       │   ├── controller/
│       │   ├── dto/
│       │   ├── exception/
│       │   ├── model/
│       │   ├── repository/
│       │   └── service/
│       └── resources/
│           └── application.properties
├── .gitignore
├── executar-windows.bat
└── pom.xml
```

## Executar a aplicação

Requisitos: JDK 17 ou superior e Maven.

Na raiz do projeto, execute:

```bash
mvn spring-boot:run
```

No Windows, também é possível utilizar:

```bat
executar-windows.bat
```

A API ficará disponível em:

```text
http://localhost:8080
```

## Banco de dados

A aplicação utiliza H2 em modo arquivo. O banco é criado automaticamente em `./data/baozistore`, mantendo os dados entre reinicializações.

Console H2:

```text
http://localhost:8080/h2-console
```

Configuração de conexão:

| Campo | Valor |
|---|---|
| JDBC URL | `jdbc:h2:file:./data/baozistore` |
| User Name | `sa` |
| Password | vazio |

## Endpoints

Todas as rotas utilizam o prefixo `/api`.

### Clientes

| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/clientes` | Cadastrar cliente |
| GET | `/api/clientes` | Listar clientes |
| GET | `/api/clientes/{id}` | Buscar cliente por ID |
| PUT | `/api/clientes/{id}` | Atualizar cliente |
| DELETE | `/api/clientes/{id}` | Excluir cliente |

### Produtos

| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/produtos` | Cadastrar produto |
| GET | `/api/produtos` | Listar produtos |
| GET | `/api/produtos/{id}` | Buscar produto por ID |
| PUT | `/api/produtos/{id}` | Atualizar produto |
| DELETE | `/api/produtos/{id}` | Excluir produto |

### Pedidos

| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/pedidos` | Cadastrar pedido |
| GET | `/api/pedidos` | Listar pedidos |
| GET | `/api/pedidos/{id}` | Buscar pedido por ID |
| PUT | `/api/pedidos/{id}` | Atualizar pedido |
| DELETE | `/api/pedidos/{id}` | Excluir pedido |

## Exemplos de requisição

### Cliente

`POST /api/clientes`

```json
{
  "nome": "JONATHAN5186601",
  "clienteDesde": "2026-11-30"
}
```

### Produto

`POST /api/produtos`

```json
{
  "nome": "MEL",
  "preco": 8.5,
  "estoque": true
}
```

### Pedido

`POST /api/pedidos`

```json
{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 3
}
```

O pedido referencia um cliente e um produto cadastrados.

## Testes com Postman

Importe `postman/Baozi-Store.postman_collection.json` no Postman.

A coleção contém operações de cadastro, consulta, atualização e exclusão para as três entidades. Os IDs retornados pelos cadastros são armazenados nas variáveis da coleção e reutilizados nas demais requisições.

Execute os cadastros de cliente e produto antes de cadastrar um pedido. Para excluir os registros, utilize a seguinte ordem:

1. Pedido
2. Produto
3. Cliente

## Entidades e relacionamentos

- **Cliente:** nome e data de cadastro.
- **Produto:** nome, preço e disponibilidade em estoque.
- **Pedido:** quantidade e referências para Cliente e Produto.

Cada pedido está associado a um cliente e a um produto por meio de relacionamentos JPA `@ManyToOne`.

## Documentação

Os diagramas e o documento do projeto estão disponíveis no diretório `docs/`.
