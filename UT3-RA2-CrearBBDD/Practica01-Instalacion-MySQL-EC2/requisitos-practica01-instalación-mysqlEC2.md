# Práctica 01: Instalación y configuración de MySQL en Amazon EC2

## Resultado de aprendizaje

En esta práctica desplegarás y administrarás un servidor de bases de datos MySQL sobre una instancia EC2 de AWS.

La actividad servirá como introducción a la administración de servidores Linux en la nube y proporcionará los conocimientos necesarios para las siguientes prácticas de la unidad, donde las aplicaciones desplegadas utilizarán bases de datos y servicios de red.

---

## Objetivos

Al finalizar esta práctica serás capaz de:

- Crear una instancia EC2 en AWS.
- Conectarte a un servidor Linux mediante SSH.
- Instalar y configurar un servidor MySQL.
- Aplicar medidas básicas de securización.
- Crear bases de datos y usuarios.
- Asignar permisos siguiendo el principio de mínimo privilegio.
- Configurar conexiones remotas.
- Conectarte desde un cliente gráfico de administración.
- Verificar el correcto funcionamiento del sistema mediante consultas SQL.

---

# Arquitectura objetivo

```text
Internet
    │
    ▼
AWS EC2 (Ubuntu 24.04)
    │
    └── MySQL Server
            │
            ├── Base de datos: empresa
            └── Usuario: alumno

Equipo cliente
    │
    └── HeidiSQL
            │
            ▼
          TCP/3306
```
![Aplicación](docs/arquitectura-practica01.png)
---

# Entregables

La práctica deberá entregarse en el repositorio de git e incluir con la estructura indicada:

- Capturas de pantalla de todos los apartados solicitados.
- scripts utilizados.

---

# TAREA 1. Crear una instancia EC2

## Paso 1. Acceder a AWS

Acceder a la consola de AWS Academy o al entorno AWS proporcionado por el profesor.


---

## Paso 2. Crear una nueva instancia

Desde el servicio EC2 seleccionar **Launch Instance**.

Configurar:

- Nombre: `servidor-mysql-XXX(cada uno su nombre)`
- Ubuntu Server 24.04 LTS
- Instancia `t2.micro`
- Crear o seleccionar clave SSH
- Permitir tráfico SSH (22)

```text
capturas/01-creacion-instancia.png
```

![Aplicación](capturas/01-creacion-instancia.png)

---

## Paso 3. Iniciar la máquina virtual

Lanzar la instancia y esperar a que aparezca en estado:

```text
Running
```
 
---

# TAREA 2. Conectarse mediante SSH

## Paso 1. Obtener la IP pública

Localizar la dirección IP pública de la instancia (recuerda que cambia en cada reinicio del servidor EC2)

---

## Paso 2. Conectarse al servidor

Desde una terminal ejecutar:

```bash
ssh -i mi-clave.pem ubuntu@IP_PUBLICA
```

---

## Paso 3. Actualizar el sistema

```bash
sudo apt update
sudo apt upgrade -y
```

### Evidencia requerida

Captura donde se observe la conexión SSH operativa.

```text
capturas/02-ssh-conectado.png
```

![Aplicación](capturas/02-ssh-conectado.png)

---

# TAREA 3. Instalar Servidor MySQL

## Paso 1. Instalar el servidor de bases de datos

```bash
sudo apt install mysql-server -y
```

---

## Paso 2. Comprobar el servicio

```bash
sudo systemctl status mysql
```

---

## Paso 3. Verificar versión

```bash
mysql --version
```

### Evidencia requerida

Captura del servicio MySQL en ejecución.

```text
capturas/03-mysql-status.png
```

![Aplicación](capturas/03-mysql-status.png)

---

# TAREA 4. Aplicar configuraciones básicas de seguridad

## Paso 1. Ejecutar el asistente de securización

```bash
sudo mysql_secure_installation
```

---

## Paso 2. Seleccionar las opciones recomendadas

Aplicar las siguientes recomendaciones:

- Elegir nivel de seguridad LOW Length >= 8
- Eliminar usuarios anónimos.
- En "Disallow root login remotely" marcar no
- Eliminar la base de datos de pruebas "Remove test database and access to it" marca no
- Recargar privilegios.
- Aplicar configuraciones seguras.

### Evidencia requerida

Captura mostrando la finalización correcta del asistente.
```text
capturas/04-secure-installation.png
```

![Aplicación](capturas/04-secure-installation.png)

---

# TAREA 5. Acceder como administrador

