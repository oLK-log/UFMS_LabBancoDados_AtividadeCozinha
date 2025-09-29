-- mostra entregadores e quantidade de entrega em ordem descendente(o que fez mais entregas primeiro)
SELECT f.`nome` AS nomeEntregador, COUNT(p.`pedido`) AS quantidadeDeEntregas
FROM `Cozinha`.`Funcionario`AS f 
JOIN `Cozinha`.`Entregador` AS e ON f.`idFuncionario`= e.`idFuncionario`
JOIN `Cozinha`.`Entregador_entrega_pedido` AS p ON e.`idFuncionario`= p.`entregador`
GROUP BY f.`idFuncionario`,f.`nome`
ORDER BY quantidadeDeEntregas DESC;
-- mostra o entregador que fez  omaior numero de entregas
SELECT f.`nome` AS nomeEntregador, COUNT(p.`pedido`) AS quantidadeDeEntregas
FROM `Cozinha`.`Funcionario`AS f 
JOIN `Cozinha`.`Entregador` AS e ON f.`idFuncionario`= e.`idFuncionario`
JOIN `Cozinha`.`Entregador_entrega_pedido` AS p ON e.`idFuncionario`= p.`entregador`
GROUP BY f.`idFuncionario`,f.`nome`
ORDER BY quantidadeDeEntregas DESC
LIMIT 1; -- usar limit eh ruim em caso de empate
-- listar as informacoes das cozinheiras por ordem de producao de pratos(maior para o menor)
SELECT f.`nome`, f.`telefone`,f.`dtAdmissao`, COUNT(pp.`idPrato`) AS numeroDePratosFeitos
FROM `Cozinha`.`Funcionario`AS f
JOIN `Cozinha`.`Cozinheira` AS c ON f.`idFuncionario`=c.`idFuncionario`
JOIN `Cozinha`.`Cozinheira_prepara_prato`AS pp ON pp.`cozinheira`=c.`idFuncionario`
GROUP BY f.`nome`, f.`idFuncionario`
ORDER BY numeroDePratosFeitos DESC;