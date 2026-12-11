USE empresamario;

CREATE TABLE clientesmario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100)
);

INSERT INTO clientesmario(nombre)
VALUES ('Una fila en la tabla de Mario');

SELECT * FROM clientesmario;