## Paso 1. Iniciar sesión en MySQL

```bash
sudo mysql
```

---

## Paso 2. Verificar usuarios existentes

```sql
SELECT user, host
FROM mysql.user;
```

### Evidencia requerida

Captura del resultado.
```text
capturas/05-usuarios-mysql.png
```
![Aplicación](capturas/05-usuarios-mysql.png)

---

# TAREA 6. Crear una base de datos

## Paso 1. Crear la base de datos con nuestro nombre
## Todos estos comandos de sql habrá que incluirlos en la entrega así que guardalos en archivos sql


```sql
CREATE DATABASE empresaxxx; #cada uno su nombre
```

---

## Paso 2. Comprobar su creación

```sql
SHOW DATABASES;
```

### Evidencia requerida

Captura donde aparezca la base de datos creada.

```text
capturas/06-bd-empresa.png
```

![Aplicación](capturas/06-bd-empresa.png)

---
# TAREA 7. Crear un usuario para aplicaciones, cada uno su nombre

## Paso 1. Crear el usuario

Desde la consola de MySQL ejecutar (cambiar alumno por nuestro nombre):

```sql 
CREATE USER 'alumnoxxx'@'%'
IDENTIFIED BY 'PasswordSegura123';
```
En mi caso
```sql 
create user 'juanprofe'@'%' IDENTIFIED BY 'PasswordSegura123';
```

---

## Paso 2. Asignar permisos sobre la base de datos

Conceder al usuario (nuestro) los permisos necesarios para que una aplicación pueda trabajar con la base de datos (nuestra).

```sql
GRANT SELECT,
       INSERT,
       UPDATE,
       DELETE,
       CREATE,
       DROP,
       ALTER,
       INDEX
ON empresaxxx.*
TO 'alumnoxxx'@'%';
```

---

## Paso 3. Aplicar los cambios

```sql
FLUSH PRIVILEGES;
```

---

## Paso 4. Verificar los permisos

```sql
SHOW GRANTS FOR 'alumnoxxx'@'%';
```

### Evidencia requerida

Captura donde se observe la creación del usuario y los permisos asignados.

```text
capturas/07-usuario-alumno.png
```

![Aplicación](capturas/07-bd-empresa.png)

---

# TAREA 8. Comprobar el funcionamiento del usuario

## Paso 1. Salir de la sesión de administrador

```sql
exit
```

---

## Paso 2. Conectarse utilizando el nuevo usuario: 

```bash
mysql -u alumnoxxx -p empresaxxx
```

Introducir la contraseña configurada anteriormente.

---

## Paso 3. Crear una tabla de prueba con nuestro nombre

```sql
CREATE TABLE clientesXXX (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100)
);
```

---

## Paso 4. Insertar un registro

```sql
INSERT INTO clientesxxx(nombre)
VALUES ('Una fila en la tabla de TuNombre-cada uno el suyo');
```

---

## Paso 5. Consultar los datos almacenados

```sql
SELECT * FROM clientesxxx;
```

### Evidencia requerida

Captura donde se observe la tabla creada correctamente y el registro insertado.

```text
capturas/08-tablaclientes.png
```

![Aplicación](capturas/08-tablaclientes.png)


---

# TAREA 9. Permitir conexiones remotas a MySQL

Por defecto, MySQL únicamente acepta conexiones locales. Para permitir el acceso desde HeidiSQL será necesario modificar la configuración del servidor.

## Paso 1. Editar la configuración (hemos de salir de mysql)

```bash
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf
```

---

## Paso 2. Localizar la directiva

Buscar la línea:

```text
bind-address = 127.0.0.1
```

---

## Paso 3. Modificar el valor

Sustituir por:

```text
bind-address = 0.0.0.0
```

La nueva configuración permitirá que MySQL escuche conexiones desde cualquier interfaz de red.

### Evidencia requerida

Captura mostrando la modificación realizada.

```text
capturas/09-bind-address.png
```

![Aplicación](capturas/09-bind-address.png)

Para salir de nano Ctrl+O (guarda) y Ctrl+X (salir)

---

## Paso 4. Reiniciar el servicio

```bash
sudo systemctl restart mysql
```

---

## Paso 5. Verificar que el servicio continúa funcionando (debe salir en verde active (running))

```bash
sudo systemctl status mysql
```
 

---

# TAREA 10. Configurar el Security Group

Además de modificar MySQL, será necesario permitir el acceso al puerto 3306 desde AWS.

