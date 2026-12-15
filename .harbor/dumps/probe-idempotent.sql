-- Safe to import repeatedly (used for FORGE_DB_IMPORT_ON_DEPLOYMENT=true).
DROP TABLE IF EXISTS harbor_probe;
CREATE TABLE harbor_probe (
  id INT PRIMARY KEY AUTO_INCREMENT,
  label VARCHAR(64) NOT NULL
);
INSERT INTO harbor_probe (label) VALUES ('alpha'), ('bravo'), ('charlie');
