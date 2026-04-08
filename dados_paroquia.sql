-- =============================================================================
-- Banco: dados_paroquia (MySQL / MariaDB)
-- Como usar no phpMyAdmin: Importar este arquivo inteiro (aba Importar).
-- Linha de comando: mysql -u root -p < dados_paroquia.sql
-- =============================================================================
-- Recria tabelas e preenche com dados de exemplo.
-- Login de teste (após importar): joao.silva@email.com / senha123
-- (no 1º login pela página, a senha é guardada com hash bcrypt)
-- =============================================================================

CREATE DATABASE IF NOT EXISTS `dados_paroquia`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `dados_paroquia`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `usuario_has_eventos`;
DROP TABLE IF EXISTS `eventos`;
DROP TABLE IF EXISTS `usuario`;
DROP TABLE IF EXISTS `igreja`;

SET FOREIGN_KEY_CHECKS = 1;

START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Tabela `igreja`
--
CREATE TABLE `igreja` (
  `id_igreja` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `endereco` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `igreja` (`id_igreja`, `nome`, `endereco`) VALUES
(1, 'Paróquia São José Operário', 'Rua das Flores, 123 — Centro'),
(2, 'Capela Nossa Senhora da Esperança', 'Av. Brasil, 456 — Jardim América'),
(3, 'Comunidade Santa Rita', 'Praça da Paz, 789 — Vila Nova'),
(4, 'Santuário do Divino Pai Eterno', 'Estrada do Rosário, km 12');

--
-- Tabela `eventos`
--
CREATE TABLE `eventos` (
  `id_Eventos` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `data_evento` varchar(100) NOT NULL,
  `descricao` varchar(300) DEFAULT NULL,
  `igreja_id_igreja` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `eventos` (`id_Eventos`, `nome`, `data_evento`, `descricao`, `igreja_id_igreja`) VALUES
(1, 'Missa de Domingo', '2026-04-06', 'Missa festiva — traga sua família.', 1),
(2, 'Encontro de Jovens', '2026-04-12', 'Idade 15 a 29 anos. Lanche compartilhado.', 2),
(3, 'Estudo bíblico — Evangelho de João', '2026-04-09', 'Todas as quartas, 20h.', 3),
(4, 'Noite de louvor', '2026-04-18', 'Música e adoração com o grupo paroquial.', 1),
(5, 'Retiro espiritual de páscoa', '2026-04-25 a 27', 'Sexta a domingo — inscrições na secretaria.', 2),
(6, 'Campanha da fraternidade — missa de envio', '2026-04-13', 'Celebração com coleta para projetos sociais.', 3),
(7, 'Catequese — encontro de pais', '2026-04-08', 'Reunião obrigatória para pais de primeiros passos.', 1),
(8, 'Feira paroquial', '2026-05-01 a 03', 'Comidas típicas, artesanato e brinquedos.', 4),
(9, 'Terço da misericórdia', '2026-04-11', 'Todos os sábados às 15h na capela.', 2),
(10, 'Batismos — preparação', '2026-04-20', 'Encontro preparatório para pais e padrinhos.', 1);

--
-- Tabela `usuario`
--
CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `primeiro_nome` varchar(45) NOT NULL,
  `sobrenome` varchar(45) NOT NULL,
  `email` varchar(100) NOT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `senha` varchar(255) NOT NULL,
  `genero` varchar(30) DEFAULT NULL,
  `igreja_id_igreja` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `usuario` (`id_usuario`, `primeiro_nome`, `sobrenome`, `email`, `celular`, `senha`, `genero`, `igreja_id_igreja`) VALUES
(1, 'João', 'Silva', 'joao.silva@email.com', '11999990001', 'senha123', 'Masculino', 1),
(2, 'Maria', 'Oliveira', 'maria.oliveira@email.com', '11999990002', 'senha123', 'Feminino', 1),
(3, 'Carlos', 'Souza', 'carlos.souza@email.com', '11999990003', 'senha123', 'Masculino', 2),
(4, 'Ana', 'Costa', 'ana.costa@email.com', '11999990004', 'senha123', 'Feminino', 2),
(5, 'Pedro', 'Santos', 'pedro.santos@email.com', '11999990005', 'senha123', 'Masculino', 3),
(6, 'Julia', 'Ferreira', 'julia.ferreira@email.com', '11999990006', 'senha123', 'Feminino', 3),
(7, 'Lucas', 'Almeida', 'lucas.almeida@email.com', '11988887777', 'senha123', 'Masculino', 4),
(8, 'Fernanda', 'Ribeiro', 'fernanda.ribeiro@email.com', '11988886666', 'senha123', 'Feminino', 1);

--
-- Tabela `usuario_has_eventos` (inscrições)
--
CREATE TABLE `usuario_has_eventos` (
  `usuario_id_usuario` int(11) NOT NULL,
  `Eventos_id_Eventos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `usuario_has_eventos` (`usuario_id_usuario`, `Eventos_id_Eventos`) VALUES
(1, 1),
(1, 4),
(1, 7),
(2, 1),
(2, 5),
(2, 8),
(3, 2),
(3, 6),
(3, 9),
(4, 2),
(4, 6),
(5, 3),
(5, 10),
(6, 3),
(6, 5),
(7, 8),
(8, 1),
(8, 7);

--
-- Índices e chaves
--
ALTER TABLE `eventos`
  ADD PRIMARY KEY (`id_Eventos`),
  ADD KEY `fk_eventos_igreja` (`igreja_id_igreja`);

ALTER TABLE `igreja`
  ADD PRIMARY KEY (`id_igreja`);

ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_usuario_igreja` (`igreja_id_igreja`);

ALTER TABLE `usuario_has_eventos`
  ADD PRIMARY KEY (`usuario_id_usuario`,`Eventos_id_Eventos`),
  ADD KEY `fk_evento_usuario` (`Eventos_id_Eventos`);

ALTER TABLE `eventos`
  MODIFY `id_Eventos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

ALTER TABLE `igreja`
  MODIFY `id_igreja` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

ALTER TABLE `eventos`
  ADD CONSTRAINT `fk_eventos_igreja` FOREIGN KEY (`igreja_id_igreja`) REFERENCES `igreja` (`id_igreja`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_usuario_igreja` FOREIGN KEY (`igreja_id_igreja`) REFERENCES `igreja` (`id_igreja`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `usuario_has_eventos`
  ADD CONSTRAINT `fk_evento_usuario` FOREIGN KEY (`Eventos_id_Eventos`) REFERENCES `eventos` (`id_Eventos`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_usuario_evento` FOREIGN KEY (`usuario_id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