## Paso 1. Abrir el Security Group asociado

Desde la consola EC2 localizar:

```text
EC2 → Security Groups
```

Seleccionar el grupo de seguridad asociado a la instancia.

---

## Paso 2. Crear una nueva regla de entrada

Añadir la siguiente regla:

| Tipo | Protocolo | Puerto | Origen |
|--------|--------|--------|--------|
| Custom TCP | TCP | 3306 | 0.0.0.0/0 |

Para pruebas también se puede utilizar:

```text
0.0.0.0/0
```

---

> IMPORTANTE: En entornos reales nunca debe exponerse una base de datos a todo Internet. Siempre deben limitarse las conexiones a direcciones IP autorizadas.

### Evidencia requerida

Captura del Security Group mostrando la nueva regla.

 
```text
capturas/10-security-group.png
```

![Aplicación](capturas/10-security-group.png)



---

# TAREA 11. Verificar escucha remota

## Paso 1. Comprobar los puertos abiertos

Ejecutar:

```bash
sudo ss -tulpn | grep 3306
```

---

## Paso 2. Interpretar el resultado

Debe aparecer una salida similar a:

```text
LISTEN 0 70 0.0.0.0:3306 0.0.0.0:*
```

Esto indica que MySQL está escuchando conexiones remotas.

### Evidencia requerida

Captura del resultado del comando.


```text
capturas/11-puerto-3306.png
```

![Aplicación](capturas/11-puerto-3306.png)


---

# TAREA 12. Conectarse desde HeidiSQL

## Paso 1. Instalar HeidiSQL en c:\Programas de forma que quede c:\Programas\Heidi\heidisql.exe  (para el SEB)

Descargar HeidiSQL desde:

https://www.heidisql.com

Instalar la aplicación en el equipo local.

 
---

## Paso 2. Crear una nueva conexión

Configurar los siguientes parámetros:

| Parámetro | Valor |
|------------|------------|
| Network Type | MariaDB or MySQL (TCP/IP) |
| Hostname / IP | IP pública de la EC2 |
| User | alumnoxxx |
| Password | PasswordSegura123 |
| Port | 3306 |

---

## Paso 3. Abrir la conexión

Pulsar **Open**.

Si la configuración es correcta deberá aparecer la base de datos:

```text
empresaxxx
```

### Evidencia requerida

Captura de la conexión establecida correctamente.


```text
capturas/12-heidisql-conectado.png
```

![Aplicación](capturas/12-heidisql-conectado.png)


---

# TAREA 13. Realizar consultas desde HeidiSQL

## Paso 1. Ejecutar una consulta SELECT

```sql
SELECT *
FROM clientesxxx;
```

Comprobar que aparece el registro insertado previamente.

---

## Paso 2. Insertar un nuevo registro

```sql
INSERT INTO clientesxxxx(nombre)
VALUES ('AlumnoNuevoXXX cada uno su nombre');
```

---

## Paso 3. Verificar el resultado

```sql
SELECT *
FROM clientes;
```

Deberán aparecer los registros almacenados en la tabla.

### Evidencia requerida

Captura donde se observe la ejecución de consultas SQL desde HeidiSQL.


```text
capturas/13-consultas-heidisql.png
```

![Aplicación](capturas/13-consultas-heidisql.png)

---

# Cuestiones finales

Responder de forma razonada a las siguientes preguntas:

## Cuestión 1

¿Qué diferencia existe entre el usuario `root` y el usuario `alumno` creado durante la práctica?

---

## Cuestión 2

¿Por qué no es recomendable permitir conexiones remotas utilizando el usuario `root`?

---

## Cuestión 3

¿Qué función cumple la directiva `bind-address` dentro de la configuración de MySQL?

---

## Cuestión 4

¿Qué riesgos de seguridad tiene exponer el puerto 3306 a Internet utilizando la regla `0.0.0.0/0`?

---

## Cuestión 5

¿Qué ventajas aporta HeidiSQL frente al cliente de línea de comandos de MySQL?

---

## Cuestión 6

¿Qué ocurriría si un usuario dispusiera de permisos de administración sobre todas las bases de datos del servidor?

---

## Cuestión 7

¿Por qué es recomendable crear usuarios específicos para cada aplicación en lugar de utilizar siempre el mismo usuario?

---

## Cuestión 8

¿Qué diferencias existen entre autenticación mediante contraseña y autenticación mediante claves SSH?

---

## Cuestión 9

¿En qué situaciones sería recomendable restringir el acceso a MySQL únicamente a determinadas direcciones IP?

