-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Jun 23, 2026 at 03:36 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sgd_cv`
--

-- --------------------------------------------------------

--
-- Table structure for table `auditoria_sistema`
--

CREATE TABLE `auditoria_sistema` (
  `id` int(11) NOT NULL,
  `mensagem` varchar(500) NOT NULL,
  `tipo_evento` varchar(30) NOT NULL,
  `codigo_evento` varchar(40) NOT NULL,
  `criado_por` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_origem` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auditoria_sistema`
--

INSERT INTO `auditoria_sistema` (`id`, `mensagem`, `tipo_evento`, `codigo_evento`, `criado_por`, `criado_em`, `ip_origem`) VALUES
(1, 'Utilizador \"teste_audit\" (Teste Auditoria) criado, perfil Visualizador.', 'UTILIZADOR', 'UTILIZADOR_CRIADO', 2, '2026-06-22 23:16:38', '::1'),
(2, 'Utilizador \"teste_audit2\" (Teste Auditoria 2) criado, perfil Visualizador.', 'UTILIZADOR', 'UTILIZADOR_CRIADO', 2, '2026-06-22 23:19:41', '::1'),
(3, 'Utilizador \"teste_audit2\" desactivado.', 'UTILIZADOR', 'UTILIZADOR_DESACTIVADO', 2, '2026-06-22 23:19:41', '::1'),
(4, 'Senha de \"teste_audit2\" resetada pelo administrador.', 'UTILIZADOR', 'UTILIZADOR_SENHA_RESETADA', 2, '2026-06-22 23:19:41', '::1'),
(5, 'Utilizador \"teste_audit\" (Teste Auditoria) eliminado.', 'UTILIZADOR', 'UTILIZADOR_ELIMINADO', 2, '2026-06-22 23:19:41', '::1'),
(6, 'Utilizador \"teste_audit2\" (Teste Auditoria 2) eliminado.', 'UTILIZADOR', 'UTILIZADOR_ELIMINADO', 2, '2026-06-22 23:19:42', '::1'),
(7, 'Utilizador \"tecnico\" activado.', 'UTILIZADOR', 'UTILIZADOR_ACTIVADO', 2, '2026-06-22 23:23:22', '::1'),
(8, 'Utilizador \"tecnico\" desactivado.', 'UTILIZADOR', 'UTILIZADOR_DESACTIVADO', 2, '2026-06-22 23:23:59', '::1'),
(9, 'Configurações actualizadas: tribunal_nome, tribunal_endereco, tribunal_email, prefixo_numeracao, processos_pagina.', 'CONFIGURACAO', 'CONFIGURACAO_ALTERADA', 2, '2026-06-23 02:40:31', '::1'),
(10, 'Configurações actualizadas: tribunal_nome, tribunal_endereco, tribunal_email, prefixo_numeracao, processos_pagina.', 'CONFIGURACAO', 'CONFIGURACAO_ALTERADA', 2, '2026-06-23 02:42:21', '::1'),
(11, 'Configurações actualizadas: tribunal_nome, tribunal_endereco, tribunal_email, prefixo_numeracao, processos_pagina.', 'CONFIGURACAO', 'CONFIGURACAO_ALTERADA', 2, '2026-06-23 02:42:22', '::1'),
(12, 'Configurações actualizadas: tribunal_nome, tribunal_endereco, tribunal_email, prefixo_numeracao, processos_pagina.', 'CONFIGURACAO', 'CONFIGURACAO_ALTERADA', 2, '2026-06-23 02:42:50', '::1'),
(13, 'Utilizador \"m.t\" (Maria Teixeira) criado, perfil Secretario.', 'UTILIZADOR', 'UTILIZADOR_CRIADO', 2, '2026-06-23 03:04:54', '::1'),
(14, 'Configurações actualizadas: sessao_expira_min, max_tentativas_login, bloqueio_min, registo_auditoria.', 'CONFIGURACAO', 'CONFIGURACAO_ALTERADA', 2, '2026-06-23 10:04:12', '::1'),
(15, 'Senha de \"visualizador\" resetada pelo administrador.', 'UTILIZADOR', 'UTILIZADOR_SENHA_RESETADA', 2, '2026-06-23 12:33:39', '::1');

-- --------------------------------------------------------

--
-- Table structure for table `configuracoes`
--

CREATE TABLE `configuracoes` (
  `chave` varchar(60) NOT NULL,
  `valor` text NOT NULL,
  `descricao` varchar(200) DEFAULT NULL,
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `configuracoes`
--

INSERT INTO `configuracoes` (`chave`, `valor`, `descricao`, `atualizado_em`) VALUES
('bloqueio_min', '15', 'Minutos de bloqueio ap├│s exceder tentativas de login', '2026-06-22 14:36:47'),
('max_tentativas_login', '5', 'Tentativas de login antes de bloquear', '2026-06-22 14:36:47'),
('prefixo_numeracao', 'SGD', 'Prefixo dos n├║meros de processo', '2026-06-22 14:36:47'),
('processos_pagina', '13', 'Processos por p├ígina na listagem', '2026-06-23 02:42:50'),
('registo_auditoria', '1', 'Activar registo de auditoria (1=sim, 0=n├úo)', '2026-06-22 14:36:47'),
('sessao_expira_min', '30', 'Minutos at├® expira├º├úo de sess├úo', '2026-06-23 10:04:12'),
('tribunal_email', 'tribunal@supremo.cv', 'Email institucional', '2026-06-22 14:36:47'),
('tribunal_endereco', 'Praia, Santiago, Cabo Verde', 'Endere├ºo do tribunal', '2026-06-22 14:36:47'),
('tribunal_nome', 'Tribunal Supremo de Cabo Verde', 'Nome do tribunal', '2026-06-22 15:58:43'),
('versao_sistema', '1.0.0', 'Vers├úo do sistema', '2026-06-22 14:36:47');

-- --------------------------------------------------------

--
-- Table structure for table `datas_controlo`
--

CREATE TABLE `datas_controlo` (
  `processo_id` int(11) NOT NULL,
  `notificacao_citacao` date DEFAULT NULL,
  `conclusao` date DEFAULT NULL,
  `visto_mp` date DEFAULT NULL,
  `visto_adjunto1` date DEFAULT NULL,
  `visto_adjunto2` date DEFAULT NULL,
  `inscricao_tabela` date DEFAULT NULL,
  `acordao` date DEFAULT NULL,
  `notificacao_acordao` date DEFAULT NULL,
  `conta_custas` date DEFAULT NULL,
  `arquivamento` date DEFAULT NULL,
  `registado_conclusao_por` int(11) DEFAULT NULL,
  `registado_visto_mp_por` int(11) DEFAULT NULL,
  `registado_visto_adj1_por` int(11) DEFAULT NULL,
  `registado_visto_adj2_por` int(11) DEFAULT NULL,
  `registado_tabela_por` int(11) DEFAULT NULL,
  `registado_acordao_por` int(11) DEFAULT NULL,
  `registado_arquivo_por` int(11) DEFAULT NULL,
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `datas_controlo`
--

INSERT INTO `datas_controlo` (`processo_id`, `notificacao_citacao`, `conclusao`, `visto_mp`, `visto_adjunto1`, `visto_adjunto2`, `inscricao_tabela`, `acordao`, `notificacao_acordao`, `conta_custas`, `arquivamento`, `registado_conclusao_por`, `registado_visto_mp_por`, `registado_visto_adj1_por`, `registado_visto_adj2_por`, `registado_tabela_por`, `registado_acordao_por`, `registado_arquivo_por`, `atualizado_em`) VALUES
(2, '2026-05-28', '2026-06-19', NULL, NULL, NULL, '2026-06-15', NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 23:37:37'),
(3, '2026-05-26', '2026-05-27', '2026-05-28', '2026-05-29', NULL, '2026-06-20', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, NULL, NULL, '2026-06-23 02:34:42'),
(4, '2026-05-25', '2026-05-26', '2026-05-27', '2026-05-28', '2026-05-29', '2026-06-05', '2026-06-10', '2026-06-12', '2026-06-15', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 14:43:59'),
(7, NULL, '2026-06-19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 23:38:12'),
(8, NULL, '2026-06-22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 12:27:25'),
(10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 17:05:36'),
(11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 17:26:13'),
(12, NULL, '2026-06-27', '2026-06-26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, NULL, NULL, NULL, NULL, NULL, '2026-06-22 21:26:49'),
(13, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-22 21:31:23'),
(14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 01:07:17'),
(15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:28:55'),
(16, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:32:24'),
(17, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:33:46'),
(18, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:36:30'),
(19, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:37:34'),
(20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:41:35'),
(21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 02:42:12'),
(22, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 03:06:45'),
(23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 03:09:59'),
(24, '2026-06-16', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-23 12:27:07');

-- --------------------------------------------------------

--
-- Table structure for table `departamentos`
--

CREATE TABLE `departamentos` (
  `id` int(11) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `sigla` varchar(10) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departamentos`
--

INSERT INTO `departamentos` (`id`, `nome`, `sigla`, `activo`, `criado_em`) VALUES
(1, 'Secretaria Geral', 'SEC', 1, '2026-06-22 14:36:47'),
(2, 'Tribunal', 'TRB', 1, '2026-06-22 14:36:47'),
(3, 'Recursos Humanos', 'RH', 1, '2026-06-22 14:36:47'),
(4, 'Tecnologias de Informa├º├úo', 'TI', 1, '2026-06-22 14:36:47'),
(5, 'Financeiro', 'FIN', 1, '2026-06-22 14:36:47'),
(6, 'Juridico', 'JUR', 1, '2026-06-22 14:36:47');

-- --------------------------------------------------------

--
-- Table structure for table `especies_processo`
--

