# BaoziStore-Jonathan
Esta API REST foi desenvolvida para informatizar o controle básico de operações de uma loja, permitindo o gerenciamento simplificado de Clientes, Produtos e Pedidos.  
Observação: Este projeto foi desenvolvido como atividade acadêmica prática para a disciplina de Desenvolvimento Web Back-End

Baozi Store API

Tecnologias

Java 21

Spring Boot 3

Spring Data JPA

H2 Database

Maven

Postman

Entidades

A aplicação possui três entidades principais:

Cliente

Nome

Data de cadastro (clienteDesde)

Produto

Nome

Preço

Disponibilidade em estoque

Pedido

Identificação do cliente (clienteId)

Identificação do produto (produtoId)

Quantidade

Relacionamentos

Um pedido está associado a um cliente e a um produto, utilizando relacionamentos @ManyToOne.

Endpoints

Todos os endpoints utilizam o prefixo /api.

Clientes

Método

Endpoint

Descrição

POST

/api/clientes

Cadastrar cliente

GET

/api/clientes

Listar clientes

GET

/api/clientes/{id}

Buscar cliente por ID

PUT

/api/clientes/{id}

Atualizar cliente

DELETE

/api/clientes/{id}

Excluir cliente

Produtos

Método

Endpoint

Descrição

POST

/api/produtos

Cadastrar produto

GET

/api/produtos

Listar produtos

GET

/api/produtos/{id}

Buscar produto por ID

PUT

/api/produtos/{id}

Atualizar produto

DELETE

/api/produtos/{id}

Excluir produto

Pedidos

Método

Endpoint

Descrição

POST

/api/pedidos

Cadastrar pedido

GET

/api/pedidos

Listar pedidos

GET

/api/pedidos/{id}

Buscar pedido por ID

PUT

/api/pedidos/{id}

Atualizar pedido

DELETE

/api/pedidos/{id}

Excluir pedido

Executando a aplicação

Clone o repositório:

git clone https://github.com/SEU-USUARIO/baozi-store-api.git

Acesse o diretório:

cd baozi-store-api

Execute a aplicação com Maven:

./mvnw spring-boot:run

No Windows:

mvnw.cmd spring-boot:run

A API estará disponível em:

http://localhost:8080

Testes com Postman

A coleção Postman está disponível no diretório postman/.

Arquivo: Baozi-Store-API.postman_collection.json

A coleção contempla:

Cadastro, consulta e atualização de clientes.

Cadastro, consulta e atualização de produtos.

Cadastro, consulta e atualização de pedidos.

Exclusão das três entidades.

Testes automatizados de respostas HTTP.

Armazenamento automático dos IDs retornados pela API.

Execução dos testes

Inicie a aplicação Spring Boot.

Importe a coleção no Postman.

Execute as requisições de cadastro de cliente e produto.

Execute o cadastro do pedido.

Utilize as requisições GET e PUT para consultar e atualizar os registros.

Execute as exclusões ao finalizar os testes.

A coleção utiliza variáveis para armazenar os IDs gerados durante os cadastros, permitindo reutilizá-los nas demais requisições.

Banco de Dados

A aplicação utiliza o H2 Database, um banco de dados relacional em memória dentro do proprio java, adequado para desenvolvimento e testes.
