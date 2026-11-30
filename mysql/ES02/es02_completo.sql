/**
 * \mainpage es02_completo.sql
 * @brief Progetto e implementazione DB Digital Twin per monitoraggio ponte ferroviario (ES02b-ES02c).
 * @author [Nome Cognome] - Classe [Classe]
 * @version 1.0 30/11/2026 Versione iniziale
 */

CREATE DATABASE IF NOT EXISTS digital_twin_ponte;
USE digital_twin_ponte;

CREATE TABLE IF NOT EXISTS ponti (
    id_ponte INT AUTO_INCREMENT PRIMARY KEY,
    codice_tratta VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    localita VARCHAR(100) NOT NULL,
    lunghezza_metri DECIMAL(8,2) NOT NULL,
    anno_costruzione INT
);

CREATE TABLE IF NOT EXISTS sensori (
    id_sensore INT AUTO_INCREMENT PRIMARY KEY,
    codice_seriale VARCHAR(30) NOT NULL UNIQUE,
    tipologia ENUM('Accelerometro', 'Estensimetro', 'Temperatura', 'Inclinometro') NOT NULL,
    unita_misura VARCHAR(15) NOT NULL,
    posizione_campata VARCHAR(50) NOT NULL,
    soglia_critica DECIMAL(10,3) NOT NULL,
    stato ENUM('Attivo', 'Manutenzione', 'Guasto') DEFAULT 'Attivo',
    id_ponte INT NOT NULL,
    FOREIGN KEY (id_ponte) REFERENCES ponti(id_ponte) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS rilevazioni (
    id_rilevazione BIGINT AUTO_INCREMENT PRIMARY KEY,
    timestamp_rilevazione DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valore_misurato DECIMAL(10,3) NOT NULL,
    id_sensore INT NOT NULL,
    FOREIGN KEY (id_sensore) REFERENCES sensori(id_sensore) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS allarmi (
    id_allarme INT AUTO_INCREMENT PRIMARY KEY,
    data_ora_allarme DATETIME NOT NULL,
    livello_gravita ENUM('Basso', 'Medio', 'Critico') NOT NULL,
    descrizione VARCHAR(255) NOT NULL,
    risolto BOOLEAN DEFAULT FALSE,
    id_rilevazione BIGINT NOT NULL,
    FOREIGN KEY (id_rilevazione) REFERENCES rilevazioni(id_rilevazione) ON DELETE CASCADE
);

INSERT INTO ponti (codice_tratta, nome, localita, lunghezza_metri, anno_costruzione) VALUES
('FS-MI-TO-01', 'Viadotto Ticino', 'Trecate (NO)', 420.50, 1998),
('FS-BO-FI-04', 'Ponte sul Reno', 'Bologna (BO)', 285.00, 2006);

INSERT INTO sensori (codice_seriale, tipologia, unita_misura, posizione_campata, soglia_critica, stato, id_ponte) VALUES
('ACC-001-TIC', 'Accelerometro', 'm/s2', 'Campata Centrale Pila 3', 2.500, 'Attivo', 1),
('EST-002-TIC', 'Estensimetro', 'microstrain', 'Trave Principale Nord', 450.000, 'Attivo', 1),
('TMP-003-TIC', 'Temperatura', '°C', 'Giunto di Dilatazione Est', 45.000, 'Attivo', 1),
('ACC-001-REN', 'Accelerometro', 'm/s2', 'Campata Sud Pila 1', 2.200, 'Manutenzione', 2);

INSERT INTO rilevazioni (timestamp_rilevazione, valore_misurato, id_sensore) VALUES
('2026-11-30 08:00:00', 0.420, 1),
('2026-11-30 08:05:00', 2.850, 1),
('2026-11-30 08:10:00', 310.500, 2),
('2026-11-30 08:15:00', 14.200, 3);

INSERT INTO allarmi (data_ora_allarme, livello_gravita, descrizione, risolto, id_rilevazione) VALUES
('2026-11-30 08:05:02', 'Critico', 'Superata soglia vibrazione accelerometro ACC-001-TIC (2.850 > 2.500 m/s2)', FALSE, 2);

SHOW TABLES;
DESCRIBE ponti;
DESCRIBE sensori;
DESCRIBE rilevazioni;
DESCRIBE allarmi;
SELECT * FROM ponti;
SELECT * FROM sensori;
SELECT * FROM rilevazioni;
SELECT * FROM allarmi;
