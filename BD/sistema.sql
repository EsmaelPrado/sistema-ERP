-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 16-Jan-2024 às 19:42
-- Versão do servidor: 10.4.11-MariaDB
-- versão do PHP: 7.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `sistema`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `categorias`
--

CREATE TABLE `categorias` (
  `cat_id` int(11) NOT NULL,
  `cat_nome` varchar(255) NOT NULL DEFAULT '',
  `cat_sigla` varchar(255) NOT NULL DEFAULT '',
  `cat_estado` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `categorias`
--

INSERT INTO `categorias` (`cat_id`, `cat_nome`, `cat_sigla`, `cat_estado`) VALUES
(1, 'Computadores', 'Comp', 'Activa'),
(7, 'Impressoras', 'IMP', 'Inactiva'),
(8, 'Telefones', 'TLF', 'Activa'),
(10, 'Pendrives', 'PD', 'Activa'),
(11, 'Teclados', 'TC', 'Activa'),
(12, 'Outros', 'OT', 'Activa');

-- --------------------------------------------------------

--
-- Estrutura da tabela `clientes`
--

CREATE TABLE `clientes` (
  `cli_id` int(11) NOT NULL,
  `cli_nif` varchar(255) DEFAULT '',
  `cli_nome` varchar(250) NOT NULL,
  `cli_apelido` varchar(250) NOT NULL,
  `cli_telefone` varchar(30) NOT NULL,
  `cli_endereco` varchar(250) NOT NULL,
  `cli_email` varchar(255) DEFAULT '',
  `cli_tipo` varchar(255) NOT NULL DEFAULT '',
  `cli_status` varchar(50) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `clientes`
--

INSERT INTO `clientes` (`cli_id`, `cli_nif`, `cli_nome`, `cli_apelido`, `cli_telefone`, `cli_endereco`, `cli_email`, `cli_tipo`, `cli_status`) VALUES
(1, '00000000000000', 'Consumidor Final', '', '000000000', 'Defaut', '', 'Pessoa Individual', 'Activo'),
(2, '40506070821301', 'Odeth', 'Santos', '928547136', 'Bairro Quioche', 'odeth@gmail.com', 'Pessoa Individual', 'Activo'),
(8, '80906050404777', 'Gabinete Provincial da Saúde', '', '921547896', 'Rua 31 de Janeiro', 'gabsaude@gmail.com', 'Entidade Empresarial', 'Activo'),
(9, '90807040501020', 'Celestino', 'Domingos', '928475130', 'Bairro Benfica rua 12', '', 'Pessoa Individual', 'Activo'),
(10, '80104520103202', 'Rita', 'Samuel', '958741023', 'Bairro da Goa', '', 'Pessoa Individual', 'Activo'),
(11, '80704521032323', 'dolores', 'Dos Santos', '926778451', 'Bairro do Calohombo', 'jessica@gmail.com', 'Pessoa Individual', 'Inactivo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `compras`
--

CREATE TABLE `compras` (
  `comp_id` int(11) NOT NULL,
  `cod_compra` varchar(200) NOT NULL DEFAULT '',
  `data_compra` date DEFAULT NULL,
  `comp_qtd` int(11) NOT NULL,
  `comp_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `comp_documento` varchar(255) NOT NULL DEFAULT '',
  `comp_aquisicao` varchar(255) NOT NULL DEFAULT '',
  `user_id` int(11) NOT NULL,
  `forn_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `compras`
--

INSERT INTO `compras` (`comp_id`, `cod_compra`, `data_compra`, `comp_qtd`, `comp_total`, `comp_documento`, `comp_aquisicao`, `user_id`, `forn_id`) VALUES
(90, 'CP28321-1', '2021-06-27', 30, '150000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(91, 'CP46929-2', '2021-06-26', 50, '13000000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 1),
(92, 'CP92489-3', '2021-06-30', 60, '180000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(93, 'CP95791-4', '2021-06-28', 130, '2460000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(94, 'CP51868-5', '2021-07-01', 20, '120000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(95, 'CP28567-6', '2021-07-04', 25, '2619950.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(96, 'CP56504-7', '2021-07-09', 10, '10000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(97, 'CP71800-8', '1970-01-01', 1, '-30.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(98, 'CP61234-9', '2021-07-31', 5, '24800.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(99, 'CP03237-10', '2021-07-31', 2, '10000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(100, 'CP91735-11', '1970-01-01', 100, '500000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(101, 'CP09135-12', '2021-08-19', 80, '240000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(102, 'CP07780-13', '2021-09-03', 100, '300000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(103, 'CP79133-14', '2021-09-01', 10, '30000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(104, 'CP71933-15', '2021-08-29', 15, '60000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 1),
(105, 'CP09743-16', '2021-08-28', 10, '70000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(106, 'CP02696-17', '2021-08-31', 80, '400000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(107, 'CP35615-18', '2021-09-20', 10, '50000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(108, 'CP95934-19', '2021-10-04', 12, '370000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(109, 'CP67147-20', '2021-10-06', 2, '11500.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2),
(110, 'CP07081-21', '2022-04-07', 15, '105000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(111, 'CP39545-22', '2022-08-09', 11, '55000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(112, 'CP19262-23', '2022-10-12', 3, '34000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(113, 'CP10102-24', '2023-05-31', 10, '200000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(114, 'CP12731-25', '2023-05-31', 25, '80000.00', 'Factura', 'Pronto Pagamento', 1, 3),
(115, 'CP49782-26', '2023-05-31', 30, '525000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 3),
(116, 'CP55670-27', '2023-10-06', 50, '150000.00', 'Factura/Recibo', 'Pronto Pagamento', 1, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhe_compra`
--

CREATE TABLE `detalhe_compra` (
  `detal_id` int(11) NOT NULL,
  `cod_compra` varchar(200) NOT NULL DEFAULT '0',
  `cod_produto` int(11) NOT NULL DEFAULT 0,
  `cod_barra` varchar(255) NOT NULL DEFAULT '',
  `det_descricao` varchar(255) NOT NULL DEFAULT '',
  `det_qtd` int(11) NOT NULL DEFAULT 0,
  `det_preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `det_desconto` decimal(10,2) NOT NULL DEFAULT 0.00,
  `det_troco` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `detalhe_compra`
--

INSERT INTO `detalhe_compra` (`detal_id`, `cod_compra`, `cod_produto`, `cod_barra`, `det_descricao`, `det_qtd`, `det_preco`, `det_desconto`, `det_troco`) VALUES
(1, 'CP28321-1', 5, '0001', 'Pendrive KingSton 8GB', 30, '5000.00', '0.00', '0.00'),
(2, 'CP46929-2', 6, '0002', 'Computador HP Pavillon Elite', 50, '260000.00', '0.00', '0.00'),
(3, 'CP92489-3', 13, '0008', 'Auriculares Xphone', 60, '3000.00', '0.00', '0.00'),
(4, 'CP95791-4', 8, '0004', 'Tecldo Genius', 80, '12000.00', '0.00', '0.00'),
(5, 'CP95791-4', 14, '0009', 'Disco Rigido Transcend 500 GB', 50, '30000.00', '0.00', '0.00'),
(6, 'CP51868-5', 5, '0001', 'Pendrive KingSton 8GB', 20, '6000.00', '0.00', '0.00'),
(7, 'CP28567-6', 5, '0001', 'Pendrive KingSton 8GB', 10, '7000.00', '50.00', '0.00'),
(8, 'CP28567-6', 7, '0003', 'Iphone 8 Plus 260GB', 15, '170000.00', '0.00', '0.00'),
(9, 'CP56504-7', 5, '0001', 'Pendrive KingSton 8GB', 10, '1000.00', '0.00', '0.00'),
(10, 'CP71800-8', 5, '0001', 'Pendrive KingSton 8GB', 1, '20.00', '50.00', '0.00'),
(11, 'CP61234-9', 5, '0001', 'Pendrive KingSton 8GB', 5, '5000.00', '200.00', '0.00'),
(12, 'CP03237-10', 13, '0008', 'Auriculares Xphone', 2, '5000.00', '0.00', '0.00'),
(13, 'CP91735-11', 5, '0001', 'Pendrive KingSton 8GB', 100, '5000.00', '0.00', '0.00'),
(14, 'CP09135-12', 13, '0008', 'Auriculares Xphone', 80, '3000.00', '0.00', '0.00'),
(15, 'CP07780-13', 13, '0008', 'Auriculares Xphone', 100, '3000.00', '0.00', '0.00'),
(16, 'CP79133-14', 13, '0008', 'Auriculares Xphone', 10, '3000.00', '0.00', '0.00'),
(17, 'CP71933-15', 16, '789654', 'ListaTest', 15, '4000.00', '0.00', '0.00'),
(18, 'CP09743-16', 15, '000000000', 'test', 10, '7000.00', '0.00', '0.00'),
(19, 'CP02696-17', 5, '0001', 'Pendrive KingSton 8GB', 80, '5000.00', '0.00', '0.00'),
(20, 'CP35615-18', 5, '0001', 'Pendrive KingSton 8GB', 10, '5000.00', '0.00', '0.00'),
(21, 'CP95934-19', 5, '0001', 'Pendrive KingSton 8GB', 5, '5000.00', '0.00', '0.00'),
(22, 'CP95934-19', 7, '0003', 'Iphone 8 Plus 260GB', 5, '160000.00', '0.00', '0.00'),
(23, 'CP67147-20', 5, '0001', 'Pendrive KingSton 8GB', 2, '6000.00', '500.00', '0.00'),
(24, 'CP07081-21', 13, '0008', 'Auriculares Xphone', 15, '7000.00', '0.00', '0.00'),
(25, 'CP39545-22', 13, '0008', 'Auriculares Xphone', 11, '5000.00', '0.00', '0.00'),
(26, 'CP19262-23', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '30000.00', '0.00', '0.00'),
(28, 'CP10102-24', 14, '0009', 'Disco Rigido Transcend 500 GB', 10, '20000.00', '0.00', '0.00'),
(30, 'CP12731-25', 14, '0009', 'Disco Rigido Transcend 500 GB', 15, '2000.00', '0.00', '0.00'),
(32, 'CP49782-26', 14, '0009', 'Disco Rigido Transcend 500 GB', 15, '30000.00', '0.00', '0.00');

--
-- Acionadores `detalhe_compra`
--
DELIMITER $$
CREATE TRIGGER `Update_stock` AFTER INSERT ON `detalhe_compra` FOR EACH ROW BEGIN
  BEGIN
		UPDATE produtos SET prod_stock = prod_stock + new.det_qtd
		WHERE prod_id = NEW.cod_produto;
	END;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhe_orcamento`
--

CREATE TABLE `detalhe_orcamento` (
  `detal_id` int(11) NOT NULL,
  `orc_id` int(11) NOT NULL DEFAULT 0,
  `cod_orcamento` varchar(200) NOT NULL DEFAULT '',
  `acessorios` varchar(255) DEFAULT NULL,
  `totalAcessorio` decimal(10,2) DEFAULT NULL,
  `valor_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `laudo` varchar(255) NOT NULL DEFAULT '',
  `status` varchar(80) NOT NULL DEFAULT '',
  `garantia` varchar(255) DEFAULT NULL,
  `pagamento` varchar(255) NOT NULL DEFAULT '',
  `totalRecebido` decimal(10,2) DEFAULT NULL,
  `desconto` decimal(10,2) DEFAULT NULL,
  `totalPagar` decimal(10,2) DEFAULT NULL,
  `troco` decimal(10,2) DEFAULT NULL,
  `data_saida` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `detalhe_orcamento`
--

INSERT INTO `detalhe_orcamento` (`detal_id`, `orc_id`, `cod_orcamento`, `acessorios`, `totalAcessorio`, `valor_total`, `laudo`, `status`, `garantia`, `pagamento`, `totalRecebido`, `desconto`, `totalPagar`, `troco`, `data_saida`) VALUES
(32, 1, 'ORC91389-1', 'Digital XS', '9000.00', '14000.00', 'Troca do digital', 'Finalizado', '2- Semanas', 'Dinheiro', '14000.00', '0.00', '14000.00', '0.00', '2023-06-07'),
(35, 3, 'ORC72532-2', '', '0.00', '8000.00', 'TESTE', 'Cancelado', NULL, '', NULL, NULL, NULL, NULL, NULL),
(36, 4, 'ORC60353-3', '', '0.00', '8500.00', 'Resetar complete', 'Cancelado', NULL, '', NULL, NULL, NULL, NULL, NULL),
(37, 5, 'ORC70409-4', '', '0.00', '8000.00', 'qqqqqq', 'Aguardando Peça', NULL, '', NULL, NULL, NULL, NULL, NULL),
(38, 6, 'ORC26391-5', 'gggggg', '5000.00', '10000.00', 'GGGGGGGG', 'Cancelado', NULL, '', NULL, NULL, NULL, NULL, NULL),
(39, 7, 'ORC05402-6', 'rrrrr', '5000.00', '15000.00', 'rrrrrr', 'Finalizado', '1-mês', 'Dinheiro', '15000.00', '0.00', '15000.00', '0.00', '2023-06-26'),
(40, 8, 'ORC33820-7', 'rrrrrr', '7000.00', '17000.00', 'rrrrrrrr', 'Finalizado', '2-semanas', 'Dinheiro', '17000.00', '0.00', '17000.00', '0.00', '2023-06-26'),
(41, 10, 'ORC41684-8', '', '0.00', '5000.00', 'zzzzz', 'Finalizado', '1-Semana', 'Dinheiro', '5000.00', '0.00', '5000.00', '0.00', '2023-06-26'),
(42, 12, 'ORC66130-9', '', '0.00', '5000.00', 'Foi trocado o visor por um novo', 'Finalizado', '2-Meses', 'Dinheiro', '5000.00', '0.00', '5000.00', '0.00', '2023-10-06'),
(43, 15, 'ORC15193-10', 'Tela de Samsung tablet', '20000.00', '25000.00', 'Foi trocada a tela quebrada por uma nova', 'Aguardando Aprovação', NULL, '', NULL, NULL, NULL, NULL, NULL);

--
-- Acionadores `detalhe_orcamento`
--
DELIMITER $$
CREATE TRIGGER `UPDATE_STATUS` AFTER INSERT ON `detalhe_orcamento` FOR EACH ROW BEGIN
UPDATE orcamentos SET status = NEW.status WHERE orc_id = NEW.orc_id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `UPDATE_STATUS_APROVADO` AFTER UPDATE ON `detalhe_orcamento` FOR EACH ROW BEGIN
	IF NEW.status <> OLD.status THEN
    
    UPDATE orcamentos SET status = New.status WHERE orc_id = New.orc_id;
    
    ELSE
    
	UPDATE orcamentos SET status = OLD.status WHERE orc_id = OLD.orc_id;
    
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhe_servico`
--

CREATE TABLE `detalhe_servico` (
  `detal_id` int(11) NOT NULL,
  `cod_orcamento` varchar(200) NOT NULL DEFAULT '',
  `cod_servico` int(11) NOT NULL DEFAULT 0,
  `cod_barra` varchar(255) NOT NULL DEFAULT '',
  `det_descricao` varchar(255) NOT NULL DEFAULT '',
  `det_qtd` int(11) NOT NULL DEFAULT 0,
  `det_preco` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `detalhe_servico`
--

INSERT INTO `detalhe_servico` (`detal_id`, `cod_orcamento`, `cod_servico`, `cod_barra`, `det_descricao`, `det_qtd`, `det_preco`) VALUES
(1, 'ORC91389-1', 5, '0006', 'Troca de digital', 1, '5000.00'),
(5, 'ORC60353-3', 3, '0001', 'Restauração de Fabrica', 1, '8500.00'),
(6, 'ORC70409-4', 7, '008070', 'Troca de placa de rede telefónica', 1, '8000.00'),
(7, 'ORC26391-5', 6, '0007', 'Desbloqueio de conta google', 1, '5000.00'),
(10, 'ORC05402-6', 4, '0003', 'Formatação do sistema operacional', 1, '10000.00'),
(11, 'ORC33820-7', 4, '0003', 'Formatação do sistema operacional', 1, '10000.00'),
(12, 'ORC41684-8', 6, '0007', 'Desbloqueio de conta google', 1, '5000.00'),
(13, 'ORC66130-9', 5, '0006', 'Troca de digital', 1, '5000.00'),
(14, 'ORC15193-10', 5, '0006', 'Troca de digital', 1, '5000.00');

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhe_subsidio`
--

CREATE TABLE `detalhe_subsidio` (
  `detal_id` int(11) NOT NULL,
  `trb_id` int(11) NOT NULL DEFAULT 0,
  `sub_id` int(11) NOT NULL DEFAULT 0,
  `descricao` varchar(255) NOT NULL DEFAULT '',
  `valor` decimal(10,2) NOT NULL DEFAULT 0.00,
  `user_codigo` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `detalhe_subsidio`
--

INSERT INTO `detalhe_subsidio` (`detal_id`, `trb_id`, `sub_id`, `descricao`, `valor`, `user_codigo`) VALUES
(41, 3, 2, 'Transporte', '30000.00', 1),
(42, 3, 1, 'Abono Familiar', '40000.00', 1),
(43, 3, 5, 'Alimentação', '300000.00', 1),
(44, 3, 8, 'Reembolso de Despesas', '5000.00', 1),
(45, 3, 6, 'Férias', '200000.00', 1),
(47, 22, 5, 'Alimentação', '15000.00', 1),
(49, 22, 7, 'Natal', '10000.00', 1),
(50, 19, 6, 'Férias', '15000.00', 1),
(51, 19, 5, 'Alimentação', '15000.00', 1),
(52, 22, 2, 'Transporte', '15000.00', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhe_venda`
--

CREATE TABLE `detalhe_venda` (
  `detal_id` int(11) NOT NULL,
  `cod_venda` varchar(200) NOT NULL DEFAULT '',
  `cod_produto` int(11) NOT NULL DEFAULT 0,
  `cod_barra` varchar(255) NOT NULL DEFAULT '',
  `det_descricao` varchar(255) NOT NULL DEFAULT '',
  `det_qtd` int(11) NOT NULL DEFAULT 0,
  `det_preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `totalRecebido` decimal(10,2) NOT NULL DEFAULT 0.00,
  `det_desconto` decimal(10,2) NOT NULL DEFAULT 0.00,
  `totalPagar` decimal(10,2) NOT NULL DEFAULT 0.00,
  `troco` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `detalhe_venda`
--

INSERT INTO `detalhe_venda` (`detal_id`, `cod_venda`, `cod_produto`, `cod_barra`, `det_descricao`, `det_qtd`, `det_preco`, `subtotal`, `totalRecebido`, `det_desconto`, `totalPagar`, `troco`) VALUES
(1, 'VD42094-1', 14, '0009', 'Disco Rigido Transcend 500 GB', 2, '25000.00', '238000.00', '238000.00', '0.00', '238000.00', '0.00'),
(2, 'VD42094-1', 13, '0008', 'Auriculares Xphone', 2, '4000.00', '238000.00', '238000.00', '0.00', '238000.00', '0.00'),
(3, 'VD42094-1', 6, '0002', 'Computador HP Pavillon Elite Book', 1, '180000.00', '238000.00', '238000.00', '0.00', '238000.00', '0.00'),
(4, 'VD59367-2', 13, '0008', 'Auriculares Xphone', 2, '4000.00', '8000.00', '8000.00', '0.00', '8000.00', '0.00'),
(5, 'VD38431-3', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(6, 'VD65524-4', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '25000.00', '25000.00', '25000.00', '0.00', '25000.00', '0.00'),
(7, 'VD64550-5', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '25000.00', '25000.00', '25000.00', '0.00', '25000.00', '0.00'),
(8, 'VD50206-6', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(9, 'VD92078-7', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(10, 'VD35144-8', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(11, 'VD01765-9', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '25000.00', '25000.00', '25000.00', '0.00', '25000.00', '0.00'),
(12, 'VD40103-10', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(13, 'VD16739-11', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(14, 'VD66164-12', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(15, 'VD89704-13', 7, '0003', 'Iphone 8 Plus 260GB', 1, '185000.00', '185000.00', '185000.00', '0.00', '185000.00', '0.00'),
(16, 'VD95759-14', 6, '0002', 'Computador HP Pavillon Elite Book', 1, '180000.00', '205000.00', '205000.00', '0.00', '205000.00', '0.00'),
(17, 'VD95759-14', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '25000.00', '205000.00', '205000.00', '0.00', '205000.00', '0.00'),
(18, 'VD83749-15', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '29000.00', '29000.00', '0.00', '29000.00', '0.00'),
(19, 'VD83749-15', 14, '0009', 'Disco Rigido Transcend 500 GB', 1, '25000.00', '29000.00', '29000.00', '0.00', '29000.00', '0.00'),
(20, 'VD78475-16', 5, '0001', 'Pendrive KingSton 8GB', 1, '9000.00', '22000.00', '23000.00', '0.00', '22000.00', '1000.00'),
(21, 'VD78475-16', 8, '0004', 'Teclado Genius', 1, '13000.00', '22000.00', '23000.00', '0.00', '22000.00', '1000.00'),
(22, 'VD88499-17', 8, '0004', 'Teclado Genius', 1, '13000.00', '13000.00', '13000.00', '0.00', '13000.00', '0.00'),
(23, 'VD37598-18', 6, '0002', 'Computador HP Pavillon Elite Book', 1, '180000.00', '180000.00', '190000.00', '0.00', '180000.00', '10000.00'),
(24, 'VD51116-19', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00'),
(25, 'VD54202-20', 12, '0007', 'Cabo USB', 1, '1000.00', '1000.00', '1000.00', '0.00', '1000.00', '0.00'),
(26, 'VD61152-21', 13, '0008', 'Auriculares Xphone', 1, '4000.00', '4000.00', '4000.00', '0.00', '4000.00', '0.00');

--
-- Acionadores `detalhe_venda`
--
DELIMITER $$
CREATE TRIGGER `baixa_stock` BEFORE INSERT ON `detalhe_venda` FOR EACH ROW BEGIN
  		DECLARE estoque INT;
        
        SELECT prod_stock INTO estoque FROM produtos WHERE prod_id=NEW.cod_produto;
        
        IF (estoque >=NEW.det_qtd) THEN
        
		UPDATE produtos SET prod_stock = prod_stock - new.det_qtd
		WHERE prod_id = NEW.cod_produto;
        
        ELSE
        
        SET new.det_qtd = estoque;
        
        UPDATE produtos SET prod_stock = prod_stock - new.det_qtd
		WHERE prod_id = NEW.cod_produto;
        
        END IF;
        
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura da tabela `devolucoes`
--

CREATE TABLE `devolucoes` (
  `Id` int(11) NOT NULL,
  `data` date DEFAULT NULL,
  `Cod_produto` int(11) NOT NULL DEFAULT 0,
  `qtd` int(11) NOT NULL DEFAULT 0,
  `preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `cod_detalhe` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estrutura da tabela `empresa`
--

CREATE TABLE `empresa` (
  `emp_id` int(11) NOT NULL,
  `emp_nif` varchar(255) NOT NULL DEFAULT '',
  `emp_nome` varchar(255) NOT NULL DEFAULT '',
  `emp_endereco` varchar(255) NOT NULL DEFAULT '',
  `emp_telefone` varchar(255) NOT NULL DEFAULT '',
  `emp_email` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `empresa`
--

INSERT INTO `empresa` (`emp_id`, `emp_nif`, `emp_nome`, `emp_endereco`, `emp_telefone`, `emp_email`) VALUES
(2, '50402030178952', 'Isaac e Filhos Lda', 'Rua Comandante Kassanje', '926824059', 'isaacfilhos@gmail.com');

-- --------------------------------------------------------

--
-- Estrutura da tabela `especialidades`
--

CREATE TABLE `especialidades` (
  `esp_id` int(11) NOT NULL,
  `esp_nome` varchar(255) NOT NULL DEFAULT '',
  `esp_sigla` varchar(15) NOT NULL DEFAULT '',
  `esp_estado` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `especialidades`
--

INSERT INTO `especialidades` (`esp_id`, `esp_nome`, `esp_sigla`, `esp_estado`) VALUES
(1, 'Software', 'SFT', 'Activa'),
(2, 'Hardware', 'HDR', 'Activa'),
(3, 'Redes', 'RDS', 'Activa');

-- --------------------------------------------------------

--
-- Estrutura da tabela `faltas`
--

CREATE TABLE `faltas` (
  `falta_id` int(11) NOT NULL,
  `trb_id` int(11) NOT NULL DEFAULT 0,
  `data_falta` datetime DEFAULT current_timestamp(),
  `falta_tipo` varchar(255) NOT NULL DEFAULT '',
  `falta_observacao` varchar(255) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `faltas`
--

INSERT INTO `faltas` (`falta_id`, `trb_id`, `data_falta`, `falta_tipo`, `falta_observacao`) VALUES
(15, 3, '2022-04-08 23:52:12', 'Não Justificada', 'tyututy'),
(16, 3, '2022-04-09 00:00:59', ' Justificada', 'Não Apresentou todos ducumentos'),
(17, 2, '2022-04-09 00:13:07', 'Não Justificada', ''),
(18, 19, '2022-04-09 00:50:30', 'Não Justificada', ''),
(19, 3, '2022-04-13 18:35:48', 'Não Justificada', ''),
(21, 19, '2022-04-13 18:36:54', 'Não Justificada', ''),
(23, 2, '2022-04-28 19:01:40', 'Não Justificada', ''),
(25, 3, '2022-05-09 18:56:28', 'Não Justificada', ''),
(27, 3, '2022-06-15 21:00:36', 'Não Justificada', '');

-- --------------------------------------------------------

--
-- Estrutura da tabela `ferias`
--

CREATE TABLE `ferias` (
  `feria_id` int(11) NOT NULL,
  `trb_id` int(11) NOT NULL,
  `aquisitivoInic` date NOT NULL,
  `aquisitivoFinal` date NOT NULL,
  `dataInic` date NOT NULL,
  `dataFinal` date NOT NULL,
  `qtd_dias` int(11) NOT NULL DEFAULT 0,
  `observacao` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `ferias`
--

INSERT INTO `ferias` (`feria_id`, `trb_id`, `aquisitivoInic`, `aquisitivoFinal`, `dataInic`, `dataFinal`, `qtd_dias`, `observacao`) VALUES
(14, 3, '2022-02-03', '2023-02-03', '2022-02-17', '2022-03-17', 10, ''),
(15, 2, '2022-02-01', '2022-02-20', '2022-02-19', '2022-03-19', 28, ''),
(16, 2, '2020-06-20', '2021-06-20', '2023-06-13', '2023-06-28', 15, 'Consulta Médica'),
(18, 22, '2021-01-01', '2022-01-01', '2023-06-20', '2023-07-04', 14, 'despensa');

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `forn_id` int(11) NOT NULL,
  `forn_nif` varchar(255) NOT NULL DEFAULT '',
  `forn_nome` varchar(255) NOT NULL DEFAULT '',
  `forn_endereco` varchar(255) DEFAULT '',
  `forn_responsavel` varchar(255) NOT NULL DEFAULT '',
  `forn_telefone` varchar(255) NOT NULL DEFAULT '',
  `forn_email` varchar(255) DEFAULT NULL,
  `status_forn` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `fornecedores`
--

INSERT INTO `fornecedores` (`forn_id`, `forn_nif`, `forn_nome`, `forn_endereco`, `forn_responsavel`, `forn_telefone`, `forn_email`, `status_forn`) VALUES
(1, '00102030407080', 'HP Company', 'Luanda - Angola', 'John Taylor', '923558874', 'hpcomp@gmail.com', 'Activo'),
(2, '11003355227799', 'Grupo Cabe Lda', 'Benguela - Angola', 'Maria João', '92544779933', 'Cabe@gmail.com', 'Activo'),
(3, '33008877446655', 'Lobinet SA', 'Benguela - Angola', 'Domingos José', '9241587963', 'lob@gmail.com', 'Activo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `orcamentos`
--

CREATE TABLE `orcamentos` (
  `orc_id` int(11) NOT NULL,
  `data_abertura` datetime DEFAULT current_timestamp(),
  `cli_codigo` int(11) NOT NULL DEFAULT 0,
  `tec_codigo` int(11) NOT NULL DEFAULT 0,
  `equipamento` varchar(255) NOT NULL DEFAULT '',
  `marca` varchar(255) NOT NULL DEFAULT '',
  `modelo` varchar(255) NOT NULL DEFAULT '',
  `serie` varchar(255) NOT NULL DEFAULT '',
  `avaria` varchar(255) NOT NULL DEFAULT '',
  `avariaVisivel` varchar(255) NOT NULL DEFAULT '',
  `observacao` varchar(255) NOT NULL DEFAULT '',
  `status` varchar(80) NOT NULL DEFAULT '',
  `user_codigo` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `orcamentos`
--

INSERT INTO `orcamentos` (`orc_id`, `data_abertura`, `cli_codigo`, `tec_codigo`, `equipamento`, `marca`, `modelo`, `serie`, `avaria`, `avariaVisivel`, `observacao`, `status`, `user_codigo`) VALUES
(1, '2023-06-07 09:21:41', 10, 5, 'Telefone', 'Iphone', 'XS', 'SN3818-1', 'Visor quebrado', 'Touch não funciona', 'Deixou carregador', 'Finalizado', 1),
(3, '2023-06-07 16:57:27', 2, 3, 'TESTE', 'Teste', 'TESTE', 'SN0373-2', 'TESTE', 'TESTE', 'TESTE', 'Cancelado', 1),
(4, '2023-06-08 09:28:26', 2, 2, 'teste', 'teste', 'teste', 'SN4911-3', 'teste', 'teste', 'teste', 'Cancelado', 1),
(5, '2023-06-08 09:35:10', 10, 3, 'qqqq', 'qqqqqqq', 'qqqqqq', 'SN4502-4', 'qqqqqq', 'qqqqqqq', 'qqqqqqqqqqq', 'Aguardando Peça', 1),
(6, '2023-06-08 10:31:12', 10, 5, 'GGGG', 'GGGGGGGG', 'GGGGGGG', 'SN0125-5', 'GGGGGGGG', 'GGGGGGGG', 'GGGGGGGG', 'Cancelado', 1),
(7, '2023-06-08 11:21:09', 10, 3, 'rrr', 'rrrr', 'rrrrr', 'SN5590-6', 'rrrrrrr', 'rrrrr', 'rrrrrrrr', 'Finalizado', 1),
(8, '2023-06-08 11:28:07', 2, 1, 'wwww', 'wwwww', 'wwwww', 'SN6614-7', 'wwww', 'wwww', 'wwwww', 'Finalizado', 1),
(10, '2023-06-08 13:21:39', 10, 1, 'zz', 'zzzzz', 'zzzz', 'SN0879-8', 'zzzz', 'zzzzz', 'zzzzzzzzz', 'Finalizado', 1),
(11, '2023-10-06 09:15:14', 11, 5, 'Compuatador', 'HP', 'Elite Book', 'SN7736-9', 'Windows não inicializa', 'Falta de teclas', 'Deixou o carregador', 'Pendente', 1),
(12, '2023-10-06 09:16:33', 2, 3, 'Telefone', 'Iphone', '8 Plus', 'SN9929-10', 'Tela quebrada', 'Riscos na capa e não funciona o touch', 'Pin 8080', 'Finalizado', 1),
(13, '2023-10-19 10:11:16', 11, 5, 'Computador', 'Asus', 'X50', 'SN7973-11', 'Teclado não funciona', 'Faltas de teclas', '4040', 'Pendente', 1),
(14, '2023-10-19 10:12:49', 10, 3, 'Telefone', 'Samsung', 'A40', 'SN1389-12', 'Não carrega', 'Tela rachada', '7894', 'Pendente', 1),
(15, '2023-10-19 10:19:28', 2, 1, 'Tablet', 'Samsung', 'Not 4', 'SN0515-13', 'Tela Quebrada', 'Falta dos botão de som', 'Pin-741258', 'Aguardando Aprovação', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `pagamento`
--

CREATE TABLE `pagamento` (
  `pag_id` int(11) NOT NULL,
  `descricao` varchar(255) NOT NULL DEFAULT '',
  `desconto` varchar(255) NOT NULL DEFAULT '',
  `parcela` int(11) NOT NULL DEFAULT 0,
  `sitacao` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `pagamento`
--

INSERT INTO `pagamento` (`pag_id`, `descricao`, `desconto`, `parcela`, `sitacao`) VALUES
(1, 'Dinheiro á vista', '0', 1, 1),
(2, 'Cartão de crédito', '0', 1, 1),
(3, 'A prazo', '0', 1, 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

CREATE TABLE `produtos` (
  `prod_id` int(11) NOT NULL,
  `prod_codigo` varchar(255) NOT NULL DEFAULT '',
  `prod_nome` varchar(255) NOT NULL DEFAULT '',
  `prod_stock` int(11) NOT NULL DEFAULT 0,
  `prod_stockminimo` int(11) NOT NULL DEFAULT 0,
  `prod_venda` decimal(10,2) NOT NULL DEFAULT 0.00,
  `prod_garantia` varchar(255) NOT NULL DEFAULT '',
  `prod_detalhe` varchar(255) DEFAULT NULL,
  `forn_codigo` int(11) NOT NULL DEFAULT 0,
  `cat_codigo` int(11) NOT NULL DEFAULT 0,
  `user_codigo` int(11) NOT NULL DEFAULT 0,
  `prod_estado` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`prod_id`, `prod_codigo`, `prod_nome`, `prod_stock`, `prod_stockminimo`, `prod_venda`, `prod_garantia`, `prod_detalhe`, `forn_codigo`, `cat_codigo`, `user_codigo`, `prod_estado`) VALUES
(5, '0001', 'Pendrive KingSton 8GB', 99, 40, '9000.00', '', 'Preta Vermelha', 2, 10, 1, 'Activo'),
(6, '0002', 'Computador HP Pavillon Elite Book', 36, 15, '180000.00', '', 'Branco Cinzento', 1, 1, 1, 'Activo'),
(7, '0003', 'Iphone 8 Plus 260GB', 7, 12, '185000.00', '', 'Rosa Branco Preto', 2, 8, 1, 'Activo'),
(8, '0004', 'Teclado Genius', 52, 10, '13000.00', '0', 'ghhd', 3, 11, 1, 'Activo'),
(12, '0007', 'Cabo USB', 49, 50, '1000.00', '1 - Semana', 'Preto', 2, 12, 1, 'Activo'),
(13, '0008', 'Auriculares Xphone', 32, 20, '4000.00', '2- Meses', 'Preto Vermelho', 3, 1, 1, 'Activo'),
(14, '0009', 'Disco Rigido Transcend 500 GB', 64, 5, '25000.00', '3 - Semanas', '', 3, 1, 1, 'Activo'),
(15, '000000000', 'test', 0, 10, '1000.00', '1 - Dia', '', 3, 1, 1, 'Activo'),
(16, '789654', 'ListaTest', 18, 50, '5000.00', '2 - Meses', 'test', 1, 10, 1, 'Activo'),
(19, '002255444', 'Placa Gráfica Nvidea Phantom XV9000', 0, 10, '250000.00', '2 - Mês', '', 1, 12, 1, 'Activo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `salarioprocessados`
--

CREATE TABLE `salarioprocessados` (
  `salarioProc_id` int(11) NOT NULL,
  `data_process` datetime DEFAULT current_timestamp(),
  `trb_id` int(11) NOT NULL DEFAULT 0,
  `salarioIliquido` decimal(10,2) NOT NULL DEFAULT 0.00,
  `baseTributavel_inss` decimal(10,2) NOT NULL DEFAULT 0.00,
  `inss_trabalhador` decimal(10,2) NOT NULL DEFAULT 0.00,
  `inss_empresa` decimal(10,2) NOT NULL DEFAULT 0.00,
  `baseTributavel_irt` decimal(10,2) NOT NULL DEFAULT 0.00,
  `numero_falta` int(11) NOT NULL DEFAULT 0,
  `valor_falta` decimal(10,2) NOT NULL DEFAULT 0.00,
  `irt_apurado` decimal(10,2) NOT NULL DEFAULT 0.00,
  `salarioLiquido` decimal(10,2) NOT NULL DEFAULT 0.00,
  `user_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `salarioprocessados`
--

INSERT INTO `salarioprocessados` (`salarioProc_id`, `data_process`, `trb_id`, `salarioIliquido`, `baseTributavel_inss`, `inss_trabalhador`, `inss_empresa`, `baseTributavel_irt`, `numero_falta`, `valor_falta`, `irt_apurado`, `salarioLiquido`, `user_id`) VALUES
(3, '2023-06-13 08:49:55', 19, '130000.00', '115000.00', '3450.00', '9200.00', '111550.00', 0, '0.00', '7501.50', '119048.50', 1),
(4, '2023-06-13 08:54:23', 2, '50000.00', '50000.00', '1500.00', '4000.00', '48500.00', 0, '0.00', '0.00', '48500.00', 1),
(5, '2023-06-26 14:04:23', 22, '115000.00', '115000.00', '3450.00', '9200.00', '96550.00', 0, '0.00', '5655.00', '105895.00', 1),
(6, '2023-06-26 14:07:30', 3, '1147727.27', '907727.27', '27231.82', '72618.18', '1025495.45', 1, '27272.73', '192604.05', '927890.41', 1),
(7, '2023-10-06 09:30:56', 19, '130000.00', '115000.00', '3450.00', '9200.00', '111550.00', 0, '0.00', '7501.50', '119048.50', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `servicos`
--

CREATE TABLE `servicos` (
  `serv_id` int(11) NOT NULL,
  `serv_codigo` varchar(255) NOT NULL DEFAULT '',
  `serv_servico` varchar(255) NOT NULL DEFAULT '',
  `serv_descricao` varchar(255) NOT NULL DEFAULT '',
  `serv_preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `serv_estado` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `servicos`
--

INSERT INTO `servicos` (`serv_id`, `serv_codigo`, `serv_servico`, `serv_descricao`, `serv_preco`, `serv_estado`) VALUES
(3, '0001', 'Restauração de Fabrica', 'Hard Reset em telefones', '8500.00', 'Activo'),
(4, '0003', 'Formatação do sistema operacional', 'Windows Old', '10000.00', 'Activo'),
(5, '0006', 'Troca de digital', 'Digital de telefones', '5000.00', 'Activo'),
(6, '0007', 'Desbloqueio de conta google', 'Computadores e telefones', '5000.00', 'Activo'),
(7, '008070', 'Troca de placa de rede telefónica', 'Placa de telefones', '8000.00', 'Activo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `subsidios`
--

CREATE TABLE `subsidios` (
  `sub_id` int(11) NOT NULL,
  `descricao` varchar(255) NOT NULL DEFAULT '',
  `estado` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `subsidios`
--

INSERT INTO `subsidios` (`sub_id`, `descricao`, `estado`) VALUES
(1, 'Abono Familiar', 'Activo'),
(2, 'Transporte', 'Activo'),
(5, 'Alimentação', 'Activo'),
(6, 'Férias', 'Activo'),
(7, 'Natal', 'Activo'),
(8, 'Reembolso de Despesas', 'Activo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `tecnicos`
--

CREATE TABLE `tecnicos` (
  `tec_id` int(11) NOT NULL,
  `tec_bi` varchar(255) NOT NULL DEFAULT '',
  `tec_nome` varchar(255) NOT NULL DEFAULT '',
  `tec_apelido` varchar(255) NOT NULL DEFAULT '',
  `tec_telefone` varchar(15) NOT NULL DEFAULT '',
  `tec_endereco` varchar(255) NOT NULL DEFAULT '',
  `tec_email` varchar(255) NOT NULL DEFAULT '',
  `esp_codigo` int(11) NOT NULL DEFAULT 0,
  `status_tec` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `tecnicos`
--

INSERT INTO `tecnicos` (`tec_id`, `tec_bi`, `tec_nome`, `tec_apelido`, `tec_telefone`, `tec_endereco`, `tec_email`, `esp_codigo`, `status_tec`) VALUES
(1, '2415789632BA40', 'Domingos', 'Manuel', '925874136', 'Rua Comandante Kassanje', 'manueldomingos@gmail.com', 3, 'Activo'),
(2, '7845963215BA74', 'Divaldo', 'Júlio', '925874874', 'Rua Diogo Cão', 'julio@gmail.com', 2, 'Activo'),
(3, '9080704050LA10', 'Juliana', 'Conceição', '928547156', 'Bairro do Quioche', 'juju@gmail.com', 1, 'Activo'),
(5, '0080901470MO80', 'José', 'Carlos', '936705728', 'Bairro 4 de Abril', 'carlos@gmail.com', 2, 'Activo');

-- --------------------------------------------------------

--
-- Estrutura da tabela `trabalhadores`
--

CREATE TABLE `trabalhadores` (
  `trb_id` int(11) NOT NULL,
  `trb_nome` varchar(255) NOT NULL DEFAULT '',
  `data_nasc` date NOT NULL,
  `trb_identificacao` varchar(255) NOT NULL DEFAULT '',
  `trb_docNumero` varchar(25) NOT NULL DEFAULT '',
  `data_emissao` date NOT NULL,
  `data_caducidade` date NOT NULL,
  `trb_genero` varchar(20) NOT NULL DEFAULT '',
  `trb_estadoCivil` varchar(30) NOT NULL DEFAULT '',
  `trb_nacionalidade` varchar(255) NOT NULL DEFAULT '',
  `trb_tratamento` varchar(255) NOT NULL DEFAULT '',
  `trb_provincia` varchar(255) NOT NULL DEFAULT '',
  `trb_municipio` varchar(255) NOT NULL DEFAULT '',
  `trb_pai` varchar(255) DEFAULT NULL,
  `trb_mae` varchar(255) DEFAULT NULL,
  `trb_habilitacao` varchar(255) NOT NULL DEFAULT '',
  `trb_endereco1` varchar(255) NOT NULL DEFAULT '',
  `trb_endereco2` varchar(255) DEFAULT NULL,
  `trb_fone1` varchar(20) NOT NULL DEFAULT '',
  `trb_fone2` varchar(20) DEFAULT NULL,
  `trb_email` varchar(255) DEFAULT NULL,
  `trb_departamento` varchar(255) NOT NULL DEFAULT '',
  `trb_funcao` varchar(255) NOT NULL DEFAULT '',
  `trb_turno` varchar(30) NOT NULL DEFAULT '',
  `data_admissao` date NOT NULL,
  `data_vencimento` date DEFAULT NULL,
  `trb_nif` varchar(30) DEFAULT NULL,
  `trb_inss` varchar(30) DEFAULT NULL,
  `trb_tipoContrato` varchar(255) NOT NULL DEFAULT '',
  `trb_estadoContrato` varchar(255) NOT NULL DEFAULT '',
  `trb_status` varchar(255) NOT NULL DEFAULT '',
  `trb_deficiencia` varchar(15) NOT NULL DEFAULT '',
  `trb_salario` decimal(10,2) NOT NULL DEFAULT 0.00,
  `trb_Nconta` varchar(255) NOT NULL DEFAULT '',
  `trb_iban` varchar(255) NOT NULL DEFAULT '',
  `trb_banco` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `trabalhadores`
--

INSERT INTO `trabalhadores` (`trb_id`, `trb_nome`, `data_nasc`, `trb_identificacao`, `trb_docNumero`, `data_emissao`, `data_caducidade`, `trb_genero`, `trb_estadoCivil`, `trb_nacionalidade`, `trb_tratamento`, `trb_provincia`, `trb_municipio`, `trb_pai`, `trb_mae`, `trb_habilitacao`, `trb_endereco1`, `trb_endereco2`, `trb_fone1`, `trb_fone2`, `trb_email`, `trb_departamento`, `trb_funcao`, `trb_turno`, `data_admissao`, `data_vencimento`, `trb_nif`, `trb_inss`, `trb_tipoContrato`, `trb_estadoContrato`, `trb_status`, `trb_deficiencia`, `trb_salario`, `trb_Nconta`, `trb_iban`, `trb_banco`) VALUES
(2, 'Teresa Sandra Lino', '1997-09-20', 'Bilhete', '809030787BA012', '2019-03-02', '2022-03-06', 'Feminino', 'Solteiro(a)', 'Angolana', 'Senhor(a)', 'Benguela', 'Benguela', 'José Lino', 'Ana Chilombo', 'Ensino médio', 'Bairro do Miramar', NULL, '938006447', '958741236', 'sandra@gmail.com', 'Logistíca', 'Segurança', 'Noite', '2020-06-20', NULL, '90805060103024', '00783060841590', 'Tempo Indeterminado', 'Activo', 'Normal', 'Não', '50000.00', '54809040301080', '000600008070503021598', 'BAI'),
(3, 'Ana Maria Pascoal Lopes ', '1985-08-28', 'Bilhete', '005002004LA045', '2012-01-01', '0000-00-00', 'Feminino', 'Solteiro(a)', 'Angolana', 'Senhor(a)', 'Luanda', 'Maianga', 'José Carlos Lopes', 'Maria Luísa Pascoal', 'Ensino médio', 'Centralidade Luhongo', NULL, '928628245', '991682845', 'ana@gmail.com', 'vendas', 'Caixa', 'Manhã', '2021-12-27', NULL, '', '01213465465689', 'Tempo Indeterminado', 'Activo', 'Normal', 'Não', '600000.00', '87456321897452', '000600002154789632145', 'BAI'),
(19, 'José Carlos Lopes', '1968-03-14', 'Bilhete', '008020390MO123', '2022-01-22', '2022-01-29', 'Masculino', 'Casado(a)', 'Angolana', 'Senhor(a)', 'Moxico', 'Luena', '', 'Catarina Chinguinha', 'Ensino médio', 'Bairro 4 de Abril', NULL, '936705728', '991705728', 'carlos54@gmail.com', 'vendas', 'Caixa', 'Noite', '2022-01-29', NULL, '00508070405060', '', 'Eventual', 'Activo', 'Férias', 'Não', '100000.00', '00908040506030', '000600007080405060101', 'BAI'),
(22, 'André Pascoal', '1980-02-09', 'Passaporte', '003020012LA079', '2020-01-28', '2022-02-06', 'Masculino', 'Casado(a)', 'Portuguesa', 'Senhor(a)', 'Lisboa', 'Lisboa', 'Paulo Pascal', 'Josefa Domingos', 'Ensino médio', 'Bairro 4 de Abril', NULL, '923857463', '', 'andre@gmail.com', 'Administração', 'Administrador', 'Único', '2021-01-01', '2022-01-27', '', '', 'Tempo Indeterminado', 'Activo', 'Normal', 'Sim', '90000.00', '69857412365422', '000600008054123698552', 'BAI');

-- --------------------------------------------------------

--
-- Estrutura da tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `User_id` int(11) NOT NULL,
  `User_BI` varchar(20) NOT NULL,
  `User_nome` varchar(250) NOT NULL,
  `User_apelido` varchar(250) NOT NULL,
  `User_endereco` varchar(250) NOT NULL,
  `User_telefone` varchar(20) NOT NULL,
  `User_email` varchar(250) NOT NULL,
  `User_usuario` varchar(50) NOT NULL,
  `User_senha` varchar(50) NOT NULL,
  `User_estado` varchar(20) NOT NULL,
  `User_privilegio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `usuarios`
--

INSERT INTO `usuarios` (`User_id`, `User_BI`, `User_nome`, `User_apelido`, `User_endereco`, `User_telefone`, `User_email`, `User_usuario`, `User_senha`, `User_estado`, `User_privilegio`) VALUES
(1, '00000000000000', 'Principal', 'Principal', 'Default', '0000000000', 'principal@gmail.com', 'Principal', 'b05ONnBnajA0eDRucE8vdzdLQjZtZz09', 'Activo', 1),
(9, '56654645645654', 'Paulo', 'Lopes', 'Default', '854654654', 'sangoma@gmail.com', 'Sangoma2020', 'b1Q4NDN5THRIUVJvcGxsM0Yvc2E4dz09', 'Activo', 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela `vendas`
--

CREATE TABLE `vendas` (
  `venda_id` int(11) NOT NULL,
  `cod_venda` varchar(200) NOT NULL DEFAULT '',
  `data_venda` datetime DEFAULT current_timestamp(),
  `cliente_id` int(11) NOT NULL DEFAULT 0,
  `pagamento` varchar(255) NOT NULL DEFAULT '',
  `quantidade` int(11) NOT NULL DEFAULT 0,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `user_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `vendas`
--

INSERT INTO `vendas` (`venda_id`, `cod_venda`, `data_venda`, `cliente_id`, `pagamento`, `quantidade`, `total`, `user_id`) VALUES
(3, 'VD42094-1', '2023-06-07 07:51:55', 1, 'Dinheiro', 5, '238000.00', 1),
(6, 'VD59367-2', '2023-06-07 08:24:45', 8, 'Dinheiro', 2, '8000.00', 1),
(7, 'VD38431-3', '2023-06-07 08:26:25', 1, 'Dinheiro', 1, '4000.00', 1),
(8, 'VD65524-4', '2023-06-07 08:27:32', 9, 'Credito', 1, '25000.00', 1),
(9, 'VD64550-5', '2023-06-07 08:36:47', 8, 'Dinheiro', 1, '25000.00', 1),
(10, 'VD50206-6', '2023-06-07 08:38:26', 1, 'Dinheiro', 1, '4000.00', 1),
(11, 'VD92078-7', '2023-06-07 08:39:05', 9, 'Dinheiro', 1, '4000.00', 1),
(12, 'VD35144-8', '2023-06-07 08:41:05', 9, 'Dinheiro', 1, '4000.00', 1),
(13, 'VD01765-9', '2023-06-07 08:44:25', 10, 'Credito', 1, '25000.00', 1),
(14, 'VD40103-10', '2023-06-07 08:45:20', 1, 'Dinheiro', 1, '4000.00', 1),
(15, 'VD16739-11', '2023-06-07 08:46:05', 10, 'Dinheiro', 1, '4000.00', 1),
(16, 'VD66164-12', '2023-06-07 08:48:30', 10, 'Dinheiro', 1, '4000.00', 1),
(17, 'VD89704-13', '2023-06-07 09:11:27', 1, 'Dinheiro', 1, '185000.00', 1),
(19, 'VD95759-14', '2023-06-14 16:51:09', 1, 'Dinheiro', 2, '205000.00', 1),
(20, 'VD83749-15', '2023-06-14 16:52:40', 10, 'Dinheiro', 2, '29000.00', 1),
(21, 'VD78475-16', '2023-10-06 08:00:46', 11, 'Dinheiro', 2, '22000.00', 1),
(22, 'VD88499-17', '2023-10-19 09:56:45', 1, 'Dinheiro', 1, '13000.00', 1),
(23, 'VD37598-18', '2023-10-19 09:57:14', 1, 'Dinheiro', 1, '180000.00', 1),
(24, 'VD51116-19', '2023-10-19 10:09:20', 1, 'Credito', 1, '4000.00', 1),
(25, 'VD54202-20', '2023-10-19 12:37:16', 1, 'Dinheiro', 1, '1000.00', 1),
(26, 'VD61152-21', '2024-01-16 19:03:04', 1, 'Dinheiro', 1, '4000.00', 1);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`cat_id`);

--
-- Índices para tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`cli_id`);

--
-- Índices para tabela `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`comp_id`),
  ADD KEY `fk_user` (`user_id`),
  ADD KEY `cod_compra` (`cod_compra`),
  ADD KEY `forn_id` (`forn_id`);

--
-- Índices para tabela `detalhe_compra`
--
ALTER TABLE `detalhe_compra`
  ADD PRIMARY KEY (`detal_id`),
  ADD KEY `cod_produto` (`cod_produto`),
  ADD KEY `cod_compra` (`cod_compra`);

--
-- Índices para tabela `detalhe_orcamento`
--
ALTER TABLE `detalhe_orcamento`
  ADD PRIMARY KEY (`detal_id`),
  ADD KEY `cod_orcamento` (`cod_orcamento`),
  ADD KEY `orc_id` (`orc_id`);

--
-- Índices para tabela `detalhe_servico`
--
ALTER TABLE `detalhe_servico`
  ADD PRIMARY KEY (`detal_id`),
  ADD KEY `cod_orcamento` (`cod_orcamento`),
  ADD KEY `cod_servico` (`cod_servico`);

--
-- Índices para tabela `detalhe_subsidio`
--
ALTER TABLE `detalhe_subsidio`
  ADD PRIMARY KEY (`detal_id`),
  ADD KEY `trb_id` (`trb_id`),
  ADD KEY `sub_id` (`sub_id`),
  ADD KEY `user_codigo` (`user_codigo`);

--
-- Índices para tabela `detalhe_venda`
--
ALTER TABLE `detalhe_venda`
  ADD PRIMARY KEY (`detal_id`),
  ADD KEY `cod_venda` (`cod_venda`),
  ADD KEY `cod_produto` (`cod_produto`);

--
-- Índices para tabela `devolucoes`
--
ALTER TABLE `devolucoes`
  ADD PRIMARY KEY (`Id`);

--
-- Índices para tabela `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`emp_id`);

--
-- Índices para tabela `especialidades`
--
ALTER TABLE `especialidades`
  ADD PRIMARY KEY (`esp_id`);

--
-- Índices para tabela `faltas`
--
ALTER TABLE `faltas`
  ADD PRIMARY KEY (`falta_id`),
  ADD KEY `trb_id` (`trb_id`);

--
-- Índices para tabela `ferias`
--
ALTER TABLE `ferias`
  ADD PRIMARY KEY (`feria_id`),
  ADD KEY `trb_id` (`trb_id`);

--
-- Índices para tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`forn_id`);

--
-- Índices para tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  ADD PRIMARY KEY (`orc_id`),
  ADD KEY `fk_cli` (`cli_codigo`),
  ADD KEY `fk_tec` (`tec_codigo`),
  ADD KEY `user_codigo` (`user_codigo`);

--
-- Índices para tabela `pagamento`
--
ALTER TABLE `pagamento`
  ADD PRIMARY KEY (`pag_id`);

--
-- Índices para tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`prod_id`),
  ADD KEY `cat_codigo` (`cat_codigo`),
  ADD KEY `user_codigo` (`user_codigo`),
  ADD KEY `forn_codigo` (`forn_codigo`);

--
-- Índices para tabela `salarioprocessados`
--
ALTER TABLE `salarioprocessados`
  ADD PRIMARY KEY (`salarioProc_id`),
  ADD KEY `trb_id` (`trb_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices para tabela `servicos`
--
ALTER TABLE `servicos`
  ADD PRIMARY KEY (`serv_id`);

--
-- Índices para tabela `subsidios`
--
ALTER TABLE `subsidios`
  ADD PRIMARY KEY (`sub_id`);

--
-- Índices para tabela `tecnicos`
--
ALTER TABLE `tecnicos`
  ADD PRIMARY KEY (`tec_id`),
  ADD KEY `esp_codigo` (`esp_codigo`);

--
-- Índices para tabela `trabalhadores`
--
ALTER TABLE `trabalhadores`
  ADD PRIMARY KEY (`trb_id`);

--
-- Índices para tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`User_id`);

--
-- Índices para tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`venda_id`),
  ADD KEY `cod_venda` (`cod_venda`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `cli_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `compras`
--
ALTER TABLE `compras`
  MODIFY `comp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT de tabela `detalhe_compra`
--
ALTER TABLE `detalhe_compra`
  MODIFY `detal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `detalhe_orcamento`
--
ALTER TABLE `detalhe_orcamento`
  MODIFY `detal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `detalhe_servico`
--
ALTER TABLE `detalhe_servico`
  MODIFY `detal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `detalhe_subsidio`
--
ALTER TABLE `detalhe_subsidio`
  MODIFY `detal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de tabela `detalhe_venda`
--
ALTER TABLE `detalhe_venda`
  MODIFY `detal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `devolucoes`
--
ALTER TABLE `devolucoes`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `empresa`
--
ALTER TABLE `empresa`
  MODIFY `emp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `especialidades`
--
ALTER TABLE `especialidades`
  MODIFY `esp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `faltas`
--
ALTER TABLE `faltas`
  MODIFY `falta_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de tabela `ferias`
--
ALTER TABLE `ferias`
  MODIFY `feria_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `forn_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  MODIFY `orc_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `pagamento`
--
ALTER TABLE `pagamento`
  MODIFY `pag_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `prod_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `salarioprocessados`
--
ALTER TABLE `salarioprocessados`
  MODIFY `salarioProc_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `servicos`
--
ALTER TABLE `servicos`
  MODIFY `serv_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `subsidios`
--
ALTER TABLE `subsidios`
  MODIFY `sub_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `tecnicos`
--
ALTER TABLE `tecnicos`
  MODIFY `tec_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `trabalhadores`
--
ALTER TABLE `trabalhadores`
  MODIFY `trb_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `User_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `venda_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`forn_id`) REFERENCES `fornecedores` (`forn_id`),
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`User_id`);

--
-- Limitadores para a tabela `detalhe_compra`
--
ALTER TABLE `detalhe_compra`
  ADD CONSTRAINT `detalhe_compra_ibfk_2` FOREIGN KEY (`cod_produto`) REFERENCES `produtos` (`prod_id`),
  ADD CONSTRAINT `detalhe_compra_ibfk_3` FOREIGN KEY (`cod_compra`) REFERENCES `compras` (`cod_compra`);

--
-- Limitadores para a tabela `detalhe_orcamento`
--
ALTER TABLE `detalhe_orcamento`
  ADD CONSTRAINT `detalhe_orcamento_ibfk_1` FOREIGN KEY (`orc_id`) REFERENCES `orcamentos` (`orc_id`);

--
-- Limitadores para a tabela `detalhe_servico`
--
ALTER TABLE `detalhe_servico`
  ADD CONSTRAINT `detalhe_servico_ibfk_2` FOREIGN KEY (`cod_servico`) REFERENCES `servicos` (`serv_id`),
  ADD CONSTRAINT `detalhe_servico_ibfk_3` FOREIGN KEY (`cod_orcamento`) REFERENCES `detalhe_orcamento` (`cod_orcamento`);

--
-- Limitadores para a tabela `detalhe_subsidio`
--
ALTER TABLE `detalhe_subsidio`
  ADD CONSTRAINT `detalhe_subsidio_ibfk_1` FOREIGN KEY (`trb_id`) REFERENCES `trabalhadores` (`trb_id`),
  ADD CONSTRAINT `detalhe_subsidio_ibfk_2` FOREIGN KEY (`sub_id`) REFERENCES `subsidios` (`sub_id`),
  ADD CONSTRAINT `detalhe_subsidio_ibfk_3` FOREIGN KEY (`user_codigo`) REFERENCES `usuarios` (`User_id`);

--
-- Limitadores para a tabela `detalhe_venda`
--
ALTER TABLE `detalhe_venda`
  ADD CONSTRAINT `detalhe_venda_ibfk_1` FOREIGN KEY (`cod_venda`) REFERENCES `vendas` (`cod_venda`),
  ADD CONSTRAINT `detalhe_venda_ibfk_2` FOREIGN KEY (`cod_produto`) REFERENCES `produtos` (`prod_id`);

--
-- Limitadores para a tabela `faltas`
--
ALTER TABLE `faltas`
  ADD CONSTRAINT `faltas_ibfk_1` FOREIGN KEY (`trb_id`) REFERENCES `trabalhadores` (`trb_id`);

--
-- Limitadores para a tabela `ferias`
--
ALTER TABLE `ferias`
  ADD CONSTRAINT `ferias_ibfk_1` FOREIGN KEY (`trb_id`) REFERENCES `trabalhadores` (`trb_id`);

--
-- Limitadores para a tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  ADD CONSTRAINT `orcamentos_ibfk_1` FOREIGN KEY (`cli_codigo`) REFERENCES `clientes` (`cli_id`),
  ADD CONSTRAINT `orcamentos_ibfk_2` FOREIGN KEY (`tec_codigo`) REFERENCES `tecnicos` (`tec_id`),
  ADD CONSTRAINT `orcamentos_ibfk_3` FOREIGN KEY (`user_codigo`) REFERENCES `usuarios` (`User_id`);

--
-- Limitadores para a tabela `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `produtos_ibfk_2` FOREIGN KEY (`cat_codigo`) REFERENCES `categorias` (`cat_id`),
  ADD CONSTRAINT `produtos_ibfk_3` FOREIGN KEY (`user_codigo`) REFERENCES `usuarios` (`User_id`),
  ADD CONSTRAINT `produtos_ibfk_4` FOREIGN KEY (`forn_codigo`) REFERENCES `fornecedores` (`forn_id`);

--
-- Limitadores para a tabela `salarioprocessados`
--
ALTER TABLE `salarioprocessados`
  ADD CONSTRAINT `salarioprocessados_ibfk_1` FOREIGN KEY (`trb_id`) REFERENCES `trabalhadores` (`trb_id`),
  ADD CONSTRAINT `salarioprocessados_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`User_id`);

--
-- Limitadores para a tabela `tecnicos`
--
ALTER TABLE `tecnicos`
  ADD CONSTRAINT `tecnicos_ibfk_1` FOREIGN KEY (`esp_codigo`) REFERENCES `especialidades` (`esp_id`);

--
-- Limitadores para a tabela `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`cli_id`),
  ADD CONSTRAINT `vendas_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`User_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
