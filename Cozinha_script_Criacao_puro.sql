DROP SCHEMA `Cozinha`;
CREATE SCHEMA IF NOT EXISTS `Cozinha`;
-- Criando tabela Funcionario
CREATE TABLE IF NOT EXISTS `Funcionario`(
    `idFuncionario` int NOT NULL AUTO_INCREMENT,
    `nome` varchar(144) NOT NULL,
    `telefone` varchar(15) NOT NULL,
    `dtAdmissao` DATE,
    PRIMARY KEY(`idFuncionario`)
)ENGINE = INNODB;
-- Criando tabelas heranca de Funcionario
CREATE TABLE IF NOT EXISTS `Auxiliar`(
    `idFuncionario` int NOT NULL,
    PRIMARY KEY(`idFuncionario`),
    CONSTRAINT `fk_funcionario_auxiliar`
    FOREIGN KEY(`idFuncionario`)
    REFERENCES `Cozinha`.`Funcionario`(`idFuncionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
    ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `Cozinheira` (
    `idFuncionario` int NOT NULL,
    PRIMARY KEY(`idFuncionario`),
    CONSTRAINT `fk_funcionario_Cozinheira`
    FOREIGN KEY(`idFuncionario`)
    REFERENCES `Cozinha`.`Funcionario`(`idFuncionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `Entregador`(
    `idFuncionario` int NOT NULL,
    `numeroCarteira` varchar(19),
    `categoriaCarteira` char(3),
    `validadeCarteira` date, 
    PRIMARY KEY (`idFuncionario`),
	CONSTRAINT `fk_funcionario_entregador`
    FOREIGN KEY(`idFuncionario`)
    REFERENCES `Cozinha`.`Funcionario`(`idFuncionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
)ENGINE = INNODB;
-- Criando tabela Auxiliar_ajuda_cozinheira
CREATE TABLE IF NOT EXISTS `Auxiliar_ajuda_cozinheira`(
    `idAuxiliar` int NOT NULL,
    `idCozinheira` int NOT NULL,
    `dataAjuda` DATE,
    PRIMARY KEY(`idAuxiliar`,`idCozinheira`,`dataAjuda`),
	CONSTRAINT `fk_auxiliar_ajuda`
    	FOREIGN KEY (`idAuxiliar`)
    	REFERENCES `Cozinha`.`Auxiliar`(`idFuncionario`),
    CONSTRAINT `fk_ajuda_cozinheira`
    	FOREIGN KEY(`idCozinheira`)
    	REFERENCES `Cozinha`.`Cozinheira`(`idFuncionario`)
) ENGINE = INNODB;

-- CRiando tabela Cliente
CREATE TABLE IF NOT EXISTS `Cliente`(
    `idCliente` int NOT NULL,
    `nomeCliente` varchar(144) NOT NULL,
    `telefone` varchar(15) NOT NULL,
    PRIMARY KEY(`idCliente`)
)ENGINE = INNODB;

-- Criando tabela pedido
CREATE TABLE IF NOT EXISTS `Pedido`(
    `idPedido` int NOT NULL,
    `idCliente` int NOT NULL,
    PRIMARY KEY(`idPedido`),
    CONSTRAINT `fk_cliente_pedido`
    	FOREIGN KEY(`idCliente`)
    	REFERENCES `Cozinha`.`Cliente`(`idCliente`)
)ENGINE = INNODB;

-- Criando tabela Prato
CREATE TABLE IF NOT EXISTS `Prato`(
    `idPrato` int NOT NULL,
    `nome` varchar(144) NOT NULL,
    `preco` decimal(10,2) NOT NULL,
    PRIMARY KEY(`idPrato`)
    )ENGINE = INNODB;

CREATE TABLE IF NOT EXISTS `Prato_pertence_pedido`(
    `idPrato` int NOT NULL,
    `idPedido` int NOT NULL,
    `quantidade` int NOT NULL,
    PRIMARY KEY(`idPrato`,`idPedido`),
    CONSTRAINT `fk_pertence_pedido`
    	FOREIGN KEY(`idPedido`)
    	REFERENCES `Cozinha`.`Pedido`(`idPedido`),
    CONSTRAINT `fk_prato_pertence`
    	FOREIGN KEY(`idPrato`)
    	REFERENCES `Cozinha`.`Prato`(`idPrato`)
)ENGINE = INNODB;

-- Criando Guarnicoes
CREATE TABLE IF NOT EXISTS `Guarnicao`(
    `idGuarnicao`int NOT NULL,
    `nomeGuarnicao` varchar(144) NOT NULL,
    `descricaoGuarnicao` varchar(144),
    PRIMARY KEY(`idGuarnicao`)
    ) ENGINE = INNODB;
-- Criando Prato_guarnicao
CREATE TABLE IF NOT EXISTS `Prato_guarnicao`(
    `prato`int NOT NULL,
    `guarnicao` int NOT NULL,
    PRIMARY KEY(`prato`,`guarnicao`),
    CONSTRAINT `fk_prato_guarnicao_idPrato`
    	FOREIGN KEY(`prato`)
    	REFERENCES `Cozinha`.`Prato`(`idprato`),
    CONSTRAINT `fk_prato_guarnicao_idGuarnicao`
    	FOREIGN KEY (`guarnicao`)
    	REFERENCES `Cozinha`.`Guarnicao`(`idGuarnicao`)
) ENGINE = INNODB;

-- Criando tebela-relacao Cozinheira_prepara_Prato
CREATE TABLE IF NOT EXISTS `Cozinheira_prepara_prato`(
    `cozinheira` int NOT NULL,
    `idPrato` int NOT NULL,
    `dataPreparacao` date NOT NULL,
    PRIMARY KEY(`cozinheira`,`idPrato`, `dataPreparacao`),
    CONSTRAINT `fk_cozinheira_prepara`
    	FOREIGN KEY (`cozinheira`)
    	REFERENCES `Cozinha`.`Cozinheira`(`idFuncionario`),
    CONSTRAINT `fk_prepara_prato`
    	FOREIGN KEY (`idPrato`)
    	REFERENCES `Cozinha`.`Prato`(`idPrato`)
    )ENGINE = INNODB;

-- Criando tabela ENderecoCliente
CREATE TABLE IF NOT EXISTS `Endereco_cliente`(
    `idEndereco` int NOT NULL,
    `rua` varchar(144) NOT NULL,
    `numero` varchar(10) NOT NULL,
    `cidade` varchar(44) NOT NULL,
    `estado` char(3) NOT NULL,
    `descricao` varchar(244),
    `idCliente` int NOT NULL,
    PRIMARY KEY(`idEndereco`),
    CONSTRAINT `fk_endereco_idCLiente`
        FOREIGN KEY (`idCliente`)
        REFERENCES `Cozinha`.`Cliente`(`idCliente`)
) ENGINE = INNODB;

-- Criando tabelas de mandar pedidos
CREATE TABLE IF NOT EXISTS `Pedido_despachado_entregador`(
    `pedido` int NOT NULL,
    `entregador` int NOT NULL,
    `hora` time NOT NULL,
    PRIMARY KEY(`pedido`,`entregador`),
    CONSTRAINT `fk_pedido_despachado`
    	FOREIGN KEY(`pedido`)
    	REFERENCES `Cozinha`.`Pedido`(`idPedido`),
    CONSTRAINT `fk_despachado_entregador`
    	FOREIGN KEY (`entregador`)
    	REFERENCES `Cozinha`.`Entregador`(`idFuncionario`)
    ) ENGINE = INNODB;
-- Criando Tabela Entregador_entrega_pedido
CREATE TABLE IF NOT EXISTS `Entregador_entrega_pedido`(
    `entregador` int NOT NULL,
    `pedido` int NOT NULL UNIQUE,
    `data`date NOT NULL,
    `hora` time NOT NULL,
    PRIMARY KEY(`entregador`,`pedido`),
    CONSTRAINT `fk_entregador_entrega`
    	FOREIGN KEY(`entregador`)
    	REFERENCES `Cozinha`.`Entregador`(`idFuncionario`),
    CONSTRAINT `fk_entrega_pedido`
    	FOREIGN KEY(`pedido`)
    	REFERENCES `Cozinha`.`Pedido`(`idPedido`)
)ENGINE = INNODB;
