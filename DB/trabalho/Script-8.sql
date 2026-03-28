create table categoria(
id_categoria serial primary key,
nome varchar(100) not null,
descricao text
);

create table produto(
id_produto serial primary key,
nome varchar(100) unique not null,
descricao text,
unidade char(2) not null,
id_categoria int,
constraint fk_categoria_id foreign key (id_categoria) references categoria(id_categoria)
on delete restrict
);

create table estoque(
id_estoque serial primary key,
quantidade int not null,
estoque_minimo int not null,
ultima_atualizacao timestamp not null default current_timestamp,
id_produto int,
constraint fk_produto_id foreign key(id_produto) references produto(id_produto)
on delete restrict
);

create table historico_preco(
id_historico_preco serial primary key,
preco decimal(10,2),
data_inicio timestamp not null default current_timestamp,
motivo varchar(50),
id_produto int,
constraint fk_produto_id foreign key (id_produto) references produto(id_produto)
on delete restrict
);

create table venda(
id_venda serial primary key,
data_venda timestamp not null default current_timestamp, 
cliente varchar(100),
total decimal(10,2) not null
);

create table item_venda(
id_item_venda serial primary key,
quantidade int not null,
preco_unitario decimal(8,2) not null,
subtotal decimal(10,2), 
id_venda int,
id_produto int,
constraint fk_venda_id foreign key(id_venda) references venda(id_venda)
on delete restrict,
constraint fk_produto_id foreign key(id_produto) references produto(id_produto)
on delete restrict
); 


INSERT INTO Produto (nome, descricao, unidade, id_categoria) VALUES
('Leite Integral 1L', 'Leite de vaca integral, caixa 1 litro', 'UN', 2), -- Laticínios
('Queijo Minas Frescal 500g', 'Queijo fresco tipo Minas', 'UN', 2), -- Laticínios
('Iogurte Natural 170g', 'Iogurte natural integral', 'UN', 2), -- Laticínios
('Presunto Cozido 100g', 'Presunto cozido de pernil suíno fatiado', 'KG', 2),
('Apresuntado 100g', 'Apresuntado suíno fatiado', 'KG', 2),
('Salame Italiano 100g', 'Salame tipo italiano fatiado', 'KG', 2),
('Mortadela Defumada 100g', 'Mortadela defumada fatiada', 'KG', 2),
('Peito de Peru Defumado 100g', 'Peito de peru defumado fatiado', 'KG', 2),
('Blanquet de Peru 100g', 'Blanquet de peru light fatiado', 'KG', 2),
('Copa Fatiada 100g', 'Copa suína curada e fatiada', 'KG', 2),
('Lombo Defumado 100g', 'Lombo suíno defumado fatiado', 'KG', 2),
('Manteiga com Sal 200g', 'Manteiga com sal', 'UN', 2),
('Queijo Mussarela Fatiado 100g', 'Queijo mussarela fatiado', 'KG', 2),
('Requeijão Cremoso 200g', 'Requeijão cremoso tradicional', 'UN', 2),
('Toddynho 200ml', 'Bebida de chocolate deliciosamente tradicional', 'UN', 2),

