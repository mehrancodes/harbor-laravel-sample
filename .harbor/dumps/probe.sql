-- PR #162 live test dump. Non-idempotent on purpose: a second import fails with "table exists",
-- which proves the import was (or was not) skipped on re-provision.
CREATE TABLE harbor_probe (
  id INT PRIMARY KEY AUTO_INCREMENT,
  label VARCHAR(64) NOT NULL
);
INSERT INTO harbor_probe (label) VALUES ('alpha'), ('bravo'), ('charlie');
