/************************************************************************************************************
*                                    UNIVERSIDAD TECNOLOGICA  - UTE											*
*										ESCUELA DE TECNOLOGIAS												*
*										DESAROLLO DE SOFTWARE												*
*																											*
* Asignatura : 			Base de Datos I 																	*																									*
* Tema :  				PRUEBA PARCIAL Nº 1 																*
* Nombre :				Araque Basantes Mateo Gabriel                        								*
* Fecha : 				Fecha : 27 / 11 / 2026																*													
************************************************************************************************************/																

/* CREACION DE LA BASE DE DATOS */

CREATE DATABASE parcial_1;

USE parcial_1;

/* CREACION DE LA TABLA DE PACIENTES */

CREATE TABLE pacientes(
id_paciente 		INT AUTO_INCREMENT PRIMARY KEY,
nombre      		VARCHAR(100) NOT NULL,
apellido 			VARCHAR(100) NOT NULL,
fecha_nacimiento	DATE NOT NULL,
telefono 			VARCHAR(100) NOT NULL,
direccion 			VARCHAR(100) NOT NULL,
tipo_sangre			VARCHAR(100) NOT NULL,
alergias 			VARCHAR(100) NOT NULL,	
correo_electronico 	VARCHAR(100) NOT NULL,
ocupacion 			VARCHAR(50) NOT NULL
);

SELECT * FROM pacientes LIMIT 100;

/* CREACION DE LA TABLA DE CITAS */

CREATE TABLE citas(
id_cita				INT AUTO_INCREMENT PRIMARY KEY,
id_paciente 		INT NOT NULL,
FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
fecha 				DATE NOT NULL,
hora 				TIME NOT NULL,
motivo_consulta 	VARCHAR(120) NOT NULL,
doctor_asignado   	VARCHAR(100) NOT NULL,
estado_cita 		ENUM ('pendiente','completada','cancelada') NOT NULL,
duracion_consulta 	INT NOT NULL,
tipo_consulta 		ENUM ('presencial','virtual') NOT NULL
);
DROP TABLE citas;

SELECT * FROM citas LIMIT 100 ;

/* INSERTAR DATOS EN LA TABLA DE PACIENTES */

INSERT INTO pacientes (
id_paciente,nombre, apellido, fecha_nacimiento, telefono, direccion, tipo_sangre, alergias, correo_electronico, ocupacion) VALUES 
		("1", "Juan",	"Pérez", "1990-05-12", "123456789",	"Av. Siempre Viva 123",	"O+", "Ninguna", "juan.perez@gmail.com",	"Ingeniero"),
		("2", "Ana", "Gómez",	"1985-10-25", "987654321", "Calle Falsa 456", "A-",	"Penicilina", "ana.gomez@gmail.com",	"Doctora"),
		("3", "Luis",	"Martínez",	"2000-07-15", "456123789", "Av. Las Flores 789", "B+",	"Polen", "luis.martinez@gmail.com", "Estudiante"),
		("4", "María", "Lopez", "1995-03-10", "321654987", "Calle Luna 321", "AB+", "Ninguna", "maria.lopez@gmail.com", "Administradora"),
		("5", "Pedro", "Rodríguez", "1988-11-20",	"789123456", "Av. Sol 654",	"O-", "Lácteos", "pedro.rodriguez@gmail.com", "Carpintero"),
		("6", "Carla", "García", "1993-09-30", "654789321", "Calle Estrella 987",	"A+", "Gluten",	"carla.garcia@gmail.com", "Chef"),
		("7", "Jorge", "Hernández", "1980-04-14",	"147258369", "Av. Mar 123",	"B-", "Mariscos", "jorge.hernandez@gmail.com", "Profesor"),
		("8", "Lucía", "Torres", "1999-02-18", "369258147", "Calle Río 456", "AB-", "Ninguna", "lucia.torres@gmail.com", "Abogada"),
		("9", "Andrés", "Ramírez", "2002-06-25", "741852963",	"Av. Nieve 789", "O+", "Frutos secos", "andres.ramirez@gmail.com", "Mecánico"),
		("10", "Diana", "Cruz", "1996-12-01", "963852741",	"Calle Montaña 321", "A-", "Ninguna", "diana.cruz@gmail.com", "Enfermera"),
		("11", "Sofía", "Castro", "1987-07-19", "852741963", "Av. Viento 654",	"B+", "Polvo",	"sofia.castro@gmail.com", "Arquitecta"),
		("12", "Roberto", "Morales", "1975-08-22",	"741963852", "Calle Lago 987",	"AB+", "Ninguna", "roberto.morales@gmail.com", "Comerciante"),
		("13", "Elena", "Vargas", "1992-11-05", "852963741", "Av. Selva 123",	"O-", "Polen", "elena.vargas@gmail.com", "Contadora"),
		("14", "Hugo",	"Romero", "1983-01-10",	"159753456", "Calle Bosque 456", "A+", "Ninguna", "hugo.romero@gmail.com", "Veterinario"),
		("15", "Marta", "Mendoza",	"1998-04-30", "357951852", "Av. Desierto 789", "B-", "Picaduras", "marta.mendoza@gmail.com", "Estilista");

