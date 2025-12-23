DROP TABLE IF EXISTS Empresa;
DROP TABLE IF EXISTS Ciudad;
DROP TABLE IF EXISTS Servicio;
DROP TABLE IF EXISTS Dia;
DROP TABLE IF EXISTS Viaje;

CREATE TABLE Empresa(id_empresa INTEGER PRIMARY KEY AUTOINCREMENT, nombre VARCHAR(50));
CREATE TABLE Ciudad( id_ciudad INTEGER PRIMARY KEY AUTOINCREMENT, nombre VARCHAR(50), provincia VARCHAR(50));
CREATE TABLE Servicio(id_servicio INTEGER PRIMARY KEY AUTOINCREMENT, nombre VARCHAR(50));
CREATE TABLE Dia(id_dia INTEGER PRIMARY KEY AUTOINCREMENT, descripcion VARCHAR(50));

CREATE TABLE Viaje(
  id_viaje INTEGER PRIMARY KEY AUTOINCREMENT,
  horarios JSON,
  servicio INTEGER,
  ciudad_origen VARCHAR(50) NOT NULL,
  ciudad_destino VARCHAR(50) NOT NULL,
  dia VARCHAR(50),
	FOREIGN KEY (servicio) REFERENCES Servicio(id_servicio) ON UPDATE CASCADE,
	FOREIGN KEY (ciudad_origen) REFERENCES Ciudad(id_ciudad) ON UPDATE CASCADE,
	FOREIGN KEY (ciudad_destino) REFERENCES Ciudad(id_ciudad) ON UPDATE CASCADE,
	FOREIGN KEY (dia) REFERENCES Dia(id_dia) ON UPDATE CASCADE
);

INSERT INTO Ciudad(nombre, provincia) VALUES
  ('San Patricio del Chañar', 'Neuquén'),
  ('El Labrador', 'Río Negro'),
  ('Villa Manzano', 'Río Negro'),
  ('San Isidro', 'Río Negro'),
  ('Sargento Vidal', 'Río Negro'),
  ('Barda del Medio', 'Río Negro'),
  ('Contralmirante Cordero', 'Río Negro'),
  ('Cinco Saltos', 'Río Negro'),
  ('Centenario', 'Neuquén'),
  ('Cipolletti', 'Río Negro'),
  ('Neuquén', 'Neuquén'),
  ('Vista Alegre Norte', 'Neuquén'),
  ('Vista Alegre Sur', 'Neuquén'),
  ('Costa de Reyes', 'Neuquén');
