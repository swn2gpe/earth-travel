-- ============================================================
-- Earth Travel — Schéma de base de données
-- ============================================================

SET NAMES utf8mb4;
SET time_zone = '+00:00';
SET FOREIGN_KEY_CHECKS = 0;

-- Table : utilisateur
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id_utilisateur`  INT UNSIGNED  AUTO_INCREMENT PRIMARY KEY,
  `nom`             VARCHAR(100)  NOT NULL,
  `email`           VARCHAR(150)  NOT NULL UNIQUE,
  `mot_de_passe`    VARCHAR(255)  NOT NULL,
  `date_inscription` DATE         NOT NULL,
  `photo_profil`    VARCHAR(255)  DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : destination
CREATE TABLE IF NOT EXISTS `destination` (
  `id_destination` INT UNSIGNED  AUTO_INCREMENT PRIMARY KEY,
  `nom`            VARCHAR(150)  NOT NULL,
  `pays`           VARCHAR(100)  NOT NULL,
  `description`    TEXT          DEFAULT NULL,
  `image`          VARCHAR(255)  DEFAULT NULL,
  `climat`         VARCHAR(100)  DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : activité (nom avec accent intentionnel)
CREATE TABLE IF NOT EXISTS `activité` (
  `id_activite`    INT UNSIGNED  AUTO_INCREMENT PRIMARY KEY,
  `nom`            VARCHAR(150)  NOT NULL,
  `id_destination` INT UNSIGNED  NOT NULL,
  CONSTRAINT `fk_activite_destination`
    FOREIGN KEY (`id_destination`) REFERENCES `destination` (`id_destination`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : voyage
CREATE TABLE IF NOT EXISTS `voyage` (
  `id_voyage`      INT UNSIGNED   AUTO_INCREMENT PRIMARY KEY,
  `id_destination` INT UNSIGNED   NOT NULL,
  `date_depart`    DATE           NOT NULL,
  `date_retour`    DATE           NOT NULL,
  `prix`           DECIMAL(10,2)  NOT NULL,
  CONSTRAINT `fk_voyage_destination`
    FOREIGN KEY (`id_destination`) REFERENCES `destination` (`id_destination`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : reservation
CREATE TABLE IF NOT EXISTS `reservation` (
  `id_reservation`   INT UNSIGNED  AUTO_INCREMENT PRIMARY KEY,
  `id_utilisateur`   INT UNSIGNED  NOT NULL,
  `id_voyage`        INT UNSIGNED  NOT NULL,
  `date_reservation` DATE          NOT NULL,
  `statut`           VARCHAR(30)   NOT NULL DEFAULT 'confirmée',
  CONSTRAINT `fk_reservation_utilisateur`
    FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateur` (`id_utilisateur`)
    ON DELETE CASCADE,
  CONSTRAINT `fk_reservation_voyage`
    FOREIGN KEY (`id_voyage`) REFERENCES `voyage` (`id_voyage`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : panier_sauvegarde
CREATE TABLE IF NOT EXISTS `panier_sauvegarde` (
  `id_utilisateur` INT UNSIGNED  PRIMARY KEY,
  `contenu_json`   LONGTEXT      NOT NULL,
  CONSTRAINT `fk_panier_utilisateur`
    FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateur` (`id_utilisateur`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : contact_messages
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id`      INT UNSIGNED  AUTO_INCREMENT PRIMARY KEY,
  `nom`     VARCHAR(100)  NOT NULL,
  `email`   VARCHAR(150)  NOT NULL,
  `message` TEXT          NOT NULL,
  `user_id` INT UNSIGNED  DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
