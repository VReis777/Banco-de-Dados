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
quantidade int check (quantidade >=0),
estoque_minimo int not null,
ultima_atualizacao timestamp default current_timestamp,
id_produto int,
constraint fk_produto_id foreign key(id_produto) references produto(id_produto)
on delete restrict
);

create table historico_preco(
id_historico_preco serial primary key,
preco decimal(10,2),
data_inicio timestamp default current_timestamp,
motivo varchar(50),
id_produto int,
constraint fk_produto_id foreign key (id_produto) references produto(id_produto)
on delete restrict
);

create table venda(
id_venda serial primary key,
data_venda timestamp default current_timestamp, 
cliente varchar(100),
total decimal(10,2)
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
	--VALUES NOME
insert into categoria(nome) values('Padaria'),('Laticínios'),('Carnes'),('Bebidas'),('Limpeza');

	-- VLUES PRODUTOS

insert into produto (nome, descricao, unidade, id_categoria) values --padaria
('Pão Francês', 'Pão tradicional crocante', 'KG', 1),
('Pão de Forma', 'Pão macio para sanduíches', 'UN', 1),
('Pão de Queijo', 'Pão assado com queijo', 'KG', 1),
('Baguete', 'Pão alongado de casca crocante', 'UN', 1),
('Croissant', 'Pão folhado amanteigado', 'UN', 1),
('Sonho', 'Doce recheado com creme', 'UN', 1),
('Rosquinha', 'Biscoito doce em formato de anel', 'KG', 1),
('Pão Integral', 'Pão feito com farinha integral', 'UN', 1),
('Pão de Leite', 'Pão macio levemente adocicado', 'UN', 1),
('Cuca', 'Bolo com farofa doce por cima', 'UN', 1),
('Pão de Milho', 'Pão feito com farinha de milho', 'UN', 1),
('Broa de Fubá', 'Pão típico de milho', 'KG', 1),
('Pão de Batata', 'Pão macio feito com batata', 'UN', 1),
('Torrada', 'Pão assado e crocante', 'UN', 1),
('Pão Australiano', 'Pão escuro levemente doce', 'UN', 1);


insert into produto (nome, descricao, unidade, id_categoria) values --LATICINIOS
('Leite Integral', 'Leite de vaca integral', 'L', 2),
('Leite Desnatado', 'Leite com baixo teor de gordura', 'L', 2),
('Leite Semidesnatado', 'Leite com teor reduzido de gordura', 'L', 2),
('Queijo Mussarela', 'Queijo fatiado para lanches', 'KG', 2),
('Queijo Prato', 'Queijo macio e sabor suave', 'KG', 2),
('Queijo Minas', 'Queijo fresco tradicional', 'KG', 2),
('Requeijão', 'Creme de queijo para passar no pão', 'UN', 2),
('Iogurte Natural', 'Iogurte sem sabor', 'UN', 2),
('Iogurte de Morango', 'Iogurte sabor morango', 'UN', 2),
('Manteiga', 'Derivado do leite para uso culinário', 'UN', 2),
('Margarina', 'Substituto da manteiga', 'UN', 2),
('Creme de Leite', 'Utilizado em receitas doces e salgadas', 'UN', 2),
('Leite Condensado', 'Leite adoçado e concentrado', 'UN', 2),
('Doce de Leite', 'Doce cremoso derivado do leite', 'UN', 2),
('Ricota', 'Queijo leve e saudável', 'KG', 2),
('Toddynho 200ml', 'Bebida de chocolate deliciosamente tradicional', 'UN', 2);

INSERT INTO produto (nome, descricao, unidade, id_categoria) values -- carnes
('Picanha - 1KG', 'Carne bovina do tipo picanha', 'KG', 3),
('Alcatra - 1KG', 'Carne bovina do tipo alcatra', 'KG', 3),
('Filé Mignon - 1KG ', 'Carne bovina do tipo filé mignon', 'KG', 3),
('Filé de Frango - 1KG ', 'Carne de frango do tipo filé temperado', 'KG', 3),
('Bacalhau - 1KG ', 'Carne do peixe bacalhau', 'KG', 3),
('Peru - 1KG ', 'Carne de peru', 'KG', 3),
('Chester - 1KG ', 'Carne de chester', 'KG', 3),
('Peito de Frango - 1KG ', 'Carne de frango corte do peito ', 'KG', 3),
('Carne Moída - 1KG ', 'Carne bovina moída', 'KG', 3),
('Salame de Cavalo - 1KG ', 'Carne equina do tipo salame', 'KG', 3),
('Bacon - 1KG ', 'Carne suína do tipo bacon', 'KG', 3),
('Costeleta de Porco - 1KG ', 'Carne suína corte da costeleta', 'KG', 3),
('Salame de Porco - 1KG ', 'Carne suína do tipo salame', 'KG', 3),
('Filé de Tilápia - 1KG ', 'Carne de tilápia do tipo filé', 'KG', 3),
('Coxa de Frango - 1KG ', 'Carne de frango corte da coxa', 'KG', 3);

insert into produto (nome, descricao, unidade, id_categoria) values --BEBIDAS
('Monster Energy - Tradicional 473ML', 'Energético Monster Energy sabor tradicional', 'ML', 4),
('Monster Energy Mango Loco 473ML', 'Energético Monster Energy sabor Mango Loco', 'ML', 4),
('Monster Energy Pipeline Punch 473ML', 'Energético Monster Energy sabor Pipeline Punch', 'ML', 4),
('Monster Energy Pacific Punch 473ML', 'Energético Monster Energy sabor Pacific Punch', 'ML', 4),
('Monster Energy Khaotic 473ML', 'Energético Monster Energy sabor Khaotic', 'ML', 4),
('Monster Energy Valentino Rossi 473ML', 'Energético Monster Energy sabor Valentino Rossi', 'ML', 4),
('Monster Energy Ultra White 473ML', 'Energético Monster Energy sabor cítrico leve', 'ML', 4),
('Monster Energy Ultra Violet 473ML', 'Energético Monster Energy sabor uva', 'ML', 4),
('Monster Energy Ultra Paradise 473ML', 'Energético Monster Energy sabor maçã com kiwi', 'ML', 4),
('Monster Energy Ultra Watermelon 473ML', 'Energético Monster Energy sabor melancia', 'ML', 4),
('Monster Energy Ultra Peachy Keen 473ML', 'Energético Monster Energy sabor pêssego', 'ML', 4),
('Monster Energy Ultra Strawberry Dreams 473ML', 'Energético Monster Energy sabor morango', 'ML', 4),
('Monster Energy Ultra Fiesta Mango 473ML', 'Energético Monster Energy sabor manga', 'ML', 4),
('Monster Energy Zero Sugar 473ML', 'Energético Monster Energy sabor tradicional sem açúcares', 'ML', 4),
('Monster Energy Dragon Ice Tea 473ML', 'Energético Monster Energy sabor limão e pêssego', 'ML', 4),
('Monster Energy Coffe 473ML', 'Energético Monster Energy sabor café recomendado pelo Mago Davy Jones', 'ML', 4);

insert into produto (nome, descricao, unidade, id_categoria) values --limpeza
('Detergente Líquido', 'Remove gordura de louças', 'UN', 5),
('Sabão em Pó', 'Limpeza profunda de roupas', 'KG', 5),
('Amaciante', 'Deixa as roupas macias e perfumadas', 'L', 5),
('Água Sanitária', 'Alveja e desinfeta superfícies', 'L', 5),
('Desinfetante', 'Elimina germes e bactérias', 'L', 5),
('Bombril', 'Esponja de aço para limpeza pesada', 'UN', 5),
('Esponja de Limpeza', 'Ideal para lavar louças', 'UN', 5),
('Sabão de Coco', 'Indicado para roupas delicadas', 'UN', 5),
('Lustra Móveis', 'Dá brilho em móveis de madeira', 'UN', 5),
('Limpa Vidros', 'Deixa vidros sem manchas', 'UN', 5),
('Removedor de Gordura', 'Elimina gordura pesada', 'UN', 5),
('Álcool em Gel', 'Higienização prática das mãos', 'UN', 5),
('Desengordurante', 'Limpeza pesada de cozinha', 'UN', 5),
('Álcool 70%', 'Desinfecção de superfícies', 'L', 5),
('Limpa Piso', 'Limpeza e perfume para pisos', 'L', 5); 



-- VENDAS

insert into venda (data_venda, cliente) values 
('2024-10-28 04:15:56',null),
('2024-03-26 14:30:40','Cleide Silva'),
('2024-12-26 08:30:06','Joao Ferreira'),
('2024-06-26 12:00:34','Pedro Nascimento'),
('2024-11-26 23:30:42','Kaique Nascimento'),
('2024-05-26 19:30:48','Carlos Costa'),
('2024-02-26 23:30:29',null),
('2024-06-26 14:30:44','Marcos Silva'),
('2024-12-26 22:30:45','Manuel Gomeso'),
('2024-09-26 14:30:56','Joao Rodrigues'),
('2024-11-26 16:30:12','Antonio Pereira'),
('2024-09-26 15:30:01','Jose Santos');








select * from produto;

select id_produto, nome from produto order by id_produto;

insert into historico_preco (id_produto, preco, data_inicio, motivo) values 
(1, 18.90, current_timestamp, 'Preço Inicial'),
(2, 8.90, current_timestamp, 'Preço Inicial'),
(3, 14.90, current_timestamp, 'Preço Inicial'),
(4, 3.29, current_timestamp, 'Preço Inicial'),
(5, 5.69, current_timestamp, 'Preço Inicial'),
(6, 5.50, current_timestamp, 'Preço Inicial'),
(7, 13.49, current_timestamp, 'Preço Inicial'),
(8, 2.65, current_timestamp, 'Preço Inicial'),
(9, 2.65, current_timestamp, 'Preço Inicial'),
(10, 13.00, current_timestamp, 'Preço Inicial'),
(11, 2.50, current_timestamp, 'Preço Inicial'),
(12, 16.50, current_timestamp, 'Preço Inicial'),
(13, 2.29, current_timestamp, 'Preço Inicial'),
(14, 2.20, current_timestamp, 'Preço Inicial'),
(15, 3.70, current_timestamp, 'Preço Inicial'),
(16, 5.69, current_timestamp, 'Preço Inicial'),
(17, 5.69, current_timestamp, 'Preço Inicial'),
(18, 5.62, current_timestamp, 'Preço Inicial'),
(19, 65.00, current_timestamp, 'Preço Inicial'),
(20, 66.00, current_timestamp, 'Preço Inicial'),
(21, 70.00, current_timestamp, 'Preço Inicial'),
(22, 8.99, current_timestamp, 'Preço Inicial'),
(23, 13.99, current_timestamp, 'Preço Inicial'),
(24, 13.99, current_timestamp, 'Preço Inicial'),
(25, 10.99, current_timestamp, 'Preço Inicial'),
(26, 9.99, current_timestamp, 'Preço Inicial'),
(27, 4.69, current_timestamp, 'Preço Inicial'),
(28, 6.79, current_timestamp, 'Preço Inicial'),
(29, 10.99, current_timestamp, 'Preço Inicial'),
(30, 10.99, current_timestamp, 'Preço Inicial'),
(31, 2.99, current_timestamp, 'Preço Inicial'),
(32, 90.99, current_timestamp, 'Preço Inicial'),
(33, 65.99, current_timestamp, 'Preço Inicial'),
(34, 110.99, current_timestamp, 'Preço Inicial'),
(35, 13.99, current_timestamp, 'Preço Inicial'),
(36, 62.99, current_timestamp, 'Preço Inicial'),
(37, 65.99, current_timestamp, 'Preço Inicial'),
(38, 50.89, current_timestamp, 'Preço Inicial'),
(39, 12.99, current_timestamp, 'Preço Inicial'),
(40, 35.29, current_timestamp, 'Preço Inicial'),
(41, 23.99, current_timestamp, 'Preço Inicial'),
(42, 23.99, current_timestamp, 'Preço Inicial'),
(43, 29.99, current_timestamp, 'Preço Inicial'),
(44, 112.99, current_timestamp, 'Preço Inicial'),
(45, 25.99, current_timestamp, 'Preço Inicial'),
(46, 12.99, current_timestamp, 'Preço Inicial'),
(47, 12.90, current_timestamp, 'Preço Inicial'),
(48, 12.90, current_timestamp, 'Preço Inicial'),
(49, 12.90, current_timestamp, 'Preço Inicial'),
(50, 12.90, current_timestamp, 'Preço Inicial'),
(51, 12.90, current_timestamp, 'Preço Inicial'),
(52, 12.90, current_timestamp, 'Preço Inicial'),
(53, 12.90, current_timestamp, 'Preço Inicial'),
(54, 12.90, current_timestamp, 'Preço Inicial'),
(55, 12.90, current_timestamp, 'Preço Inicial'),
(56, 12.90, current_timestamp, 'Preço Inicial'),
(57, 12.90, current_timestamp, 'Preço Inicial'),
(58, 13.90, current_timestamp, 'Preço Inicial'),
(59, 13.90, current_timestamp, 'Preço Inicial'),
(60, 13.90, current_timestamp, 'Preço Inicial'),
(61, 14.90, current_timestamp, 'Preço Inicial'),
(62, 15.90, current_timestamp, 'Preço Inicial'),
(63, 2.99, current_timestamp, 'Preço Inicial'),
(64, 22.99, current_timestamp, 'Preço Inicial'),
(65, 13.99, current_timestamp, 'Preço Inicial'),
(66, 5.99, current_timestamp, 'Preço Inicial'),
(67, 12.00, current_timestamp, 'Preço Inicial'),
(68, 6.99, current_timestamp, 'Preço Inicial'),
(69, 1.35, current_timestamp, 'Preço Inicial'),
(70, 2.25, current_timestamp, 'Preço Inicial'),
(71, 10.65, current_timestamp, 'Preço Inicial'),
(72, 7.60, current_timestamp, 'Preço Inicial'),
(73, 23.00, current_timestamp, 'Preço Inicial'),
(74, 13.99, current_timestamp, 'Preço Inicial'),
(75, 11.99, current_timestamp, 'Preço Inicial'),
(76, 12.99, current_timestamp, 'Preço Inicial'),
(77, 11.99, current_timestamp, 'Preço Inicial');


-- O SISTEMA CALCULA 15% PARA TODOS OS PRODUTOS COM ESTOQUE BAIXO (< 10)
insert into historico_preco (id_produto, preco, motivo)
select p.id_produto, (h.preco * 1.15), -- Calcula o novo preço (Preço Atual + 15%)
    'Aumento Automático: Estoque Baixo (< 10)'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto
where e.quantidade < 10 -- A CONDIÇÃO: Estoque menor que 10
-- Garante que o SQL pegue o preço mais atual de cada produto para aplicar o aumento
and h.id_historico_preco = (
    select max(id_historico_preco) 
    from historico_preco h2 
    where h2.id_produto = p.id_produto
);




insert into estoque (quantidade, estoque_minimo, ultima_atualizacao, id_produto) values 
(50, 5, current_timestamp, 1),
(60, 5, current_timestamp, 2),
(40, 5, current_timestamp, 3),
(100, 5, current_timestamp, 4),
(70, 5, current_timestamp, 5),
(60, 5, current_timestamp, 6),
(20, 5, current_timestamp, 7),
(30, 5, current_timestamp, 8),
(60, 5, current_timestamp, 9),
(50, 5, current_timestamp, 10),
(50, 5, current_timestamp, 11),
(60, 5, current_timestamp, 12),
(40, 5, current_timestamp, 13),
(70, 5, current_timestamp, 14),
(80, 5, current_timestamp, 15),
(90, 5, current_timestamp,16),
(30, 5, current_timestamp,17),
(60, 5, current_timestamp,18),
(10, 5, current_timestamp,19),
(60, 5, current_timestamp,20),
(20, 5, current_timestamp,21),
(70, 5, current_timestamp,22),
(80, 5, current_timestamp,23),
(90, 5, current_timestamp,24),
(100, 5, current_timestamp,25),
(60, 5, current_timestamp,26),
(50, 5, current_timestamp,27),
(40, 5, current_timestamp,28),
(30, 5, current_timestamp,29),
(60, 5, current_timestamp,30),
(60, 5, current_timestamp,31),
(110, 5, current_timestamp,32),
(20, 5, current_timestamp,33),
(30, 5, current_timestamp,34),
(60, 5, current_timestamp,35),
(60, 5, current_timestamp,36),
(60, 5, current_timestamp,37),
(90, 5, current_timestamp,38),
(90, 5, current_timestamp,39),
(50, 5, current_timestamp,40),
(50, 5, current_timestamp,41),
(70, 5, current_timestamp,42),
(60, 5, current_timestamp,43),
(60, 5, current_timestamp,44),
(100, 5, current_timestamp,45),
(60, 5, current_timestamp,46),
(90, 5, current_timestamp,47),
(60, 5, current_timestamp,48),
(70, 5, current_timestamp,49),
(80, 5, current_timestamp,50),
(80, 5, current_timestamp,51),
(60, 5, current_timestamp,52),
(60, 5, current_timestamp,53),
(80, 5, current_timestamp,54),
(70, 5, current_timestamp,55),
(20, 5, current_timestamp,56),
(20, 5, current_timestamp,57),
(30, 5, current_timestamp,58),
(20, 5, current_timestamp,59),
(20, 5, current_timestamp,60),
(30, 5, current_timestamp,61),
(10, 5, current_timestamp,62),
(20, 5, current_timestamp,63),
(30, 5, current_timestamp,64),
(10, 5, current_timestamp,65),
(20, 5, current_timestamp,66),
(30, 5, current_timestamp,67),
(40, 5, current_timestamp,68),
(50, 5, current_timestamp,69),
(30, 5, current_timestamp,70),
(30, 5, current_timestamp,71),
(10, 5, current_timestamp,72),
(30, 5, current_timestamp,73),
(20, 5, current_timestamp,74),
(30, 5, current_timestamp,75),
(20, 5, current_timestamp,76),
(30, 5, current_timestamp,77);

alter table item_venda
add column data_item timestamp default current_timestamp;

select 
    p.id_produto,
    h.preco as preco_atual,
    (h.preco * 0.90) as preco_com_desconto
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 1

and h.id_historico_preco = (
    select max(id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
);

select 
    p.id_produto,
    h.preco as preco_atual,
    (h.preco * 0.92) as preco_com_desconto
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 2

and h.id_historico_preco = (
    select max(id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
);

select 
    p.id_produto,
    h.preco as preco_atual,
    (h.preco * 0.95) as preco_com_desconto
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 3

and h.id_historico_preco = (
    select max(id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
);


select 
    p.id_produto,
    h.preco as preco_atual,
    (h.preco * 0.90) as preco_com_desconto
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 4

and h.id_historico_preco = (
    select max(id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
);


select 
    p.id_produto,
    h.preco as preco_atual,
    (h.preco * 0.93) as preco_com_desconto
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 5

and h.id_historico_preco = (
    select max(id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
);


insert into historico_preco (id_produto, preco, motivo)
select 
    p.id_produto,
    (h.preco * 0.90),
    'Promoção de Segunda - Padaria'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 1

and extract(dow from current_date) = 1

and h.id_historico_preco = (
    select max(h2.id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
)

-- EVITA DUPLICAR PROMOÇÃO NO MESMO DIA
and not exists (
    select 1
    from historico_preco hp
    where hp.id_produto = p.id_produto
    and hp.motivo = 'Promoção de Segunda - Padaria'
    and hp.data_item::date = current_date
);

alter table historico_preco
add column data_item timestamp default current_timestamp;


insert into historico_preco (id_produto, preco, motivo)
select 
    p.id_produto,
    (h.preco * 0.92),
    'Promoção de Terça - Laticíneos'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 2

and extract(dow from current_date) = 2

and h.id_historico_preco = (
    select max(h2.id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
)

-- EVITA DUPLICAR PROMOÇÃO NO MESMO DIA
and not exists (
    select 1
    from historico_preco hp
    where hp.id_produto = p.id_produto
    and hp.motivo = 'Promoção de Terça - Laticíneos'
    and hp.data_item::date = current_date
);


insert into historico_preco (id_produto, preco, motivo)
select 
    p.id_produto,
    (h.preco * 0.95),
    'Promoção de Quarta - Carnes'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 3

and extract(dow from current_date) = 3

and h.id_historico_preco = (
    select max(h2.id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
)

-- EVITA DUPLICAR PROMOÇÃO NO MESMO DIA
and not exists (
    select 1
    from historico_preco hp
    where hp.id_produto = p.id_produto
    and hp.motivo = 'Promoção de Quarta - Carnes'
    and hp.data_item::date = current_date
);


insert into historico_preco (id_produto, preco, motivo)
select 
    p.id_produto,
    (h.preco * 0.93),
    'Promoção de Quinta - Limpeza'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 5

and extract(dow from current_date) = 4

and h.id_historico_preco = (
    select max(h2.id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
)

-- EVITA DUPLICAR PROMOÇÃO NO MESMO DIA
and not exists (
    select 1
    from historico_preco hp
    where hp.id_produto = p.id_produto
    and hp.motivo = 'Promoção de Quinta - Limpeza'
    and hp.data_item::date = current_date
);


insert into historico_preco (id_produto, preco, motivo)
select 
    p.id_produto,
    (h.preco * 0.90),
    'Promoção de Sexta - Bebidas'
from produto p
join estoque e on p.id_produto = e.id_produto
join historico_preco h on p.id_produto = h.id_produto

where p.id_categoria = 4

and extract(dow from current_date) = 5

and h.id_historico_preco = (
    select max(h2.id_historico_preco)
    from historico_preco h2
    where h2.id_produto = p.id_produto
)

-- EVITA DUPLICAR PROMOÇÃO NO MESMO DIA
and not exists (
    select 1
    from historico_preco hp
    where hp.id_produto = p.id_produto
    and hp.motivo = 'Promoção de Sexta - Bebidas'
    and hp.data_item::date = current_date
);