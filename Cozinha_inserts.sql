-- Inserindo valores
-- Inserindo Funcionarios
-- 10 entregadores, 3 Cozinheiras, 3 auxiliares
INSERT INTO `Cozinha`.`Funcionario`(`idFuncionario`,`nome`,`telefone`,`dtAdmissao`) VALUES
	(1, 'Jose','15984- 5464','2011-01-26'), 
    (2, 'Luana','15945- 7545','2012-01-26') ,
    (3, 'Rodrigo', '15945- 7512','2025-01-26'),
    (4, 'Felipe', '15945- 7513','2024-01-26'),
    (5, 'Alberto', '15945- 7514','2023-01-26'), 
    (6, 'Larissa','15945- 7515','2022-01-26'),
    (7, 'Roberto','15945- 7516','2021-01-26'),
    (8, 'Junior','15945- 7517','2020-01-26'), 
    (9, 'Lorenzo','15945- 7518','2019-01-26'), 
    (10, 'Kaique','15945- 7519','2018-01-26'), 
    (11, 'Ayuri','15945- 7521','2017-01-26'),
    (12, 'Sonia','15945- 7523','2016-01-26'), 
    (13, 'Severino', '15945- 7524','2015-01-26'), 
    (14, 'Akatiau', '15945- 7526','2014-01-26'),
    (15, 'Sensif','15945- 7554','2013-01-26'),
    (16, 'Lucas','15945- 7545','2012-01-26'); 

-- Inserindo entregadores
INSERT INTO `Cozinha`.`Entregador`(`idFuncionario`,`numeroCarteira`,`categoriaCarteira`,`validadeCarteira`) VALUES
	(1, 11968746, 'A', '2035-08-25'),
    (2, 12968746, 'B', '2034-08-26'),
    (3, 13648746, 'AB', '2025-08-27'),
    (4, 14687446, 'AB', '2026-08-28'),
    (5, 15968746, 'ABD', '2027-11-29'),
    (6, 16387446, 'AD', '2029-10-30'),
    (7, 17684746, 'A', '2028-10-26'),
    (8, 18421426, 'B', '2032-09-16'),
    (9, 19968746, 'ABD', '2031-04-28'),
    (10, 19968746, 'AB', '2030-06-30');

-- inserindo Cozinheira e Auxiliar
INSERT INTO `Cozinheira`(`idFuncionario`) VALUES 
	('11'),
    ('12'),
    ('13');
INSERT INTO `Auxiliar`(`idFuncionario`) VALUES 
	('14'),
    ('15'),
    ('16');
-- inserindo dados na tabela Auxiliar_ajuda_cozinheira
INSERT INTO `Auxiliar_ajuda_cozinheira` (`idAuxiliar`,`idCozinheira`,`dataAjuda`) VALUES
	(14,13,'2025-09-28'),
    (15,12,'2025-08-27'),
    (16,11,'2025-08-26');
-- inserindo dados na tabela Cliente
INSERT INTO `Cliente` (`idCliente`,`nomeCliente`,`telefone`) VALUES
	(1,'Estefania','198-4961'),
    (2,'Leopoldo','1894-4961'),
    (3,'Variad','445198-4961'),
    (4,'Kamile','1984-8894');
-- inserindo dados na tabela Pedido
INSERT INTO `Pedido` (`idPedido`,`idCliente`) VALUES
	(1,1),
    (2,1),
    (3,2),
    (4,3),
    (5,4),
    (6,3),
    (7,4);
-- inserindo dados na tabela Prato
INSERT INTO `Prato` (`idPrato`,`nome`,`preco`) VALUES
	(1, 'Bife Acebolado', 56.10),
    (2, 'Frango empanado', 25.15),
    (3, 'Bife Caramelizado', 156.10),
    (4, 'Filé de sardinha', 79.10),
    (5, 'Peixonauta', 35.80);
-- inserindo na tabel Prato_pertence_pedido
INSERT INTO `Prato_pertence_pedido`(`idPrato`,`idPedido`,`quantidade`) VALUES
	(1, 1, 1),
    (1, 2, 2),
    (1, 3, 1),
    (1, 5, 2),
    (2, 1, 1),
    (2, 3, 2),
    (2, 5, 1),
    (3, 2, 2),
    (3, 1, 1),
    (3, 5, 2),
    (4, 2, 1),
    (4, 3, 2),
    (4, 5, 1),
    (5, 1, 1),
    (5, 2, 2),
    (5, 3, 3),
    (5, 4, 4),
    (5, 5, 5),
    (3, 6, 2),
    (5, 7, 3);
