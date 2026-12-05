# BaoziStore-Jonathan

Esta API REST foi desenvolvida para informatizar o controle básico de operações de uma loja, permitindo o gerenciamento simplificado de Clientes, Produtos e Pedidos.  
Observação: Este projeto foi desenvolvido como atividade acadêmica prática para a disciplina de Desenvolvimento Web Back-End

Baozi Store API 

Tecnologias

- Java 21
- Spring Boot 3
- Spring Data JPA
- H2 Database
- Maven
- Postman
 
Entidades

A aplicação possui três entidades principais:

Cliente
- Nome
- Data de cadastro (clienteDesde)
Produto
- Nome
- Preço
- Disponibilidade em estoque
Pedido
- Identificação do cliente (clienteId)
- Identificação do produto (produtoId)
- Quantidade

Relacionamentos
Um pedido está associado a um cliente e a um produto, utilizando relacionamentos @ManyToOne.

Endpoints
Todos os endpoints utilizam o prefixo /api.

Clientes

- POST /clientes - Cria um novo cliente
- GET /clientes - Lista todos os clientes
- GET /clientes/{id} - Busca um cliente específico por ID
- DELETE /clientes/{id} - Exclui um cliente por ID

Produtos
- POST /produtos - Cria um novo produto
- GET /produtos - Lista todos os produtos
- GET /produtos/{id} - Busca um produto específico por ID
- DELETE /produtos/{id} - Exclui um produto por ID

Pedidos
- POST /pedidos - Registra um novo pedido (recebe clienteId, produtoId e quantidade)
- GET /pedidos - Lista todos os pedidos
- GET /pedidos/{id} - Busca um pedido específico por ID
- DELETE /pedidos/{id} - Exclui um pedido por ID
 
Testes com Postman

A coleção Postman está disponível no diretório postman/.
Arquivo: Baozi-Store-API.postman_collection.json

A coleção contempla:
- Cadastro, consulta e atualização de clientes.
- Cadastro, consulta e atualização de produtos.
- Cadastro, consulta e atualização de pedidos.
- Exclusão das três entidades.
- Testes automatizados de respostas HTTP.
- Armazenamento automático dos IDs retornados pela API.


Execução dos testes
- Inicie a aplicação Spring Boot.
- Importe a coleção no Postman.
- Execute as requisições de cadastro de cliente e produto.
- Execute o cadastro do pedido.
- Utilize as requisições GET e PUT para consultar e atualizar os registros.
- Execute as exclusões ao finalizar os testes.
A coleção utiliza variáveis para armazenar os IDs gerados durante os cadastros, permitindo reutilizá-los nas demais requisições.

Banco de Dados

- A aplicação utiliza o H2 Database, um banco de dados relacional em memória dentro do proprio java, adequado para desenvolvimento e testes.
