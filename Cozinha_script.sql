-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: mysql:3306
-- Generation Time: Sep 29, 2025 at 02:15 AM
-- Server version: 9.4.0
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Cozinha`
--

-- --------------------------------------------------------

--
-- Table structure for table `Auxiliar`
--

CREATE TABLE `Auxiliar` (
  `idFuncionario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Auxiliar`
--

INSERT INTO `Auxiliar` (`idFuncionario`) VALUES
(14),
(15),
(16);

-- --------------------------------------------------------

--
-- Table structure for table `Auxiliar_ajuda_cozinheira`
--

CREATE TABLE `Auxiliar_ajuda_cozinheira` (
  `idAuxiliar` int NOT NULL,
  `idCozinheira` int NOT NULL,
  `dataAjuda` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Auxiliar_ajuda_cozinheira`
--

INSERT INTO `Auxiliar_ajuda_cozinheira` (`idAuxiliar`, `idCozinheira`, `dataAjuda`) VALUES
(16, 11, '2025-08-26'),
(15, 12, '2025-08-27'),
(14, 13, '2025-09-28');

-- --------------------------------------------------------

--
-- Table structure for table `Cliente`
--

CREATE TABLE `Cliente` (
  `idCliente` int NOT NULL,
  `nomeCliente` varchar(144) NOT NULL,
  `telefone` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Cliente`
--

INSERT INTO `Cliente` (`idCliente`, `nomeCliente`, `telefone`) VALUES
(1, 'Estefania', '198-4961'),
(2, 'Leopoldo', '1894-4961'),
(3, 'Variad', '445198-4961'),
(4, 'Kamile', '1984-8894');

-- --------------------------------------------------------

--
-- Table structure for table `Cozinheira`
--

CREATE TABLE `Cozinheira` (
  `idFuncionario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Cozinheira`
--

INSERT INTO `Cozinheira` (`idFuncionario`) VALUES
(11),
(12),
(13);

-- --------------------------------------------------------

--
-- Table structure for table `Cozinheira_prepara_prato`
--

CREATE TABLE `Cozinheira_prepara_prato` (
  `cozinheira` int NOT NULL,
  `idPrato` int NOT NULL,
  `dataPreparacao` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Cozinheira_prepara_prato`
--

INSERT INTO `Cozinheira_prepara_prato` (`cozinheira`, `idPrato`, `dataPreparacao`) VALUES
(11, 1, '2025-09-28'),
(12, 1, '2025-08-27'),
(11, 2, '2025-09-28'),
(12, 2, '2025-08-27'),
(13, 3, '2025-08-26'),
(13, 4, '2025-08-26'),
(13, 5, '2025-08-25'),
(13, 5, '2025-08-26');

-- --------------------------------------------------------

--
-- Table structure for table `Endereco_cliente`
--

CREATE TABLE `Endereco_cliente` (
  `idEndereco` int NOT NULL,
  `rua` varchar(144) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `cidade` varchar(44) NOT NULL,
  `estado` char(3) NOT NULL,
  `descricao` varchar(244) DEFAULT NULL,
  `idCliente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Endereco_cliente`
--

INSERT INTO `Endereco_cliente` (`idEndereco`, `rua`, `numero`, `cidade`, `estado`, `descricao`, `idCliente`) VALUES
(1, 'socorro', '15d', 'Campo Grande', 'MS', 'trabalho', 1),
(2, 'impossivel', '4582', 'Campo Grande', 'MS', 'casa 2', 2),
(3, 'fazer', '1000', 'Campo Grande', 'MS', 'casa principal', 3),
(4, 'isso tudo', '456', 'Campo Grande', 'MS', 'avó', 4),
(5, 'em apenas 3 h', '45d5', 'Campo Grande', 'MS', 'hospício', 4);

-- --------------------------------------------------------

--
-- Table structure for table `Entregador`
--

CREATE TABLE `Entregador` (
  `idFuncionario` int NOT NULL,
  `numeroCarteira` varchar(19) DEFAULT NULL,
  `categoriaCarteira` char(3) DEFAULT NULL,
  `validadeCarteira` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Entregador`
--

INSERT INTO `Entregador` (`idFuncionario`, `numeroCarteira`, `categoriaCarteira`, `validadeCarteira`) VALUES
(1, '11968746', 'A', '2035-08-25'),
(2, '12968746', 'B', '2034-08-26'),
(3, '13648746', 'AB', '2025-08-27'),
(4, '14687446', 'AB', '2026-08-28'),
(5, '15968746', 'ABD', '2027-11-29'),
(6, '16387446', 'AD', '2029-10-30'),
(7, '17684746', 'A', '2028-10-26'),
(8, '18421426', 'B', '2032-09-16'),
(9, '19968746', 'ABD', '2031-04-28'),
(10, '19968746', 'AB', '2030-06-30');

-- --------------------------------------------------------

--
-- Table structure for table `Entregador_entrega_pedido`
--

CREATE TABLE `Entregador_entrega_pedido` (
  `entregador` int NOT NULL,
  `pedido` int NOT NULL,
  `data` date NOT NULL,
  `hora` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Entregador_entrega_pedido`
--

INSERT INTO `Entregador_entrega_pedido` (`entregador`, `pedido`, `data`, `hora`) VALUES
(1, 1, '2025-09-28', '10:30:00'),
(4, 2, '2025-08-27', '12:50:00'),
(5, 3, '2025-08-27', '23:30:00'),
(8, 4, '2025-08-26', '14:50:00'),
(10, 5, '2025-08-26', '16:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `Funcionario`
--

CREATE TABLE `Funcionario` (
  `idFuncionario` int NOT NULL,
  `nome` varchar(144) NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `dtAdmissao` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Funcionario`
--

INSERT INTO `Funcionario` (`idFuncionario`, `nome`, `telefone`, `dtAdmissao`) VALUES
(1, 'Jose', '15984- 5464', '2011-01-26'),
(2, 'Luana', '15945- 7545', '2012-01-26'),
(3, 'Rodrigo', '15945- 7512', '2025-01-26'),
(4, 'Felipe', '15945- 7513', '2024-01-26'),
(5, 'Alberto', '15945- 7514', '2023-01-26'),
(6, 'Larissa', '15945- 7515', '2022-01-26'),
(7, 'Roberto', '15945- 7516', '2021-01-26'),
(8, 'Junior', '15945- 7517', '2020-01-26'),
(9, 'Lorenzo', '15945- 7518', '2019-01-26'),
(10, 'Kaique', '15945- 7519', '2018-01-26'),
(11, 'Ayuri', '15945- 7521', '2017-01-26'),
(12, 'Sonia', '15945- 7523', '2016-01-26'),
(13, 'Severino', '15945- 7524', '2015-01-26'),
(14, 'Akatiau', '15945- 7526', '2014-01-26'),
(15, 'Sensif', '15945- 7554', '2013-01-26'),
(16, 'Lucas', '15945- 7545', '2012-01-26');

-- --------------------------------------------------------

--
-- Table structure for table `Guarnicao`
--

CREATE TABLE `Guarnicao` (
  `idGuarnicao` int NOT NULL,
  `nomeGuarnicao` varchar(144) NOT NULL,
  `descricaoGuarnicao` varchar(144) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Guarnicao`
--

INSERT INTO `Guarnicao` (`idGuarnicao`, `nomeGuarnicao`, `descricaoGuarnicao`) VALUES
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

-- --------------------------------------------------------

--
-- Table structure for table `Pedido`
--

CREATE TABLE `Pedido` (
  `idPedido` int NOT NULL,
  `idCliente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Pedido`
--

INSERT INTO `Pedido` (`idPedido`, `idCliente`) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 4);

-- --------------------------------------------------------

--
-- Table structure for table `Pedido_despachado_entregador`
--

CREATE TABLE `Pedido_despachado_entregador` (
  `pedido` int NOT NULL,
  `entregador` int NOT NULL,
  `hora` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Pedido_despachado_entregador`
--

INSERT INTO `Pedido_despachado_entregador` (`pedido`, `entregador`, `hora`) VALUES
(1, 1, '10:20:00'),
(2, 4, '12:20:00'),
(3, 5, '23:20:00'),
(4, 8, '14:20:00'),
(5, 10, '16:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `Prato`
--

CREATE TABLE `Prato` (
  `idPrato` int NOT NULL,
  `nome` varchar(144) NOT NULL,
  `preco` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Prato`
--

INSERT INTO `Prato` (`idPrato`, `nome`, `preco`) VALUES
(1, 'Bife Acebolado', 56.10),
(2, 'Frango empanado', 25.15),
(3, 'Bife Caramelizado', 156.10),
(4, 'Filé de sardinha', 79.10),
(5, 'Peixonauta', 35.80);

-- --------------------------------------------------------

--
-- Table structure for table `Prato_guarnicao`
--

CREATE TABLE `Prato_guarnicao` (
  `prato` int NOT NULL,
  `guarnicao` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Prato_guarnicao`
--

INSERT INTO `Prato_guarnicao` (`prato`, `guarnicao`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(1, 2),
(3, 2),
(2, 3),
(4, 4),
(5, 5),
(1, 6),
(2, 6),
(3, 6),
(5, 6),
(4, 7),
(5, 7),
(4, 8),
(1, 9),
(3, 9),
(1, 10);

-- --------------------------------------------------------

--
-- Table structure for table `Prato_pertence_pedido`
--

CREATE TABLE `Prato_pertence_pedido` (
  `idPrato` int NOT NULL,
  `idPedido` int NOT NULL,
  `quantidade` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Prato_pertence_pedido`
--

INSERT INTO `Prato_pertence_pedido` (`idPrato`, `idPedido`, `quantidade`) VALUES
(1, 1, 1),
(1, 2, 2),
(1, 3, 1),
(1, 5, 2),
(2, 1, 1),
(2, 3, 2),
(2, 5, 1),
(3, 1, 1),
(3, 2, 2),
(3, 5, 2),
(4, 2, 1),
(4, 3, 2),
(4, 5, 1),
(5, 1, 1),
(5, 2, 2),
(5, 3, 3),
(5, 4, 4),
(5, 5, 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Auxiliar`
--
ALTER TABLE `Auxiliar`
  ADD PRIMARY KEY (`idFuncionario`);

--
-- Indexes for table `Auxiliar_ajuda_cozinheira`
--
ALTER TABLE `Auxiliar_ajuda_cozinheira`
  ADD PRIMARY KEY (`idAuxiliar`,`idCozinheira`,`dataAjuda`),
  ADD KEY `fk_ajuda_cozinheira` (`idCozinheira`);

--
-- Indexes for table `Cliente`
--
ALTER TABLE `Cliente`
  ADD PRIMARY KEY (`idCliente`);

--
-- Indexes for table `Cozinheira`
--
ALTER TABLE `Cozinheira`
  ADD PRIMARY KEY (`idFuncionario`);

--
-- Indexes for table `Cozinheira_prepara_prato`
--
ALTER TABLE `Cozinheira_prepara_prato`
  ADD PRIMARY KEY (`cozinheira`,`idPrato`,`dataPreparacao`),
  ADD KEY `fk_prepara_prato` (`idPrato`);

--
-- Indexes for table `Endereco_cliente`
--
ALTER TABLE `Endereco_cliente`
  ADD PRIMARY KEY (`idEndereco`),
  ADD KEY `fk_endereco_idCLiente` (`idCliente`);

--
-- Indexes for table `Entregador`
--
ALTER TABLE `Entregador`
  ADD PRIMARY KEY (`idFuncionario`);

--
-- Indexes for table `Entregador_entrega_pedido`
--
ALTER TABLE `Entregador_entrega_pedido`
  ADD PRIMARY KEY (`entregador`,`pedido`),
  ADD KEY `fk_entrega_pedido` (`pedido`);

--
-- Indexes for table `Funcionario`
--
ALTER TABLE `Funcionario`
  ADD PRIMARY KEY (`idFuncionario`);

--
-- Indexes for table `Guarnicao`
--
ALTER TABLE `Guarnicao`
  ADD PRIMARY KEY (`idGuarnicao`);

--
-- Indexes for table `Pedido`
--
ALTER TABLE `Pedido`
  ADD PRIMARY KEY (`idPedido`),
  ADD KEY `fk_cliente_pedido` (`idCliente`);

--
-- Indexes for table `Pedido_despachado_entregador`
--
ALTER TABLE `Pedido_despachado_entregador`
  ADD PRIMARY KEY (`pedido`,`entregador`),
  ADD KEY `fk_despachado_entregador` (`entregador`);

--
-- Indexes for table `Prato`
--
ALTER TABLE `Prato`
  ADD PRIMARY KEY (`idPrato`);

--
-- Indexes for table `Prato_guarnicao`
--
ALTER TABLE `Prato_guarnicao`
  ADD PRIMARY KEY (`prato`,`guarnicao`),
  ADD KEY `fk_prato_guarnicao_idGuarnicao` (`guarnicao`);

--
-- Indexes for table `Prato_pertence_pedido`
--
ALTER TABLE `Prato_pertence_pedido`
  ADD PRIMARY KEY (`idPrato`,`idPedido`),
  ADD KEY `fk_pertence_pedido` (`idPedido`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Funcionario`
--
ALTER TABLE `Funcionario`
  MODIFY `idFuncionario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Auxiliar`
--
ALTER TABLE `Auxiliar`
  ADD CONSTRAINT `fk_funcionario_auxiliar` FOREIGN KEY (`idFuncionario`) REFERENCES `Funcionario` (`idFuncionario`);

--
-- Constraints for table `Auxiliar_ajuda_cozinheira`
--
ALTER TABLE `Auxiliar_ajuda_cozinheira`
  ADD CONSTRAINT `fk_ajuda_cozinheira` FOREIGN KEY (`idCozinheira`) REFERENCES `Cozinheira` (`idFuncionario`),
  ADD CONSTRAINT `fk_auxiliar_ajuda` FOREIGN KEY (`idAuxiliar`) REFERENCES `Auxiliar` (`idFuncionario`);

--
-- Constraints for table `Cozinheira`
--
ALTER TABLE `Cozinheira`
  ADD CONSTRAINT `fk_funcionario_Cozinheira` FOREIGN KEY (`idFuncionario`) REFERENCES `Funcionario` (`idFuncionario`);

--
-- Constraints for table `Cozinheira_prepara_prato`
--
ALTER TABLE `Cozinheira_prepara_prato`
  ADD CONSTRAINT `fk_cozinheira_prepara` FOREIGN KEY (`cozinheira`) REFERENCES `Cozinheira` (`idFuncionario`),
  ADD CONSTRAINT `fk_prepara_prato` FOREIGN KEY (`idPrato`) REFERENCES `Prato` (`idPrato`);

--
-- Constraints for table `Endereco_cliente`
--
ALTER TABLE `Endereco_cliente`
  ADD CONSTRAINT `fk_endereco_idCLiente` FOREIGN KEY (`idCliente`) REFERENCES `Cliente` (`idCliente`);

--
-- Constraints for table `Entregador`
--
ALTER TABLE `Entregador`
  ADD CONSTRAINT `fk_funcionario_entregador` FOREIGN KEY (`idFuncionario`) REFERENCES `Funcionario` (`idFuncionario`);

--
-- Constraints for table `Entregador_entrega_pedido`
--
ALTER TABLE `Entregador_entrega_pedido`
  ADD CONSTRAINT `fk_entrega_pedido` FOREIGN KEY (`pedido`) REFERENCES `Pedido` (`idPedido`),
  ADD CONSTRAINT `fk_entregador_entrega` FOREIGN KEY (`entregador`) REFERENCES `Entregador` (`idFuncionario`);

--
-- Constraints for table `Pedido`
--
ALTER TABLE `Pedido`
  ADD CONSTRAINT `fk_cliente_pedido` FOREIGN KEY (`idCliente`) REFERENCES `Cliente` (`idCliente`);

--
-- Constraints for table `Pedido_despachado_entregador`
--
ALTER TABLE `Pedido_despachado_entregador`
  ADD CONSTRAINT `fk_despachado_entregador` FOREIGN KEY (`entregador`) REFERENCES `Entregador` (`idFuncionario`),
  ADD CONSTRAINT `fk_pedido_despachado` FOREIGN KEY (`pedido`) REFERENCES `Pedido` (`idPedido`);

--
-- Constraints for table `Prato_guarnicao`
--
ALTER TABLE `Prato_guarnicao`
  ADD CONSTRAINT `fk_prato_guarnicao_idGuarnicao` FOREIGN KEY (`guarnicao`) REFERENCES `Guarnicao` (`idGuarnicao`),
  ADD CONSTRAINT `fk_prato_guarnicao_idPrato` FOREIGN KEY (`prato`) REFERENCES `Prato` (`idPrato`);

--
-- Constraints for table `Prato_pertence_pedido`
--
ALTER TABLE `Prato_pertence_pedido`
  ADD CONSTRAINT `fk_pertence_pedido` FOREIGN KEY (`idPedido`) REFERENCES `Pedido` (`idPedido`),
  ADD CONSTRAINT `fk_prato_pertence` FOREIGN KEY (`idPrato`) REFERENCES `Prato` (`idPrato`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