-- inserindo na tabela Guarnicao
INSERT INTO `Guarnicao`(`idGuarnicao`,`nomeGuarnicao`,`descricaoGuarnicao`) VALUES
	(1, 'arroz', 'Arroz de pomodolro fresco 300g'),
    (2, 'bife', 'Bife filé mignon 250g'),
    (3, 'file frango', 'filé frango pronto fritar 300g'),
    (4, 'file sardinha', 'file sardinha Andes 150g'),
    (5, 'nugts peiconauta', 'nugts peixonauta 70g'),
    (6, 'feijao', 'feijao carioca 200g'),
    (7, 'tomate rodela', 'tomate em rodela 100g'),
    (8, 'alface crespo', 'alface crespo 30g'),
    (9, 'alface americano', 'alface americano 30g'),
    (10, 'cebola rodela', 'cebola cortada em rodela 100g');

-- inserindo em Prato_guarnicao
INSERT INTO `Prato_guarnicao`(`prato`,`guarnicao`) VALUES
	(1, 2),
    (1, 1),
    (1, 6),
    (1, 9),
    (1, 10),
    (2, 3),
    (2, 6),
    (2, 1),
    (3, 2),
    (3, 1),
    (3, 6),
    (3, 9),
    (4, 4),
    (4, 1),
    (4, 7),
    (4, 8),
    (5, 1),
    (5, 6),
    (5, 7),
    (5, 5);

-- inserindo dados em cozinheira_prepara_prato
INSERT INTO `Cozinheira_prepara_prato`(`cozinheira`,`idPrato`,`dataPreparacao`) VALUES
	(11, 1, '2025-09-28'),
    (11, 2, '2025-09-28'),
    (12, 1, '2025-08-27'),
    (12, 2, '2025-08-27'),
    (13, 3, '2025-08-26'),
    (13, 4, '2025-08-26'),
    (13, 5, '2025-08-25'),
    (13, 5, '2025-08-26');

-- inserindo em endereco_cliente
INSERT INTO `Endereco_cliente`(`idEndereco`,`rua`,`numero`,`cidade`,`estado`,`descricao`, `idCliente`) VALUES
	(1, 'socorro', '15d', 'Campo Grande', 'MS', 'trabalho', 1),
    (2, 'impossivel', '4582','Campo Grande', 'MS', 'casa 2', 2),
    (3, 'fazer', '1000','Campo Grande', 'MS', 'casa principal', 3),
    (4, 'isso tudo', '456','Campo Grande', 'MS', 'avó', 4),
    (5, 'em apenas 3 h', '45d5','Campo Grande', 'MS', 'hospício', 4);

-- inserts pedido_despachando_entregador
INSERT INTO `Pedido_despachado_entregador`(`pedido`, `entregador`,`hora`) VALUES
	(1,1,'10:20'),
    (2,4,'12:20'),
    (3,5,'23:20'),
    (4,8,'14:20'),
    (5,10,'16:20'),
    (6,2, '15:10'),
    (7,1, '15:10');

-- inserts entrgador_entrega-pedido
INSERT INTO `Entregador_entrega_pedido`(`entregador`,`pedido`,`data`,`hora`) VALUES
	(1,1,'2025-09-28','10:30'),
    (4,2,'2025-08-27','12:50'),
    (5,3,'2025-08-27','23:30'),
    (8,4,'2025-08-26','14:50'),
    (10,5,'2025-08-26','16:40'),
    (2,6,'2025-09-28','15:30'),
    (1,7,'2025-09-28','15:30');

/*
-- inserindo mais um pedido
INSERT INTO `Pedido`(`idPedido`,`idCliente`) VALUES
	(7,4);
INSERT INTO `Prato_pertence_pedido`(`idPrato`,`idPedido`,`quantidade`) VALUES
	(5, 7, 3);
INSERT INTO `Pedido_despachado_entregador`(`pedido`, `entregador`,`hora`) VALUES
	(7,1, '15:10');
INSERT INTO `Entregador_entrega_pedido`(`entregador`,`pedido`,`data`,`hora`) VALUES
	(1,6,'2025-09-28','15:30');
*/