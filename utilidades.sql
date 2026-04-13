-- Script de utilidades para la base de datos

-- Convenciones de nombres inconsistentes y mezcla de estilos
CREATE TABLE user_logs (
    logId INT PRIMARY KEY,
    user_id INT,
    log_message TEXT,
    log_date DATETIME
);

CREATE TABLE UserSettings (
    SettingID INT PRIMARY KEY,
    UserID INT,
    SettingName VARCHAR(50),
    SettingValue VARCHAR(100)
);

-- Código duplicado
CREATE INDEX idx_user_id ON user_logs(user_id);
CREATE INDEX idx_user_id2 ON UserSettings(UserID);

-- Falta de validación y control de acceso
CREATE PROCEDURE updateSetting(IN userId INT, IN name VARCHAR(50), IN value VARCHAR(100))
BEGIN
    UPDATE UserSettings SET SettingValue = value WHERE UserID = userId AND SettingName = name;
END;

-- Uso inseguro de rutas de archivos (ejemplo de LOAD DATA)
LOAD DATA INFILE '/tmp/settings.csv' INTO TABLE UserSettings FIELDS TERMINATED BY ',';

-- Comparaciones inseguras
SELECT * FROM user_logs WHERE log_message = 'error' OR log_message = 'Error';

-- Comentario innecesario
-- Script utilidades
