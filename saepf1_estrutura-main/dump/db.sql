CREATE DATABASE empEstoque;

USE empEstoque;

create table produto (
id int not null auto_increment PRIMARY KEY,
produtoNome varchar(255),
 produtoCategoria varchar(255),
 quantidade int,
 valorUnitario decimal (8,2)
 );
 
 create table entrada (
 id int not null auto_increment PRIMARY KEY,
 dataEntrada datetime,
 produtoEntrada int,
 quantidadeEntrada int,
 foreign key (produtoEntrada)
 references produto (id)
 );
 
 create table saida (
 id int not null auto_increment PRIMARY KEY,
 dataSaida datetime,
 produtoSaida int,
 quantidadeSaida int,
 foreign key (produtoSaida)
 references produto (id)
 );
 
 select * from entrada;
 
 insert into produto (produtoNome,produtoCategoria,quantidade,valorUnitario)
 values
 ("esponja","limpar",30,5.00),
 ("vassoura","varrer",20, 20.00),
 ("esfregão", "limpar",15,25.00);
 
 insert into entrada (dataEntrada, produtoEntrada,quantidadeEntrada)
 values
 ('2026-05-20 09:05:00', 1 , 20),
 ('2026-05-20 09:15:00', 2 , 60),
 ('2026-05-20 09:25:00', 3 , 40)
 ;
 
insert into saida (dataSaida, produtoSaida,quantidadeSaida)
 values
 ('2026-05-21 10:33:00', 3 , 20),
 ('2026-05-21 10:43:00', 1 , 35),
 ('2026-05-21 10:56:00', 2 , 40)