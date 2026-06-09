-- 1. Insert, Update e Delete
-- Inserções para registrar a nova compra

insert into Fornecedor (cpf, nome_fornecedor, telefone)
values ('222333444', 'Maria Joaquina', '(15)321-456')
insert into Produto (nome_produto, marca_produto, preco)
values ('Lousa', 'Board Master', 15.70)

insert into Pedido (tipo_pagamento)
values ('Dinheiro')

insert into Item_Pedido (qtd_itens, preco_unitario)
values (50, 15.70)


-- 2. Excluir todos os pedidos da cliente Rafael Moreno
delete from Pedido
where id_cliente in
(
	select id_cliente
	from Cliente
	where nome_cliente = 'Rafael Moreno'
)

-- 3. Atualizar quantidade do pedido de código 4 para 20 cadernos
update Item_Pedido
set qtd_itens = 20
where id_pedido = 4
and id_produto in
(
	select id_produto
	from Produto
	where nome_produto = 'Caderno'
)
-- 4. Atualizar telefone do fornecedor Joaquim da Silva
update Fornecedor
set telefone = '2344-8527'
where nome_fornecedor = 'Joaquim da Silva'

-- 5. Criar coluna numero na tabela Cliente

alter table Cliente
add numero_casa varchar(10)

-- 6. Remover o número da casa do campo endereço
update Cliente
set endereco =
LEFT(endereco,
LEN(endereco) - CHARINDEX(' ', REVERSE(endereco)))
-- 7. Produtos fornecidos entre 5 e 10 unidades e produto caneta
select *
from Produto_Fornecedor
where qtd_fornecida between 5 and 10
and nome_produto = 'Caneta'

-- 8. Clientes que começam com R e segunda letra diferente de A

select *
from Cliente
where nome_cliente like 'R[^A]%'
-- 9. Itens de compra da empresa BlaBla Ltda
-- pagamento em cheque com desconto

select Item_Pedido.*,
(preco_unitario - 0.10) as desconto
from Empresa, Pedido, Item_Pedido
where Empresa.id_empresa = Pedido.id_empresa
and Pedido.id_pedido = Item_Pedido.id_pedido
and Empresa.razao_social = 'BlaBla Ltda'
and Pedido.tipo_pagamento = 'Cheque'

-- 10. Clientes cujo nome não começa entre A e R
select *
from Cliente
where nome_cliente not like '[A-R]%'