CREATE TABLE `especies_processo` (
  `id` int(11) NOT NULL,
  `nome` varchar(60) NOT NULL,
  `descricao` varchar(200) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `ordem` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `especies_processo`
--

INSERT INTO `especies_processo` (`id`, `nome`, `descricao`, `activo`, `ordem`) VALUES
(1, 'Accao', NULL, 1, 1),
(2, 'Recurso', NULL, 1, 2),
(3, 'Incidente', NULL, 1, 3),
(4, 'Providencia Cautelar', NULL, 1, 4),
(5, 'Execucao', NULL, 1, 5),
(6, 'Habeas Corpus', NULL, 1, 6),
(7, 'Mandado de Seguranca', NULL, 1, 7),
(8, 'Peticao', NULL, 1, 8),
(9, 'Reclamacao', NULL, 1, 9),
(10, 'Outro', NULL, 1, 10);

-- --------------------------------------------------------

--
-- Table structure for table `estados_processo`
--

CREATE TABLE `estados_processo` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `label` varchar(40) NOT NULL,
  `cor_css` varchar(20) DEFAULT NULL,
  `ordem` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `estados_processo`
--

INSERT INTO `estados_processo` (`id`, `codigo`, `label`, `cor_css`, `ordem`) VALUES
(1, 'entry', 'Em Entrada', 'b-entry', 1),
(2, 'analysis', 'Em Analise', 'b-analysis', 2),
(3, 'distributed', 'Distribuido', 'b-distributed', 3),
(4, 'concluded', 'Concluido', 'b-concluded', 4),
(5, 'archived', 'Arquivado', 'b-archived', 5);

-- --------------------------------------------------------

--
-- Table structure for table `ficheiros_processo`
--

CREATE TABLE `ficheiros_processo` (
  `id` int(11) NOT NULL,
  `processo_id` int(11) NOT NULL,
  `nome_original` varchar(255) NOT NULL,
  `nome_ficheiro` varchar(255) NOT NULL,
  `tipo_mime` varchar(100) DEFAULT NULL,
  `tamanho_bytes` bigint(20) DEFAULT NULL,
  `caminho` varchar(500) DEFAULT NULL,
  `enviado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `enviado_por` int(11) DEFAULT NULL,
  `eliminado` tinyint(1) NOT NULL DEFAULT 0,
  `eliminado_em` timestamp NULL DEFAULT NULL,
  `eliminado_por` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historico_processo`
--

CREATE TABLE `historico_processo` (
  `id` int(11) NOT NULL,
  `processo_id` int(11) NOT NULL,
  `data_evento` timestamp NOT NULL DEFAULT current_timestamp(),
  `descricao` varchar(500) NOT NULL,
  `tipo_evento` varchar(30) DEFAULT NULL,
  `estado_anterior` varchar(20) DEFAULT NULL,
  `estado_novo` varchar(20) DEFAULT NULL,
  `utilizador_id` int(11) DEFAULT NULL,
  `ip_origem` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `historico_processo`
--

INSERT INTO `historico_processo` (`id`, `processo_id`, `data_evento`, `descricao`, `tipo_evento`, `estado_anterior`, `estado_novo`, `utilizador_id`, `ip_origem`) VALUES
(2, 2, '2026-06-22 14:43:59', 'Processo registado', 'REGISTO', NULL, NULL, 2, NULL),
(3, 3, '2026-06-22 14:43:59', 'Processo registado', 'REGISTO', NULL, NULL, 3, NULL),
(4, 4, '2026-06-22 14:43:59', 'Processo registado', 'REGISTO', NULL, NULL, 3, NULL),
(11, 7, '2026-06-22 16:53:56', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(12, 8, '2026-06-22 16:54:34', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(15, 10, '2026-06-22 17:05:36', 'Processo registado por Maria Santos', 'REGISTO', NULL, NULL, 3, NULL),
(16, 11, '2026-06-22 17:26:13', 'Processo registado por Maria Santos', 'REGISTO', NULL, NULL, 3, NULL),
(17, 12, '2026-06-22 21:21:17', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(18, 12, '2026-06-22 21:26:35', 'Estado alterado: entry -> analysis', 'ESTADO', 'entry', 'analysis', 2, NULL),
(19, 12, '2026-06-22 21:26:35', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(20, 12, '2026-06-22 21:26:49', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(21, 11, '2026-06-22 21:27:12', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(22, 7, '2026-06-22 21:30:35', 'Estado alterado: entry -> distributed', 'ESTADO', 'entry', 'distributed', 2, NULL),
(23, 7, '2026-06-22 21:30:35', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(24, 13, '2026-06-22 21:31:23', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(25, 13, '2026-06-22 21:32:05', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(26, 2, '2026-06-22 23:37:37', 'Conclusao: 2026-06-19 por Administrador', 'DATA', NULL, NULL, 2, NULL),
(27, 7, '2026-06-22 23:38:12', 'Conclusao: 2026-06-19 por Administrador', 'DATA', NULL, NULL, 2, NULL),
(28, 14, '2026-06-23 01:07:17', 'Processo registado por Maria Santos', 'REGISTO', NULL, NULL, 3, NULL),
(29, 15, '2026-06-23 02:28:55', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(30, 16, '2026-06-23 02:32:24', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(31, 17, '2026-06-23 02:33:46', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(32, 3, '2026-06-23 02:34:42', 'Estado alterado: analysis -> archived', 'ESTADO', 'analysis', 'archived', 2, NULL),
(33, 3, '2026-06-23 02:34:42', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(34, 18, '2026-06-23 02:36:30', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(35, 19, '2026-06-23 02:37:34', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(36, 20, '2026-06-23 02:41:35', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(37, 21, '2026-06-23 02:42:12', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(38, 17, '2026-06-23 02:43:25', 'Estado alterado: entry -> archived', 'ESTADO', 'entry', 'archived', 2, NULL),
(39, 17, '2026-06-23 02:43:25', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(40, 22, '2026-06-23 03:06:45', 'Processo registado por Maria Teixeira', 'REGISTO', NULL, NULL, 14, NULL),
(41, 23, '2026-06-23 03:09:59', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(42, 24, '2026-06-23 12:26:41', 'Processo registado por Administrador', 'REGISTO', NULL, NULL, 2, NULL),
(43, 24, '2026-06-23 12:27:07', 'Editado por Administrador', 'EDICAO', NULL, NULL, 2, NULL),
(44, 8, '2026-06-23 12:27:25', 'Conclusao: 2026-06-22 por Administrador', 'DATA', NULL, NULL, 2, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `perfis`
--

CREATE TABLE `perfis` (
  `id` int(11) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `descricao` varchar(100) NOT NULL,
  `pode_criar_utilizadores` tinyint(1) NOT NULL DEFAULT 0,
  `pode_eliminar_processos` tinyint(1) NOT NULL DEFAULT 0,
  `pode_gerir_sistema` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `perfis`
--

INSERT INTO `perfis` (`id`, `codigo`, `descricao`, `pode_criar_utilizadores`, `pode_eliminar_processos`, `pode_gerir_sistema`, `criado_em`) VALUES
(1, 'Administrador', 'Acesso total ao sistema', 1, 1, 1, '2026-06-22 14:36:47'),
(2, 'Magistrado', 'Magistrado / Juiz ÔÇö acesso a processos', 0, 0, 0, '2026-06-22 14:36:47'),
(3, 'Secretario', 'Secretaria ÔÇö registo e gest├úo de processos', 0, 0, 0, '2026-06-22 14:36:47'),
(4, 'Tecnico', 'T├®cnico de apoio ÔÇö consulta e registo', 0, 0, 0, '2026-06-22 14:36:47'),
(5, 'Utilizador', 'Utilizador b├ísico ÔÇö s├│ consulta', 0, 0, 0, '2026-06-22 14:36:47'),
(6, 'Visualizador', 'S¾ visualizaþÒo ù nÒo pode registar, editar nem actualizar processos', 0, 0, 0, '2026-06-22 17:18:43');

-- --------------------------------------------------------

--
-- Table structure for table `processos`
--

CREATE TABLE `processos` (
  `id` int(11) NOT NULL,
  `numero_processo` varchar(20) NOT NULL,
  `numero_processo_externo` varchar(50) DEFAULT NULL,
  `data_registo` timestamp NOT NULL DEFAULT current_timestamp(),
  `especie_id` int(11) NOT NULL,
  `partes` varchar(500) NOT NULL,
  `origem` varchar(200) NOT NULL,
  `distribuicao` varchar(150) DEFAULT NULL,
  `estado_id` int(11) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `registado_por` int(11) NOT NULL,
  `atualizado_por` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `processos`
--

INSERT INTO `processos` (`id`, `numero_processo`, `numero_processo_externo`, `data_registo`, `especie_id`, `partes`, `origem`, `distribuicao`, `estado_id`, `observacoes`, `registado_por`, `atualizado_por`, `criado_em`, `atualizado_em`) VALUES
(2, 'SGD-2026-0001', NULL, '2026-06-22 14:43:59', 2, 'Joao Silva vs Ministerio da Justica', 'Tribunal da Relacao', 'Dr. Joao Ferreira', 2, 'Recurso admitido.', 2, NULL, '2026-06-22 14:43:59', '2026-06-22 14:43:59'),
(3, 'SGD-2026-0002', NULL, '2026-06-22 14:43:59', 1, 'Empresa ABC Lda vs Banco Nacional', 'Tribunal Civel', 'Dr. Joao Ferreira', 5, NULL, 3, 2, '2026-06-22 14:43:59', '2026-06-23 02:34:42'),
(4, 'SGD-2026-0003', NULL, '2026-06-22 14:43:59', 5, 'Maria Andrade vs Pedro Costa', 'Tribunal Administrativo', 'Dr. Joao Ferreira', 4, 'Acordao proferido.', 3, NULL, '2026-06-22 14:43:59', '2026-06-22 14:43:59'),
(7, 'SGD-2026-0004', NULL, '2026-06-22 16:53:56', 1, 'Joao Silva vs Ministerio da Justica', 'Tribunal da Relacao', 'Dr. Joao Ferreira', 3, NULL, 2, 2, '2026-06-22 16:53:56', '2026-06-22 21:30:35'),
(8, 'SGD-2026-0005', NULL, '2026-06-22 16:54:34', 2, 'Mario Silva vs Ministerio da Justica', 'Tribunal', 'Dr. Paulo tavares', 1, NULL, 2, NULL, '2026-06-22 16:54:34', '2026-06-22 16:54:34'),
(10, 'SGD-2026-0006', 'trfgt-sij-2026', '2026-06-22 17:05:36', 5, 'Joao Silva vs Ministerio da Justica', 'Tribunal da Relacao', 'Dr. Paulo tavares', 1, NULL, 3, NULL, '2026-06-22 17:05:36', '2026-06-22 17:05:36'),
(11, 'SGD-2026-0007', '100-sij-2026', '2026-06-22 17:26:13', 1, 'Mario Silva vs Ministerio da Justica', 'Tribunal', 'Dr. Joao Ferreira', 1, NULL, 3, 2, '2026-06-22 17:26:13', '2026-06-22 21:27:12'),
(12, 'SGD-2026-0008', '01-sij-2026', '2026-06-22 21:21:17', 4, 'Joao Silva', 'Policia', 'Dr. Paulo tavares', 2, NULL, 2, 2, '2026-06-22 21:21:17', '2026-06-22 21:26:35'),
(13, 'SGD-2026-0009', '110-sij-2026', '2026-06-22 21:31:23', 7, 'Pedro Cardoso', 'Tribunal tarrafal', 'Avelino Soares', 1, NULL, 2, 2, '2026-06-22 21:31:23', '2026-06-22 21:32:05'),
(14, 'SGD-2026-0010', '123-sij-mnhd', '2026-06-23 01:07:17', 2, 'Zuleica', 'São Vicente', 'Iva', 1, NULL, 3, NULL, '2026-06-23 01:07:17', '2026-06-23 01:07:17'),
(15, 'SGD-2026-0011', '108-sij-2026', '2026-06-23 02:28:55', 6, 'Adilson Semdo', 'Tribunal de Sal', 'Ana Paula Joana', 1, NULL, 2, NULL, '2026-06-23 02:28:55', '2026-06-23 02:28:55'),
(16, 'SGD-2026-0012', '112-sij-2026', '2026-06-23 02:32:24', 8, 'Kyra', 'Maio', 'Ana', 1, NULL, 2, NULL, '2026-06-23 02:32:24', '2026-06-23 02:32:24'),
(17, 'SGD-2026-0013', '102-sij-2026', '2026-06-23 02:33:46', 3, 'Ter', 'Calheta', 'Vem', 5, NULL, 2, 2, '2026-06-23 02:33:46', '2026-06-23 02:43:25'),
(18, 'SGD-2026-0014', '115-sij-2026', '2026-06-23 02:36:30', 7, 'Seba', 'Assomada', 'Terf mais', 1, NULL, 2, NULL, '2026-06-23 02:36:30', '2026-06-23 02:36:30'),
(19, 'SGD-2026-0015', '125-sij-2026', '2026-06-23 02:37:34', 8, 'Paulo Sena', 'Picos', 'Ana teresa', 1, NULL, 2, NULL, '2026-06-23 02:37:34', '2026-06-23 02:37:34'),
(20, 'SGD-2026-0016', '140-sij-2026', '2026-06-23 02:41:35', 9, 'Mario Silva vs Ministerio da Justica', 'Tribunal da Relacao', 'Dr. Paulo tavares', 1, NULL, 2, NULL, '2026-06-23 02:41:35', '2026-06-23 02:41:35'),
(21, 'SGD-2026-0017', '152-sij-2026', '2026-06-23 02:42:12', 9, 'Joao Silva vs Ministerio da Justica', 'Tribunal', 'Avelino Soares', 1, NULL, 2, NULL, '2026-06-23 02:42:12', '2026-06-23 02:42:12'),
(22, 'SGD-2026-0018', '118-sij-2026', '2026-06-23 03:06:45', 5, 'Joao Silva vs Ministerio da Justica', 'Tribunal da Relacao', 'Dr. Joao Ferreira', 1, NULL, 14, NULL, '2026-06-23 03:06:45', '2026-06-23 03:06:45'),
(23, 'SGD-2026-0019', '145-sij-2026', '2026-06-23 03:09:59', 10, 'Joao Silva', 'Policia', 'Ana Paula Joana', 1, NULL, 2, NULL, '2026-06-23 03:09:59', '2026-06-23 03:09:59'),
(24, 'SGD-2026-0020', '1233-sij-mnhd', '2026-06-23 12:26:41', 6, 'Zuleica', 'Sal', 'Iva', 1, NULL, 2, 2, '2026-06-23 12:26:41', '2026-06-23 12:27:07');

--
-- Triggers `processos`
--
DELIMITER $$
CREATE TRIGGER `trg_criar_datas_controlo` AFTER INSERT ON `processos` FOR EACH ROW BEGIN
    INSERT INTO datas_controlo (processo_id) VALUES (NEW.id);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_historico_estado` AFTER UPDATE ON `processos` FOR EACH ROW BEGIN
    DECLARE v_estado_ant VARCHAR(20);
    DECLARE v_estado_nov VARCHAR(20);

    IF OLD.estado_id <> NEW.estado_id THEN
        SELECT codigo INTO v_estado_ant FROM estados_processo WHERE id = OLD.estado_id;
        SELECT codigo INTO v_estado_nov FROM estados_processo WHERE id = NEW.estado_id;

        INSERT INTO historico_processo (processo_id, descricao, tipo_evento, estado_anterior, estado_novo, utilizador_id)
        VALUES (NEW.id,
                CONCAT('Estado alterado: ', v_estado_ant, ' -> ', v_estado_nov),
                'ESTADO', v_estado_ant, v_estado_nov, NEW.atualizado_por);
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_numero_processo` BEFORE INSERT ON `processos` FOR EACH ROW BEGIN
    DECLARE v_ano     INT;
    DECLARE v_proximo INT;
    DECLARE v_prefixo VARCHAR(20);

    IF NEW.numero_processo IS NULL OR NEW.numero_processo = '' THEN
        SET v_ano = YEAR(CURDATE());

        SELECT valor INTO v_prefixo FROM configuracoes WHERE chave = 'prefixo_numeracao' LIMIT 1;
        IF v_prefixo IS NULL OR v_prefixo = '' THEN
            SET v_prefixo = 'SGD';
        END IF;

        SELECT COALESCE(MAX(CAST(RIGHT(numero_processo, 4) AS UNSIGNED)), 0) + 1
          INTO v_proximo
          FROM processos
          WHERE numero_processo LIKE CONCAT(v_prefixo, '-', v_ano, '-%');

        SET NEW.numero_processo = CONCAT(v_prefixo, '-', v_ano, '-', LPAD(v_proximo, 4, '0'));
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `sessoes_utilizador`
--

CREATE TABLE `sessoes_utilizador` (
  `id` int(11) NOT NULL,
  `utilizador_id` int(11) NOT NULL,
  `token` varchar(128) NOT NULL,
  `ip_origem` varchar(45) DEFAULT NULL,
  `user_agent` varchar(300) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `expira_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `terminado_em` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessoes_utilizador`
--

INSERT INTO `sessoes_utilizador` (`id`, `utilizador_id`, `token`, `ip_origem`, `user_agent`, `criado_em`, `expira_em`, `terminado_em`) VALUES
(1, 2, '109a93f26da0958606cd2f5170e48a3f4eb3d2d11dc42aa12cdfb97d9508f9fe', '::1', 'curl/8.12.1', '2026-06-22 14:44:09', '2026-06-22 15:44:09', '2026-06-22 14:44:36'),
(2, 3, '00fb30d32544c6dd57a5a22fc9bd75b46889d288df046d3cbb218d5c1e27013c', '::1', 'curl/8.12.1', '2026-06-22 14:44:47', '2026-06-22 15:44:47', '2026-06-22 16:59:00'),
(3, 3, '0ce7892a4a33075f8a05279f1cdda052290755267f37c4c3def63c6cdf21d32f', '::1', 'curl/8.12.1', '2026-06-22 14:46:06', '2026-06-22 15:46:06', '2026-06-22 16:59:00'),
(4, 3, '18b33bad5a149333412c4d3238a40c1aecf6c94aa8070c01662125e96c46eeff', '::1', 'curl/8.12.1', '2026-06-22 14:46:07', '2026-06-22 15:46:07', '2026-06-22 16:59:00'),
(5, 2, '67cbdfb861c46db51ff24e49b76f114c38ff2d23881d82d57ff64ff0e887c273', '::1', 'curl/8.12.1', '2026-06-22 14:48:07', '2026-06-22 15:48:07', '2026-06-22 16:58:07'),
(6, 2, '8ea24e403ace1d6406dc9e37c0e92b10a7c44af06e7186e95ea934f91da03d23', '::1', 'curl/8.12.1', '2026-06-22 14:52:45', '2026-06-22 15:52:45', '2026-06-22 16:58:07'),
(7, 2, '26e87d70dc0a5e365d085e81b372d7acb7815c7082d2cd9132fa925ad63f0c56', '::1', 'curl/8.12.1', '2026-06-22 15:00:21', '2026-06-22 16:00:21', '2026-06-22 16:58:07'),
(8, 2, 'f3a2cff1f458a56438e8aaa199c8a71e9dcc0d15f42e1777c6709eda656e6a06', '::1', 'curl/8.12.1', '2026-06-22 15:03:27', '2026-06-22 16:03:27', '2026-06-22 16:58:07'),
(9, 2, 'cb188a4b1968653f55df3bca03f41101bf61851de21025d9c8079074c9229cf0', '::1', 'curl/8.12.1', '2026-06-22 15:05:20', '2026-06-22 16:05:20', '2026-06-22 16:58:07'),
(10, 2, '744ae25c028d34d58e08f26e1da76710e6127ce4c534c7b73bfdd426028f26f5', '::1', 'curl/8.12.1', '2026-06-22 15:10:48', '2026-06-22 16:10:48', '2026-06-22 16:58:07'),
(11, 3, '2740f074d7998491f0a4ef63919bfe4b09e66c023ffa5b9113d7abbca357ce0a', '::1', 'curl/8.12.1', '2026-06-22 15:11:05', '2026-06-22 16:11:05', '2026-06-22 16:59:00'),
(12, 2, '512f729c31108f680fa9e2e41724a823aa9dbc8cb544181aec3f868f3543fac5', '::1', 'curl/8.12.1', '2026-06-22 15:58:42', '2026-06-22 16:58:42', '2026-06-22 16:58:07'),
(13, 3, 'b8914552fd3c6041c839b77b15e0a6d71679d707948664c641e0a38264aec9b6', '::1', 'curl/8.12.1', '2026-06-22 15:58:43', '2026-06-22 16:58:43', '2026-06-22 16:59:00'),
(14, 3, '6ef12c3663f4f8640304d8bb7ab27454e138c07e0a1bec5ca41955bd7e6fd69f', '::1', 'curl/8.12.1', '2026-06-22 16:01:36', '2026-06-22 17:01:36', '2026-06-22 16:59:00'),
(15, 2, '476b22d09d2a42d49d63daf0c25f95869c0186553635437ef5f8e5ad601edc25', '::1', 'curl/8.12.1', '2026-06-22 16:01:36', '2026-06-22 17:01:36', '2026-06-22 16:58:07'),
(16, 2, 'dca06b4f40166a969090f25b1162d8c6e3606b72b0715ed9d6494e5c84246f80', '::1', 'curl/8.12.1', '2026-06-22 16:42:05', '2026-06-22 17:42:05', '2026-06-22 16:58:07'),
(17, 3, '2e869a877bfe3644a47c1bd2d8040a5a85a8ef65730ce2c4a080044f7af34d43', '::1', 'curl/8.12.1', '2026-06-22 16:42:56', '2026-06-22 17:42:56', '2026-06-22 16:59:00'),
(18, 3, '5eb30b71ce23ba3c786b8a74e803df4072e890f11456bbe93dbca2f002225100', '::1', 'curl/8.12.1', '2026-06-22 16:43:07', '2026-06-22 17:43:07', '2026-06-22 16:59:00'),
(19, 2, '2e2d1809e955dd641030b8c8d2a47d65c79a165b5869c68226d591bd5abb165e', '::1', 'curl/8.12.1', '2026-06-22 16:43:07', '2026-06-22 17:43:07', '2026-06-22 16:58:07'),
(20, 2, '019e25c9cbb2bdeeb353926246532b155337b19423e87761658d56c297e0640b', '::1', 'curl/8.12.1', '2026-06-22 16:43:17', '2026-06-22 17:43:17', '2026-06-22 16:58:07'),
(21, 2, '7874845f2b18624f3d053cf2202a21f78e82668b57af273cf2c1f470eb72aca1', '::1', 'curl/8.12.1', '2026-06-22 16:43:27', '2026-06-22 17:43:27', '2026-06-22 16:58:07'),
(22, 2, 'c0ac302139076c8d9254c17268ef393e44af91c9b2bf3f8d2196e42cb31fdf58', '::1', 'curl/8.12.1', '2026-06-22 16:43:40', '2026-06-22 17:43:40', '2026-06-22 16:58:07'),
(24, 2, '9b6f8857a42882965ab91cb40d40b441a95fd229d238e019ef202537ea24bc67', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 16:47:33', '2026-06-22 17:47:33', '2026-06-22 16:58:07'),
(25, 3, '0a3b6b20743a7694ebcb68a825e0c76cd6a2e308fa5327df0f91af30eb32af72', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 16:58:14', '2026-06-22 17:58:14', '2026-06-22 16:59:00'),
(26, 3, 'ab6ca35bee7c3fb3b8054ce83652c8697919bf3cfe850654385e9912f624e527', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 16:59:57', '2026-06-22 17:59:57', '2026-06-22 17:00:30'),
(27, 3, '1b3e8824886d66f914a017a4799087bd1a0e477cc8a540cc99641ee2711a4bd2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:01:58', '2026-06-22 18:01:58', '2026-06-22 17:07:36'),
(28, 2, '99d31f5436a990ee66582f2ef8e81bc80f2e5ca8ec958fa81a7e80c2bb2b1a8b', '::1', 'curl/8.12.1', '2026-06-22 17:03:33', '2026-06-22 18:03:33', '2026-06-22 17:18:39'),
(29, 2, '56ccb8e8f7ac7b7f941aae71d2e03ee93eab0faf4da63918394fdd9a09f33d66', '::1', 'curl/8.12.1', '2026-06-22 17:03:55', '2026-06-22 18:03:55', '2026-06-22 17:18:39'),
(30, 2, '422c88d4747f681d5e627d5b1225f8531650f035460a8a3504fff208d4e1ae14', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:07:40', '2026-06-22 18:07:40', '2026-06-22 17:18:39'),
(31, 2, 'ab7b865bb853e86fb72e659e5881d3e9308ce0ee19775c010ad8d5ce6fcdb49b', '::1', 'curl/8.12.1', '2026-06-22 17:08:38', '2026-06-22 18:08:38', '2026-06-22 17:18:39'),
(32, 2, '02e3898710e7a428786af098b0a36b9553f2536bd4912e413c6946adfd7d8732', '::1', 'curl/8.12.1', '2026-06-22 17:11:16', '2026-06-22 18:11:16', '2026-06-22 17:18:39'),
(33, 2, '069c8e563472d451ee1e37ccc00e260b5fbc1944c68ba987e636d8e108e5ceb3', '::1', 'curl/8.12.1', '2026-06-22 17:11:28', '2026-06-22 18:11:28', '2026-06-22 17:18:39'),
(34, 2, '5d14158cca1ee9205e86e59d06fc20cac4e385082471d2ef7c863ccfeb3e013b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:18:48', '2026-06-22 18:18:48', '2026-06-22 17:24:09'),
(35, 8, '38349ad14f833c37d13aea76300d8862e0666a2ab488660f3d62f781e9ed8913', '::1', 'curl/8.12.1', '2026-06-22 17:22:32', '2026-06-22 18:22:32', '2026-06-22 17:25:40'),
(36, 3, '4925d99058aa6c16cd38057b9d3f6bb442de08bb9503d8cb3f63e31a09f6ed3d', '::1', 'curl/8.12.1', '2026-06-22 17:23:05', '2026-06-22 18:23:05', '2026-06-22 17:30:33'),
(37, 2, '1630c468c120373a7a212b39adf858da4428f424d3ffa6115951d623a00f474e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:24:16', '2026-06-22 18:24:16', '2026-06-22 17:25:11'),
(38, 8, 'fba781ceb5cd338682a4371ea564cd885ca5bca897b4c08eaa8e305d8facd923', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:25:26', '2026-06-22 18:25:26', '2026-06-22 17:25:40'),
(39, 3, '11c9edae80d768078a9fed642c64bcd52ecf748daa051364f5073e3f950f573d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:25:47', '2026-06-22 18:25:47', '2026-06-22 17:30:33'),
(40, 2, '50228e293ad6b812dd09f0abb9152df43dba245e1c51639960c08e7fa1d7cce0', '::1', 'curl/8.12.1', '2026-06-22 17:26:49', '2026-06-22 18:26:49', '2026-06-22 17:35:25'),
(41, 2, '8c1ae8e4de0c9098e26ca711833b7b9fe411cb9faf47f2abc9735718a8b28421', '::1', 'curl/8.12.1', '2026-06-22 17:28:01', '2026-06-22 18:28:01', '2026-06-22 17:35:25'),
(42, 2, 'ab08139d685f8f36dab063106c6b1be82188d3f325697f6871fdba66fe8b956c', '::1', 'curl/8.12.1', '2026-06-22 17:30:08', '2026-06-22 18:30:08', '2026-06-22 17:35:25'),
(43, 2, '041c0b9e20b761d09ef95bc3c91d8b4e50edf9a1411ea44ef4ebefe36f253a50', '::1', 'curl/8.12.1', '2026-06-22 17:31:54', '2026-06-22 18:31:54', '2026-06-22 17:35:25'),
(44, 2, 'ac9084f8c2e071a4bff194185d4fad7d8c29392e8d9857c13552e7e1161c09e7', '::1', 'curl/8.12.1', '2026-06-22 17:33:06', '2026-06-22 18:33:06', '2026-06-22 17:35:25'),
(45, 2, '46d347affb6a95e7908b3282799064f205ac39deeb4998e9376ba3766cd10db8', '::1', 'curl/8.12.1', '2026-06-22 17:33:18', '2026-06-22 18:33:18', '2026-06-22 17:35:25'),
(46, 2, '65763d4260302fc411bf564f74c6db76b5d34a92974b0240f0bbf27cccbbce8b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:33:42', '2026-06-22 18:33:42', '2026-06-22 17:35:25'),
(47, 8, '08090bd94a87f128fbe0effae708ad6e860733b47edd78abae56ec8ae0a1807a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:35:32', '2026-06-22 18:35:32', '2026-06-22 17:40:53'),
(48, 2, 'a3c0cbc2458b392f04c1478e38b69573893ea8a04d42f77e2978bb2083c3ec93', '::1', 'curl/8.12.1', '2026-06-22 17:38:55', '2026-06-22 18:38:55', '2026-06-22 17:41:41'),
(49, 3, 'a85bc0d617209d65172cf3fd1ba426fe858aa17d84de07d134d0adc90e2259a7', '::1', 'curl/8.12.1', '2026-06-22 17:38:55', '2026-06-22 18:38:55', '2026-06-22 17:45:59'),
(50, 2, '2e53eb2ecf57b456d15cc9fc45bc8043ef9e1fc62e1fe079ae03a1f73b9ff2d3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:41:01', '2026-06-22 18:41:01', '2026-06-22 17:41:41'),
(51, 3, '8f2fa3be684992f60192ee0092c2c959fcab1224b7825d8c6e204722e5703624', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:41:48', '2026-06-22 18:41:48', '2026-06-22 17:45:59'),
(52, 2, 'e23a9b70df389d1eca2a4d9d802095a9534a18ac9fb5d799952b66e570207a4c', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:46:04', '2026-06-22 18:46:04', '2026-06-22 17:47:11'),
(53, 2, '0d8ffecbfda1a2fde0c456ff26fc54ae81100e08c59048fd4c08083a10a8f433', '::1', 'curl/8.12.1', '2026-06-22 17:46:13', '2026-06-22 18:46:13', '2026-06-22 17:47:11'),
(54, 2, 'b3f6e0e425a695647307927c63f805696075697466682324c74a4835a7ecdea6', '::1', 'curl/8.12.1', '2026-06-22 17:46:23', '2026-06-22 18:46:23', '2026-06-22 17:47:11'),
(55, 2, 'a6b831c5d35a08b1169b3499e149c4e44c9e88cff474644cfabe4a2385660776', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:47:15', '2026-06-22 18:47:15', '2026-06-22 17:48:30'),
(56, 8, '3001472b67b5f1cfd8551add4ef13b7648b6121302dbb0d2aeb78442c3cad951', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:48:38', '2026-06-22 18:48:38', '2026-06-22 17:56:36'),
(57, 2, '4611323732342c47754b31804187fc77208ee49dc06213fd4b5ecc37f813f742', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 17:56:41', '2026-06-22 18:56:41', '2026-06-22 17:56:50'),
(58, 2, 'b61c0f193150083ac28dd3c5dfe3bd1a9112edbe6e125578819e79ac2aa66f85', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 21:12:00', '2026-06-22 22:12:00', '2026-06-22 21:15:35'),
(59, 2, 'f19ad85bb5a80e352498a8e2979ab4d6a26a6124ade7a0c4f5acbdc8ee681b25', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 21:20:19', '2026-06-22 22:20:19', '2026-06-22 21:38:11'),
(60, 2, 'c0cb9d106d0166886572fbfeac7352450fa7d6929549333ad4f97a01e925e6cb', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 21:38:21', '2026-06-22 22:38:21', '2026-06-22 21:45:11'),
(61, 2, '0381e3fa9756b32df7b7a8532381725d759105326ef396a8bd55267727faffde', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 21:54:14', '2026-06-22 22:54:14', '2026-06-22 21:54:56'),
(62, 2, '471a92bbf10bc7e67a8a7c0d59fe2f208febb6ef7afcfbfecb9d3ea33b0d5a0b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 21:55:04', '2026-06-22 22:55:04', '2026-06-22 22:00:32'),
(63, 9, '71f47b16f5a85828a28e51cc9d0fd7cb48b8e42e71dc8ed56899c360bfb5ac00', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:00:38', '2026-06-22 23:00:38', '2026-06-22 22:01:31'),
(64, 2, '5c6ff77fae39d7fa68c8b1b4751f7f7b1f33d63db2357e04595456d30897a422', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:01:36', '2026-06-22 23:01:36', '2026-06-22 22:01:41'),
(65, 9, '0161550a6e46f2dbbfe65025e00f819e53f767522b52a98642c42bc631154e65', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:01:52', '2026-06-22 23:01:52', '2026-06-22 22:02:34'),
(66, 9, '0bd16f0cd2edcb52e4f13b11570995f126c62a2ee1cc4498dc01e8a133d7f2b0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:02:44', '2026-06-22 23:02:44', '2026-06-22 22:04:04'),
(67, 2, 'f01da36766938a8ee8e78dc2af50017e0ae8503e5b74adcd64ab72ce09ddc4c2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:04:27', '2026-06-22 23:04:27', '2026-06-22 22:06:16'),
(68, 11, '7e7ca2af7eca512f95d3ef4b688a0095202618332b22955b761e7d6d027f467f', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:06:46', '2026-06-22 23:06:46', '2026-06-22 22:06:56'),
(69, 11, '470cbdc1b471446e61c41677582d9205e9ecfbd9e9ec5de6ab5c1f0a71c7d8c4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:07:13', '2026-06-22 23:07:13', '2026-06-22 22:11:22'),
(70, 2, '06b853072bb4886ab9ae87af4575b9ce4d5d7d35e8144dc7c1d95552373b606b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:11:36', '2026-06-22 23:11:36', '2026-06-22 22:11:45'),
(71, 2, '242698d12eac416af4753ae55c2ef59f3854e366475a50498fb2726e15648bb9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:14:50', '2026-06-22 23:14:50', '2026-06-22 22:18:19'),
(72, 11, '907de791582d7dfc726f3ef4e01137ccd5c2bd7b03e78c5a10637d943b5769ed', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:18:37', '2026-06-22 23:18:37', '2026-06-22 22:19:03'),
(73, 2, 'cb34d5ca9eda91203d3cc52e4020ea658af19eb42aef44fd8dab569062288648', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:39:30', '2026-06-22 23:39:30', '2026-06-22 22:39:50'),
(74, 3, '1aa7d0b4e6ee081baf295e4ab473e01fd324a96898d102a1878e003c26d2fc1b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:39:57', '2026-06-22 23:39:57', '2026-06-22 22:50:10'),
(75, 2, '866a3f191da79ffdb0b588aadf490ba8c4f7b5269b114248dee4e836a7dc939c', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:55:36', '2026-06-22 23:55:36', '2026-06-22 22:57:38'),
(76, 2, 'c133269288aebf17f05f231e170407d40e8c1bfbf47c78b28223674dfeb41348', '::1', 'curl/8.12.1', '2026-06-22 22:57:18', '2026-06-22 23:57:18', '2026-06-22 22:57:38'),
(77, 2, 'cd0bcc91a1636bc9912a6a1900f6aa236c797581f44d6848d4b3337f1a0e7066', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 22:58:33', '2026-06-22 23:58:33', '2026-06-22 23:20:22'),
(78, 2, '5d96093113f3cdb6fd64848a99d0dba25c42e074ca17e5dd6b524cdee8fd9ee2', '::1', 'curl/8.12.1', '2026-06-22 23:16:38', '2026-06-23 00:16:38', '2026-06-22 23:20:22'),
(79, 2, 'd6dc2d68f1414efceb847a8ce2062cca3bfb4c54fc7fcd1fa6cdcc092273b4e6', '::1', 'curl/8.12.1', '2026-06-22 23:20:39', '2026-06-23 00:20:39', '2026-06-22 23:20:40'),
(80, 2, '9f23f3552a4ca55cd08b5c4259df4b0da702be19ffe53ea39c7d3c8232a6a9ec', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 23:21:37', '2026-06-23 00:21:37', '2026-06-22 23:22:21'),
(81, 2, 'e86ec79e77d1052d270885e1169b54b85122dc76ce402d603151bc89dfbfda5d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-22 23:22:29', '2026-06-23 00:22:29', '2026-06-22 23:43:19'),
(82, 2, '516d98382c482a27aef38daa1c0debd4c18beb97d3879f35e02073c1327c8c69', '::1', 'curl/8.12.1', '2026-06-22 23:43:18', '2026-06-23 00:43:18', '2026-06-22 23:43:19'),
(83, 2, '93dd98fa1a57c8f83280d5bc3c05754b651c6603842c9c53b4067629ec50dcac', '::1', 'curl/8.12.1', '2026-06-22 23:50:29', '2026-06-23 00:50:29', '2026-06-22 23:50:30'),
(84, 2, 'd1e2f75fe291cebd7a3e62a44d8cf6e16e9eeb77e60c359658571098f3788ac5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-22 23:53:30', '2026-06-23 00:53:30', '2026-06-23 00:25:15'),
(85, 2, '8815d91a0030bdce8675443bb5e2dc602c9f95c52dccad5c5bd556382d050e0d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:03:22', '2026-06-23 01:03:22', '2026-06-23 00:25:15'),
(86, 2, '6f189b36fc684a9168fba22f81c915ace2c1f7ac8c3fe2d01810340811072ece', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:12:50', '2026-06-23 01:12:50', '2026-06-23 00:25:15'),
(87, 2, '6fc0bb062a2f3c23afbb07a6310fb5d964c977eae1b989a98c524bc56798e258', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:20:37', '2026-06-23 01:20:37', '2026-06-23 00:25:15'),
(88, 2, '5f198e75fe716514ab06e9edb9567d2326481efa50a2e3c94bdcb9ca7863d277', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 00:24:58', '2026-06-23 01:24:58', '2026-06-23 00:25:15'),
(89, 2, '832a5b5968679e1e07690c0404b8920cf4db0ddae78e7b0eb1760a6edc1f0747', '::1', 'curl/8.12.1', '2026-06-23 00:25:15', '2026-06-23 01:25:15', '2026-06-23 00:25:15'),
(90, 2, '105426b601ce7cfcb730d6d12e0ced4e2e897416f709825ee8bc45db5c4957f3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:31:46', '2026-06-23 01:31:46', '2026-06-23 00:38:59'),
(91, 2, '5ebb0a92231c5745cc4c1c416a258f034560d4663c22c605828bb180902230d9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:34:48', '2026-06-23 01:34:48', '2026-06-23 00:38:59'),
(92, 2, '7685278172e719b45e1fabf4a144bc2c5f4bb644fb1a363c5fbe03a174da61da', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 00:39:05', '2026-06-23 01:39:05', '2026-06-23 00:39:12'),
(93, 2, 'b09ad7b2df6700f84ebf0e13d297ada298cc5464138853fdf9a2074738693c21', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 00:39:19', '2026-06-23 01:39:19', '2026-06-23 00:49:30'),
(94, 2, 'e826672b4685f82a46efeed3a3b52127d96490b8d43695afcfd0d065d8aa88a4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 00:51:18', '2026-06-23 01:51:18', '2026-06-23 01:06:26'),
(95, 2, '37864812fc8e9cc6d2d82d1525af2a103d94d34a2e3a12eaa3faba02c26623f5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 00:59:37', '2026-06-23 01:59:37', '2026-06-23 01:06:26'),
(96, 3, '13fa313cf2033271f672c1ec7b34870a85a61072b414b7c50f7bae554b635837', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:06:37', '2026-06-23 02:06:37', '2026-06-23 01:07:34'),
(97, 2, '532c9b1e9e1adf1758d9688e278ebc0987a6c14ccef2778fc92ac26b09d1b977', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:09:06', '2026-06-23 02:09:06', '2026-06-23 01:10:42'),
(98, 2, 'a0bd94e1ccd6d9cfe4a3e5d62d2bb9a8e6d5b6e77eddcac921eb8fea55cb7151', '::1', 'curl/8.12.1', '2026-06-23 01:10:41', '2026-06-23 02:10:41', '2026-06-23 01:10:42'),
(99, 2, 'c5e16a356c9e49301b31d70b8357baf9a6c673482b6a66ffab2989eefd2ca98d', '::1', 'curl/8.12.1', '2026-06-23 01:11:32', '2026-06-23 02:11:32', '2026-06-23 01:11:32'),
(100, 2, 'bcb673a23be13abebcfdc9a24e68d135ae3b5df68e9489c7bd99b404c7b675da', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:12:37', '2026-06-23 02:12:37', '2026-06-23 01:33:17'),
(101, 2, 'eee91b8f204572b4689d3e43e55b7a87e93af934b4e0bc878abb2f2baec0689a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:25:38', '2026-06-23 02:25:38', '2026-06-23 01:33:17'),
(102, 2, '24f2d61a2ed942997bce35c3fcaf43cbdf67c2442c961dd5fcd78f989e0a67bc', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:27:27', '2026-06-23 02:27:27', '2026-06-23 01:33:17'),
(103, 2, 'eaef5aefc174df57e0196fc339ee9d7d46fd6ba49ff5b9cbf16857d68730c0b7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 01:33:32', '2026-06-23 02:33:32', '2026-06-23 01:33:37'),
(104, 2, 'c1c5b9371cafa1405e38657e0a17b98a318285401fe8fc5c09160adbd1ce6a91', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 01:33:54', '2026-06-23 02:33:54', '2026-06-23 01:34:25'),
(105, 2, '7bb815a76f72f6c20e14d26db6112b5e2f0378a1ec9ecf55a366d6b33e94832e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 01:37:22', '2026-06-23 02:37:22', '2026-06-23 01:45:26'),
(106, 2, '0dc5c06befe2c271dce0b815cfdbb291348e72146283313e02b4f8ba544091b7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:46:00', '2026-06-23 02:46:00', '2026-06-23 02:11:51'),
(107, 2, '99db2918ae01c5c6ffb4de37479308f0b6a1d5a1e9ab1162dfba6dee424591ff', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 01:46:04', '2026-06-23 02:46:04', '2026-06-23 02:11:51'),
(108, 2, 'e33a4cbe950cb581b64a4713c46de99255e9cd3f237d5388e7557dee522796a0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:48:09', '2026-06-23 02:48:09', '2026-06-23 02:11:51'),
(109, 2, '706db050c5ef694e3e74d8f989aafe165fccb384cde3ea7f6a160bf94d0a727b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 01:53:30', '2026-06-23 02:53:30', '2026-06-23 02:11:51'),
(110, 2, '06e086e36e21484837430838ea5f847acf9a04bdec62c9e6034e6c4854e6b505', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:06:50', '2026-06-23 03:06:50', '2026-06-23 02:11:51'),
(111, 2, '6da48e7412adba20224a74cb0a8be17493665e7be720ac1cc723c34b30df328b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 02:12:16', '2026-06-23 03:12:16', '2026-06-23 02:27:58'),
(112, 2, '2225506e49cf2b78d1fa2824068a11fc68b279204d84d59ba51580988c2a574b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:18:56', '2026-06-23 03:18:56', '2026-06-23 02:27:58'),
(113, 2, 'c799d05721a48ecd5c7194a33d0c192eccb608c0cec36483be9329f2533d1318', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:20:36', '2026-06-23 03:20:36', '2026-06-23 02:27:58'),
(114, 2, 'b3ea6bfbe7ec2493b0e6b56bb383a9faba20d2ad76d51e021c65d3167f05d031', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 02:28:11', '2026-06-23 03:28:11', '2026-06-23 02:44:05'),
(115, 2, '74d5dd8f4a207c2a65f82a12874e1c81f285c1372e1998ec93ed731d3766298e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:30:40', '2026-06-23 03:30:40', '2026-06-23 02:44:05'),
(116, 2, '4f7e10a6bf01daa034b3076467b831c1503be3f6d625025eee374c1539981e87', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:38:43', '2026-06-23 03:38:43', '2026-06-23 02:44:05'),
(117, 2, 'a8c70d7ab662af8b675482cb48e301f1c857d1d9bd32f1e5f5569f0b7109f88e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:42:43', '2026-06-23 03:42:43', '2026-06-23 02:44:05'),
(118, 3, '1ddfe1191e5d4580c5db172e40439594da69129b5cefef498e6caea1154b7e9e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 02:44:13', '2026-06-23 03:44:13', '2026-06-23 03:03:34'),
(119, 2, 'aa2df03026815bfa536cb32013c9c8994dec21506258dee1caa4f83597dfb45a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 02:52:56', '2026-06-23 03:52:56', '2026-06-23 03:05:05'),
(120, 2, '05811f0d6a9d5d7bc9eec9fbee62ecfcd4c4adfeedc7f76b813da1a32cf4f140', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 03:03:45', '2026-06-23 04:03:45', '2026-06-23 03:05:05'),
(121, 2, 'ae1a064a6f4079ef540856bcab7377a424c546ce4442d16daedc493bf95c548a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 03:04:11', '2026-06-23 04:04:11', '2026-06-23 03:05:05'),
(122, 14, 'ff5502f0ca121a92b686605afb0bf74b2b89e26c151460249dd870ed6a5112ea', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 03:05:21', '2026-06-23 04:05:21', '2026-06-23 03:07:47'),
(123, 2, 'c8f05819889130b87e43fef34158aefc1c011ace06fc5d6ace06dfe0f838ef62', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 03:07:53', '2026-06-23 04:07:53', '2026-06-23 12:30:12'),
(124, 2, 'f8ac0e007154cadeb4874565f479ef223b7e3356205bee0a528243dcb92a68bb', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 09:42:31', '2026-06-23 10:42:31', '2026-06-23 12:30:12'),
(125, 2, '7e0c65850fad1e682585fa593bbdefc812977560c41c218e12cd78fe442d0b6a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-23 11:25:04', '2026-06-23 11:55:04', '2026-06-23 12:30:12'),
(126, 2, 'c8c8927a660a753971a018d4bd598ce74480418b167dc4fc2df7e21072bf1587', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:25:16', '2026-06-23 12:55:16', '2026-06-23 12:30:12'),
(127, 11, '708603e9508395acc8827b3cbe390cb78c136fb4ed16a5db71cc2b0f58b870ae', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:30:21', '2026-06-23 13:00:21', '2026-06-23 12:31:00'),
(128, 2, '31f9d834e4a91f70bd9be039a8807c40664386cd574c1f74e073113f9cb3af27', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:31:09', '2026-06-23 13:01:09', '2026-06-23 12:31:50'),
(129, 2, '981214194df342ebff37725c6360dacc22d0d220bf3879ab3aa2eb41ad232c52', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:32:02', '2026-06-23 13:02:02', '2026-06-23 12:32:15'),
(130, 3, '4033585d970dffdd1100d36dbe3743ff21ce334a0c4965384a996714f59850e0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:32:22', '2026-06-23 13:02:22', '2026-06-23 12:33:05'),
(131, 2, '08486689e966a803c115552f9de88501a33c5c5aa838a4ea158fd76c6a100b78', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:33:11', '2026-06-23 13:03:11', '2026-06-23 12:34:16'),
(132, 8, '989d1bc05f7fe77a158597d467ad3ff2c691003f379c640c7d4094146c466f4f', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', '2026-06-23 12:34:45', '2026-06-23 13:04:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `utilizadores`
--

CREATE TABLE `utilizadores` (
  `id` int(11) NOT NULL,
  `username` varchar(40) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `nome_completo` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `perfil_id` int(11) NOT NULL,
  `departamento_id` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `ultimo_acesso` timestamp NULL DEFAULT NULL,
  `tentativas_falha` smallint(6) NOT NULL DEFAULT 0,
  `bloqueado_ate` timestamp NULL DEFAULT NULL,
  `obrigar_troca_senha` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `criado_por` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `utilizadores`
--

INSERT INTO `utilizadores` (`id`, `username`, `senha_hash`, `nome_completo`, `email`, `telefone`, `perfil_id`, `departamento_id`, `activo`, `ultimo_acesso`, `tentativas_falha`, `bloqueado_ate`, `obrigar_troca_senha`, `criado_em`, `atualizado_em`, `criado_por`) VALUES
(2, 'admin', '$2y$10$xpMHuf/MEQNKde18XYt9AOM6NZwZGm.BWP84S1MtMOTOOIYAIZ1Fe', 'Administrador', 'admin@supremo.cv', NULL, 1, 1, 1, '2026-06-23 12:33:11', 0, NULL, 0, '2026-06-22 14:43:59', '2026-06-23 12:33:11', NULL),
(3, 'secretaria', '$2y$10$hk55pqVKDv0FZsNJMcmm2.GocwMfHIKBH5NjcUpg1zdT3xWhQBII.', 'Maria Santos', 'msantos@supremo.cv', NULL, 3, 1, 1, '2026-06-23 12:32:22', 0, NULL, 0, '2026-06-22 14:43:59', '2026-06-23 12:32:22', NULL),
(4, 'juiz1', '$2y$10$T7wCN2r1xdcQyh6KKQq0f.kIFEkxMkvp.AF5yfRW5gxM6e1AdHJv.', 'Dr. Joao Ferreira', 'jferreira@supremo.cv', NULL, 2, 2, 1, NULL, 0, NULL, 0, '2026-06-22 14:43:59', '2026-06-22 14:43:59', NULL),
(5, 'tecnico', '$2y$10$RLHaQG8.Gm07rNoh.fFzaOfg25XEbaMWslP3EM501DEHEacF3So1.', 'Ana Costa', 'acosta@supremo.cv', NULL, 4, 1, 0, NULL, 0, NULL, 1, '2026-06-22 14:43:59', '2026-06-22 23:23:59', NULL),
(8, 'visualizador', '$2y$10$.406QFyG0wuHBVzoKuAXZeXQn/6Blt7HV0oUCVmfJBXy4s/ijsvqW', 'Carlos Pereira', 'cpereira@supremo.cv', NULL, 6, 1, 1, '2026-06-23 12:34:45', 0, NULL, 0, '2026-06-22 17:21:59', '2026-06-23 12:35:02', NULL),
(9, 'h.p', '$2y$10$gadoHnbWxy5BGho5xO8hAOXievDzbOD3IyX3XiW10pnalyUpL5/k.', 'Hamilton Pina', NULL, NULL, 1, 2, 1, '2026-06-22 22:02:44', 0, NULL, 0, '2026-06-22 21:14:40', '2026-06-22 22:02:44', 2),
(11, 'o.n', '$2y$10$PxE7UKAWjyitc6I0bazK1OyPyUFTGgjpENq7NfvXCZSFstpQt19KG', 'Osvanildo Nascimento', NULL, NULL, 1, 1, 1, '2026-06-23 12:30:21', 0, NULL, 1, '2026-06-22 22:06:09', '2026-06-23 12:30:21', 2),
(14, 'm.t', '$2y$10$yq1jxd04IaBLuiAXZO5ZrOAiblAYfSh/akK3pgyOLl9ih.BMlhQXi', 'Maria Teixeira', NULL, NULL, 3, 1, 1, '2026-06-23 03:05:21', 0, NULL, 0, '2026-06-23 03:04:54', '2026-06-23 03:06:16', 2);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_auditoria_recente`
-- (See below for the actual view)
--
CREATE TABLE `v_auditoria_recente` (
`data_evento` timestamp
,`numero_processo` varchar(20)
,`descricao` varchar(500)
,`tipo_evento` varchar(30)
,`estado_anterior` varchar(20)
,`estado_novo` varchar(20)
,`utilizador` varchar(100)
,`ip_origem` varchar(45)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_distribuicao_especie`
-- (See below for the actual view)
--
CREATE TABLE `v_distribuicao_especie` (
`id` int(11)
,`especie` varchar(60)
,`ordem` smallint(6)
,`total` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pendentes_acordao`
-- (See below for the actual view)
--
CREATE TABLE `v_pendentes_acordao` (
`id` int(11)
,`numero_processo` varchar(20)
,`especie` varchar(60)
,`partes` varchar(500)
,`distribuicao` varchar(150)
,`inscricao_tabela` varchar(10)
,`acordao` varchar(10)
,`estado` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pendentes_conclusao`
-- (See below for the actual view)
--
CREATE TABLE `v_pendentes_conclusao` (
`id` int(11)
,`numero_processo` varchar(20)
,`data_registo` timestamp
,`especie` varchar(60)
,`partes` varchar(500)
,`distribuicao` varchar(150)
,`origem` varchar(200)
,`estado` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pendentes_tabela`
-- (See below for the actual view)
--
CREATE TABLE `v_pendentes_tabela` (
`id` int(11)
,`numero_processo` varchar(20)
,`especie` varchar(60)
,`partes` varchar(500)
,`distribuicao` varchar(150)
,`visto_mp` varchar(10)
,`inscricao_tabela` varchar(10)
,`estado` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pendentes_vistos`
-- (See below for the actual view)
--
CREATE TABLE `v_pendentes_vistos` (
`id` int(11)
,`numero_processo` varchar(20)
,`especie` varchar(60)
,`partes` varchar(500)
,`distribuicao` varchar(150)
,`conclusao` varchar(10)
,`visto_mp` varchar(10)
,`visto_adj1` varchar(10)
,`visto_adj2` varchar(10)
,`status_mp` varchar(8)
,`status_adj1` varchar(8)
,`status_adj2` varchar(8)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_processos_completos`
-- (See below for the actual view)
--
CREATE TABLE `v_processos_completos` (
`id` int(11)
,`numero_processo` varchar(20)
,`numero_processo_externo` varchar(50)
,`data_registo` varchar(21)
,`especie` varchar(60)
,`partes` varchar(500)
,`distribuicao` varchar(150)
,`origem` varchar(200)
,`estado` varchar(40)
,`estado_codigo` varchar(20)
,`estado_cor` varchar(20)
,`observacoes` text
,`notificacao_citacao` varchar(10)
,`conclusao` varchar(10)
,`visto_mp` varchar(10)
,`visto_adjunto1` varchar(10)
,`visto_adjunto2` varchar(10)
,`inscricao_tabela` varchar(10)
,`acordao` varchar(10)
,`notificacao_acordao` varchar(10)
,`conta_custas` varchar(10)
,`arquivamento` varchar(10)
,`registado_por` varchar(100)
,`atualizado_por` varchar(100)
,`criado_em` timestamp
,`atualizado_em` timestamp
,`total_ficheiros` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_relatorio_geral`
-- (See below for the actual view)
--
CREATE TABLE `v_relatorio_geral` (
`codigo` varchar(20)
,`label` varchar(40)
,`cor_css` varchar(20)
,`ordem` smallint(6)
,`total` bigint(21)
);

-- --------------------------------------------------------

--
-- Structure for view `v_auditoria_recente`
--
DROP TABLE IF EXISTS `v_auditoria_recente`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_auditoria_recente`  AS SELECT `hp`.`data_evento` AS `data_evento`, `p`.`numero_processo` AS `numero_processo`, `hp`.`descricao` AS `descricao`, `hp`.`tipo_evento` AS `tipo_evento`, `hp`.`estado_anterior` AS `estado_anterior`, `hp`.`estado_novo` AS `estado_novo`, `u`.`nome_completo` AS `utilizador`, `hp`.`ip_origem` AS `ip_origem` FROM ((`historico_processo` `hp` join `processos` `p` on(`p`.`id` = `hp`.`processo_id`)) left join `utilizadores` `u` on(`u`.`id` = `hp`.`utilizador_id`)) ORDER BY `hp`.`data_evento` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `v_distribuicao_especie`
--
DROP TABLE IF EXISTS `v_distribuicao_especie`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_distribuicao_especie`  AS SELECT `ep`.`id` AS `id`, `ep`.`nome` AS `especie`, `ep`.`ordem` AS `ordem`, count(`p`.`id`) AS `total` FROM (`especies_processo` `ep` left join `processos` `p` on(`p`.`especie_id` = `ep`.`id`)) GROUP BY `ep`.`id`, `ep`.`nome`, `ep`.`ordem` ORDER BY `ep`.`ordem` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_pendentes_acordao`
--
DROP TABLE IF EXISTS `v_pendentes_acordao`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pendentes_acordao`  AS SELECT `p`.`id` AS `id`, `p`.`numero_processo` AS `numero_processo`, `ep`.`nome` AS `especie`, `p`.`partes` AS `partes`, `p`.`distribuicao` AS `distribuicao`, date_format(`dc`.`inscricao_tabela`,'%d/%m/%Y') AS `inscricao_tabela`, date_format(`dc`.`acordao`,'%d/%m/%Y') AS `acordao`, `est`.`label` AS `estado` FROM (((`processos` `p` join `especies_processo` `ep` on(`ep`.`id` = `p`.`especie_id`)) join `estados_processo` `est` on(`est`.`id` = `p`.`estado_id`)) join `datas_controlo` `dc` on(`dc`.`processo_id` = `p`.`id`)) WHERE `dc`.`inscricao_tabela` is not null AND `dc`.`acordao` is null AND `est`.`codigo` <> 'archived' ORDER BY `dc`.`inscricao_tabela` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_pendentes_conclusao`
--
DROP TABLE IF EXISTS `v_pendentes_conclusao`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pendentes_conclusao`  AS SELECT `p`.`id` AS `id`, `p`.`numero_processo` AS `numero_processo`, `p`.`data_registo` AS `data_registo`, `ep`.`nome` AS `especie`, `p`.`partes` AS `partes`, `p`.`distribuicao` AS `distribuicao`, `p`.`origem` AS `origem`, `est`.`label` AS `estado` FROM (((`processos` `p` join `especies_processo` `ep` on(`ep`.`id` = `p`.`especie_id`)) join `estados_processo` `est` on(`est`.`id` = `p`.`estado_id`)) left join `datas_controlo` `dc` on(`dc`.`processo_id` = `p`.`id`)) WHERE `dc`.`conclusao` is null AND `est`.`codigo` <> 'archived' ORDER BY `p`.`data_registo` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_pendentes_tabela`
--
DROP TABLE IF EXISTS `v_pendentes_tabela`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pendentes_tabela`  AS SELECT `p`.`id` AS `id`, `p`.`numero_processo` AS `numero_processo`, `ep`.`nome` AS `especie`, `p`.`partes` AS `partes`, `p`.`distribuicao` AS `distribuicao`, date_format(`dc`.`visto_mp`,'%d/%m/%Y') AS `visto_mp`, date_format(`dc`.`inscricao_tabela`,'%d/%m/%Y') AS `inscricao_tabela`, `est`.`label` AS `estado` FROM (((`processos` `p` join `especies_processo` `ep` on(`ep`.`id` = `p`.`especie_id`)) join `estados_processo` `est` on(`est`.`id` = `p`.`estado_id`)) join `datas_controlo` `dc` on(`dc`.`processo_id` = `p`.`id`)) WHERE `dc`.`visto_mp` is not null AND `dc`.`inscricao_tabela` is null AND `est`.`codigo` <> 'archived' ORDER BY `dc`.`visto_mp` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_pendentes_vistos`
--
DROP TABLE IF EXISTS `v_pendentes_vistos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pendentes_vistos`  AS SELECT `p`.`id` AS `id`, `p`.`numero_processo` AS `numero_processo`, `ep`.`nome` AS `especie`, `p`.`partes` AS `partes`, `p`.`distribuicao` AS `distribuicao`, date_format(`dc`.`conclusao`,'%d/%m/%Y') AS `conclusao`, date_format(`dc`.`visto_mp`,'%d/%m/%Y') AS `visto_mp`, date_format(`dc`.`visto_adjunto1`,'%d/%m/%Y') AS `visto_adj1`, date_format(`dc`.`visto_adjunto2`,'%d/%m/%Y') AS `visto_adj2`, CASE WHEN `dc`.`visto_mp` is null THEN 'Pendente' ELSE 'OK' END AS `status_mp`, CASE WHEN `dc`.`visto_adjunto1` is null THEN 'Pendente' ELSE 'OK' END AS `status_adj1`, CASE WHEN `dc`.`visto_adjunto2` is null THEN 'Pendente' ELSE 'OK' END AS `status_adj2` FROM (((`processos` `p` join `especies_processo` `ep` on(`ep`.`id` = `p`.`especie_id`)) join `estados_processo` `est` on(`est`.`id` = `p`.`estado_id`)) join `datas_controlo` `dc` on(`dc`.`processo_id` = `p`.`id`)) WHERE `dc`.`conclusao` is not null AND (`dc`.`visto_mp` is null OR `dc`.`visto_adjunto1` is null OR `dc`.`visto_adjunto2` is null) AND `est`.`codigo` <> 'archived' ORDER BY `dc`.`conclusao` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_processos_completos`
--
DROP TABLE IF EXISTS `v_processos_completos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_processos_completos`  AS SELECT `p`.`id` AS `id`, `p`.`numero_processo` AS `numero_processo`, `p`.`numero_processo_externo` AS `numero_processo_externo`, date_format(`p`.`data_registo`,'%d/%m/%Y %H:%i') AS `data_registo`, `ep`.`nome` AS `especie`, `p`.`partes` AS `partes`, `p`.`distribuicao` AS `distribuicao`, `p`.`origem` AS `origem`, `est`.`label` AS `estado`, `est`.`codigo` AS `estado_codigo`, `est`.`cor_css` AS `estado_cor`, `p`.`observacoes` AS `observacoes`, date_format(`dc`.`notificacao_citacao`,'%d/%m/%Y') AS `notificacao_citacao`, date_format(`dc`.`conclusao`,'%d/%m/%Y') AS `conclusao`, date_format(`dc`.`visto_mp`,'%d/%m/%Y') AS `visto_mp`, date_format(`dc`.`visto_adjunto1`,'%d/%m/%Y') AS `visto_adjunto1`, date_format(`dc`.`visto_adjunto2`,'%d/%m/%Y') AS `visto_adjunto2`, date_format(`dc`.`inscricao_tabela`,'%d/%m/%Y') AS `inscricao_tabela`, date_format(`dc`.`acordao`,'%d/%m/%Y') AS `acordao`, date_format(`dc`.`notificacao_acordao`,'%d/%m/%Y') AS `notificacao_acordao`, date_format(`dc`.`conta_custas`,'%d/%m/%Y') AS `conta_custas`, date_format(`dc`.`arquivamento`,'%d/%m/%Y') AS `arquivamento`, `u_reg`.`nome_completo` AS `registado_por`, `u_atu`.`nome_completo` AS `atualizado_por`, `p`.`criado_em` AS `criado_em`, `p`.`atualizado_em` AS `atualizado_em`, (select count(0) from `ficheiros_processo` `f` where `f`.`processo_id` = `p`.`id` and `f`.`eliminado` = 0) AS `total_ficheiros` FROM (((((`processos` `p` left join `especies_processo` `ep` on(`ep`.`id` = `p`.`especie_id`)) left join `estados_processo` `est` on(`est`.`id` = `p`.`estado_id`)) left join `datas_controlo` `dc` on(`dc`.`processo_id` = `p`.`id`)) left join `utilizadores` `u_reg` on(`u_reg`.`id` = `p`.`registado_por`)) left join `utilizadores` `u_atu` on(`u_atu`.`id` = `p`.`atualizado_por`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_relatorio_geral`
--
DROP TABLE IF EXISTS `v_relatorio_geral`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_relatorio_geral`  AS SELECT `est`.`codigo` AS `codigo`, `est`.`label` AS `label`, `est`.`cor_css` AS `cor_css`, `est`.`ordem` AS `ordem`, count(`p`.`id`) AS `total` FROM (`estados_processo` `est` left join `processos` `p` on(`p`.`estado_id` = `est`.`id`)) GROUP BY `est`.`id`, `est`.`codigo`, `est`.`label`, `est`.`cor_css`, `est`.`ordem` ORDER BY `est`.`ordem` ASC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auditoria_sistema`
--
ALTER TABLE `auditoria_sistema`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_aud_criado_por` (`criado_por`),
  ADD KEY `idx_aud_sistema_data` (`criado_em`),
  ADD KEY `idx_aud_sistema_tipo` (`tipo_evento`);

--
-- Indexes for table `configuracoes`
--
ALTER TABLE `configuracoes`
  ADD PRIMARY KEY (`chave`);

--
-- Indexes for table `datas_controlo`
--
ALTER TABLE `datas_controlo`
  ADD PRIMARY KEY (`processo_id`),
  ADD KEY `fk_dc_conc_por` (`registado_conclusao_por`),
  ADD KEY `fk_dc_mp_por` (`registado_visto_mp_por`),
  ADD KEY `fk_dc_adj1_por` (`registado_visto_adj1_por`),
  ADD KEY `fk_dc_adj2_por` (`registado_visto_adj2_por`),
  ADD KEY `fk_dc_tab_por` (`registado_tabela_por`),
  ADD KEY `fk_dc_ac_por` (`registado_acordao_por`),
  ADD KEY `fk_dc_arch_por` (`registado_arquivo_por`),
  ADD KEY `idx_dc_conclusao` (`conclusao`),
  ADD KEY `idx_dc_visto_mp` (`visto_mp`),
  ADD KEY `idx_dc_tabela` (`inscricao_tabela`),
  ADD KEY `idx_dc_acordao` (`acordao`);

--
-- Indexes for table `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indexes for table `especies_processo`
--
ALTER TABLE `especies_processo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indexes for table `estados_processo`
--
ALTER TABLE `estados_processo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indexes for table `ficheiros_processo`
--
ALTER TABLE `ficheiros_processo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_fich_enviado_por` (`enviado_por`),
  ADD KEY `fk_fich_elim_por` (`eliminado_por`),
  ADD KEY `idx_fich_processo` (`processo_id`,`eliminado`);

--
-- Indexes for table `historico_processo`
--
ALTER TABLE `historico_processo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_hist_e_ant` (`estado_anterior`),
  ADD KEY `fk_hist_e_nov` (`estado_novo`),
  ADD KEY `fk_hist_util` (`utilizador_id`),
  ADD KEY `idx_hist_processo` (`processo_id`,`data_evento`),
  ADD KEY `idx_hist_tipo` (`tipo_evento`);

--
-- Indexes for table `perfis`
--
ALTER TABLE `perfis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indexes for table `processos`
--
ALTER TABLE `processos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_processo` (`numero_processo`),
  ADD KEY `fk_proc_reg_por` (`registado_por`),
  ADD KEY `fk_proc_atu_por` (`atualizado_por`),
  ADD KEY `idx_processos_numero` (`numero_processo`),
  ADD KEY `idx_processos_estado` (`estado_id`),
  ADD KEY `idx_processos_especie` (`especie_id`),
  ADD KEY `idx_processos_data` (`data_registo`),
  ADD KEY `idx_processos_origem` (`origem`),
  ADD KEY `idx_processos_distribuido` (`distribuicao`),
  ADD KEY `idx_processos_numero_externo` (`numero_processo_externo`);
ALTER TABLE `processos` ADD FULLTEXT KEY `idx_processos_partes_ft` (`partes`);

--
-- Indexes for table `sessoes_utilizador`
--
ALTER TABLE `sessoes_utilizador`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `fk_sessao_util` (`utilizador_id`),
  ADD KEY `idx_sessoes_expira` (`expira_em`),
  ADD KEY `idx_sessoes_token` (`token`);

--
-- Indexes for table `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_util_perfil` (`perfil_id`),
  ADD KEY `fk_util_depto` (`departamento_id`),
  ADD KEY `fk_util_criado_por` (`criado_por`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auditoria_sistema`
--
ALTER TABLE `auditoria_sistema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `departamentos`
--
ALTER TABLE `departamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `especies_processo`
--
ALTER TABLE `especies_processo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `estados_processo`
--
ALTER TABLE `estados_processo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ficheiros_processo`
--
ALTER TABLE `ficheiros_processo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historico_processo`
--
ALTER TABLE `historico_processo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `perfis`
--
ALTER TABLE `perfis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `processos`
--
ALTER TABLE `processos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `sessoes_utilizador`
--
ALTER TABLE `sessoes_utilizador`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;

--
-- AUTO_INCREMENT for table `utilizadores`
--
ALTER TABLE `utilizadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auditoria_sistema`
--
ALTER TABLE `auditoria_sistema`
  ADD CONSTRAINT `fk_aud_criado_por` FOREIGN KEY (`criado_por`) REFERENCES `utilizadores` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `datas_controlo`
--
ALTER TABLE `datas_controlo`
  ADD CONSTRAINT `fk_dc_ac_por` FOREIGN KEY (`registado_acordao_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_adj1_por` FOREIGN KEY (`registado_visto_adj1_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_adj2_por` FOREIGN KEY (`registado_visto_adj2_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_arch_por` FOREIGN KEY (`registado_arquivo_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_conc_por` FOREIGN KEY (`registado_conclusao_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_mp_por` FOREIGN KEY (`registado_visto_mp_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_dc_processo` FOREIGN KEY (`processo_id`) REFERENCES `processos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dc_tab_por` FOREIGN KEY (`registado_tabela_por`) REFERENCES `utilizadores` (`id`);

--
-- Constraints for table `ficheiros_processo`
--
ALTER TABLE `ficheiros_processo`
  ADD CONSTRAINT `fk_fich_elim_por` FOREIGN KEY (`eliminado_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_fich_enviado_por` FOREIGN KEY (`enviado_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_fich_processo` FOREIGN KEY (`processo_id`) REFERENCES `processos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `historico_processo`
--
ALTER TABLE `historico_processo`
  ADD CONSTRAINT `fk_hist_e_ant` FOREIGN KEY (`estado_anterior`) REFERENCES `estados_processo` (`codigo`),
  ADD CONSTRAINT `fk_hist_e_nov` FOREIGN KEY (`estado_novo`) REFERENCES `estados_processo` (`codigo`),
  ADD CONSTRAINT `fk_hist_processo` FOREIGN KEY (`processo_id`) REFERENCES `processos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_hist_util` FOREIGN KEY (`utilizador_id`) REFERENCES `utilizadores` (`id`);

--
-- Constraints for table `processos`
--
ALTER TABLE `processos`
  ADD CONSTRAINT `fk_proc_atu_por` FOREIGN KEY (`atualizado_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_proc_especie` FOREIGN KEY (`especie_id`) REFERENCES `especies_processo` (`id`),
  ADD CONSTRAINT `fk_proc_estado` FOREIGN KEY (`estado_id`) REFERENCES `estados_processo` (`id`),
  ADD CONSTRAINT `fk_proc_reg_por` FOREIGN KEY (`registado_por`) REFERENCES `utilizadores` (`id`);

--
-- Constraints for table `sessoes_utilizador`
--
ALTER TABLE `sessoes_utilizador`
  ADD CONSTRAINT `fk_sessao_util` FOREIGN KEY (`utilizador_id`) REFERENCES `utilizadores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD CONSTRAINT `fk_util_criado_por` FOREIGN KEY (`criado_por`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_util_depto` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`),
  ADD CONSTRAINT `fk_util_perfil` FOREIGN KEY (`perfil_id`) REFERENCES `perfis` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