---

## Cuestión 10

¿Qué medidas adicionales implementarías para aumentar la seguridad de este servidor?

---

# TAREA OPCIONAL. Administración avanzada de MySQL

Esta tarea no es obligatoria, pero permitirá ampliar conocimientos y mejorar la comprensión del funcionamiento de MySQL.

## Paso 1. Crear una segunda base de datos

Crear una base de datos llamada:

```sql
CREATE DATABASE tienda;
```
 

---

## Paso 2. Crear una tabla de productos

```sql
USE tienda;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(8,2)
);
```
 

---

## Paso 3. Insertar varios registros

Insertar al menos cinco productos.

Ejemplo:

```sql
INSERT INTO productos(nombre, precio)
VALUES ('Portátil', 799);

INSERT INTO productos(nombre, precio)
VALUES ('Monitor', 199);

INSERT INTO productos(nombre, precio)
VALUES ('Teclado', 49);
```
 

---

## Paso 4. Crear un usuario de solo lectura

Crear un usuario llamado:

```sql
lector
```

Asignarle únicamente permisos de lectura sobre la base de datos `tienda`.
 

---

## Paso 5. Verificar los permisos

Conectarse utilizando el usuario `lector` y comprobar:

- Que puede ejecutar consultas SELECT.
- Que no puede ejecutar sentencias INSERT.
- Que no puede modificar tablas.
 

---

# TAREA OPCIONAL. Copias de seguridad con mysqldump

Las copias de seguridad son un elemento fundamental en cualquier entorno profesional.

## Paso 1. Exportar una base de datos

Ejecutar:

```bash
mysqldump -u alumno -p empresa > empresa.sql
```

Comprobar que se ha generado el archivo:

```text
empresa.sql
```
 

---

## Paso 2. Crear una nueva base de datos

```sql
CREATE DATABASE empresa_backup;
```
 
---

## Paso 3. Restaurar la copia

```bash
mysql -u alumno -p empresa_backup < empresa.sql
```
 

---

## Paso 4. Verificar los datos restaurados

Conectarse a la base de datos restaurada y comprobar que contiene la misma información que la original.
 

---

# Buenas prácticas

Durante la realización de la práctica se recomienda:

- Utilizar contraseñas robustas.
- No utilizar el usuario `root` para aplicaciones.
- Mantener actualizado el sistema operativo.
- Limitar el acceso al puerto 3306 únicamente a las IP necesarias.
- Utilizar grupos de seguridad restrictivos.
- Realizar copias de seguridad periódicas.
- Documentar todos los cambios realizados.
- Eliminar recursos de AWS que ya no sean necesarios para evitar consumo de crédito del laboratorio.

---
 

---

# Competencias trabajadas

Durante esta práctica se desarrollan competencias relacionadas con:

- Administración de sistemas Linux.
- Servicios de bases de datos.
- Infraestructura en la nube.
- Seguridad básica de servicios.
- Gestión de usuarios y permisos.
- Resolución de incidencias.
- Documentación técnica.
- Administración remota de servidores.

---
  
  
# Estructura mínima obligatoria del repositorio

```text
  UT3-RA2-CrearBBDD/
└── Practica01-Instalacion-MySQL-EC2/
    ├── README.md
	├── requisitos-practica01-instalación-mysqlEC2.md
    ├── respuestas-cuestiones.md
    ├── scripts/
    │   ├── 01-crear-bd-empresa.sql
    │   ├── 02-crear-usuario-alumno.sql
    │   ├── 03-asignar-permisos.sql
    │   └── 04-tabla-clientes.sql
    │
    ├── docs/
    │   └── arquitectura-practica01.png
    │
    └── capturas/
        ├── 01-creacion-instancia.png
        ├── 02-ssh-conectado.png
        ├── 03-mysql-status.png
        ├── 04-secure-installation.png
        ├── 05-usuarios-mysql.png
        ├── 06-bd-empresa.png
        ├── 07-usuario-alumno.png
        ├── 08-tablaclientes.png
        ├── 09-bind-address.png
        ├── 10-security-group.png
        ├── 11-puerto-3306.png
        ├── 12-heidisql-conectado.png
        └── 13-consultas-heidisql.png
```


---

# Referencias

- Documentación oficial de MySQL: https://dev.mysql.com/doc/
- Documentación oficial de AWS EC2: https://docs.aws.amazon.com/ec2/
- HeidiSQL: https://www.heidisql.com

---