/* INSERTAR DATOS EN LA TABLA DE CITAS */

INSERT INTO citas (
id_cita, id_paciente, fecha, hora , motivo_consulta, doctor_asignado, estado_cita, duracion_consulta, tipo_consulta) VALUES 
		("1", "1", "2024-12-20", "09:30:00", "Dolor abdominal", "Dr. Fernández", "pendiente", "30", "presencial"),
		("2", "2", "2024-12-21", "11:00:00", "Chequeo general", "Dra. López", "completada", "45", "virtual"),
		("3", "3", "2024-12-22", "14:00:00", "Control de alergias", "Dr. Torres", "pendiente", "60", "presencial"),
		("4", "4", "2024-12-23", "08:45:00", "Dolor de cabeza", "Dra. Gómez", "completada", "20", "presencial"),
		("5", "5", "2024-12-24", "13:15:00", "Revisión de presión", "Dr. Martínez", "cancelada", "25", "virtual"),
		("6", "6", "2024-12-25", "10:00:00", "Chequeo cardiaco", "Dra. Pérez", "pendiente", "35", "presencial"),
		("7", "7", "2024-12-26", "15:30:00", "Dolor muscular", "Dr. Romero", "completada", "40", "virtual"),
		("8", "8", "2024-12-27", "12:00:00", "Chequeo general", "Dra. Cruz", "pendiente", "50", "presencial"),
		("9", "9", "2024-12-28", "16:45:00", "Control de diabetes", "Dr. Vargas", "completada", "30", "virtual"),
		("10", "10", "2024-12-29", "11:30:00", "Dolor de espalda", "Dra. Morales", "pendiente", "60", "presencial");

 /* UODATE TABLA PACIENTES */
UPDATE pacientes 
SET 
nombre = 'Alejandro',
telefono = '09875551223',
tipo_sangre = 'A-',
alergias = 'Picaduras',
correo_electronico = 'alejandro.perez@gmail.com',
ocupacion = 'Ingeniero en Sistemas'
WHERE id_paciente = '1';

UPDATE pacientes 
SET 
direccion = 'Calle Rio 456',
tipo_sangre = 'A+',
alergias = 'Ninguna'
WHERE id_paciente = '2';

UPDATE pacientes 
SET 
telefono = '0987333159',
ocupacion = 'Arquitecto Software'
WHERE id_paciente = '3';

UPDATE pacientes 
SET 
nombre = 'Federico',
telefono = '098456852',
tipo_sangre = 'A+',
correo_electronico = 'federico.rodriguez@gmail.com',
ocupacion = 'Ingeniero en Sistemas'
WHERE id_paciente = '5';

UPDATE pacientes 
SET 
tipo_sangre = 'O-',
ocupacion = 'Docente'
WHERE id_paciente = '7';


UPDATE pacientes 
SET 
nombre = 'Sol',
apellido = 'Pérez',
tipo_sangre = 'B+',
alergias = 'Polvo',
correo_electronico = 'sol.perez@gmail.com'
WHERE id_paciente = '10';

UPDATE pacientes 
SET 
ocupacion = 'Arquitecto'
WHERE id_paciente = '11';

UPDATE pacientes 
SET 
nombre = 'Andres',
telefono = '0974563258',
direccion = 'Calle Laguna 9258',
correo_electronico = 'andres.morales@gmail.com',
ocupacion = 'Ingeniero en Sistemas'
WHERE id_paciente = '12';

UPDATE pacientes 
SET 
nombre = 'Cristian',
telefono = '098444632',
tipo_sangre = 'O-',
alergias = 'Polvo',
correo_electronico = 'cristian.romero@gmail.com',
ocupacion = 'Medico Cirujano'
WHERE id_paciente = '14';







/* UPDATE TABLA CITAS */

UPDATE citas 
SET 
motivo_consulta = 'Chequeo general',
estado_cita = 'completada',
duracion_consulta = '10',
tipo_consulta = 'virtual'
WHERE id_cita = '1';

UPDATE citas 
SET 
estado_cita = 'pendiente',
duracion_consulta = '50',
tipo_consulta = 'presencial'
WHERE id_cita = '2';

UPDATE citas 
SET 
motivo_consulta = 'Chequeo general',
doctor_asignado = 'Dr. Rivera'
WHERE id_cita = '3';

UPDATE citas 
SET 
doctor_asignado = 'Dra. Torres'
WHERE id_cita = '4';

UPDATE citas 
SET 
estado_cita = 'completada'
WHERE id_cita = '5';

UPDATE citas 
SET 
estado_cita = 'pendiente',
duracion_consulta = '20',
tipo_consulta = 'presencial'
WHERE id_cita = '7';

UPDATE citas 
SET 
motivo_consulta = 'Dolor muscular'
WHERE id_cita = '8';

UPDATE citas 
SET 
doctor_asignado = 'Dr. Morales',
estado_cita = 'pendiente',
duracion_consulta = '45',
tipo_consulta = 'presencial'
WHERE id_cita = '9';


/* DELETE TABLA CITAS */

DELETE FROM citas
WHERE id_cita = '6';

DELETE FROM citas
WHERE id_cita = '10';