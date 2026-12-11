# Cuestiones finales

## Cuestión 1. ¿Qué diferencia existe entre el usuario `root` y el usuario `alumno` creado durante la práctica?

El usuario `root` es el administrador de MySQL y tiene permisos para gestionar todas las bases de datos, usuarios y configuraciones del servidor. En cambio, el usuario `alumno` tiene permisos limitados sobre una base de datos concreta. Esto permite trabajar con mayor seguridad y evitar modificaciones no autorizadas en el resto del servidor.

## Cuestión 2. ¿Por qué no es recomendable permitir conexiones remotas utilizando el usuario `root`?

No es recomendable porque `root` tiene permisos de administrador sobre todo el servidor MySQL. Si alguien consigue acceder con ese usuario, podría modificar o eliminar cualquier base de datos, crear usuarios o cambiar configuraciones. Por eso es mejor utilizar usuarios específicos con permisos limitados.

## Cuestión 3. ¿Qué función cumple la directiva `bind-address` dentro de la configuración de MySQL?

La directiva `bind-address` indica en qué dirección IP debe escuchar el servidor MySQL para aceptar conexiones. Si tiene el valor `127.0.0.1`, solamente acepta conexiones locales. Al cambiarlo a `0.0.0.0`, permite escuchar conexiones desde cualquier interfaz de red.

## Cuestión 4. ¿Qué riesgos de seguridad tiene exponer el puerto 3306 a Internet utilizando la regla `0.0.0.0/0`?

Permitir el acceso desde `0.0.0.0/0` significa que cualquier dirección IP de Internet puede intentar conectarse al servidor MySQL. Esto aumenta el riesgo de ataques, intentos de descubrir contraseñas y accesos no autorizados. Lo recomendable es permitir únicamente las direcciones IP necesarias.

## Cuestión 5. ¿Qué ventajas aporta HeidiSQL frente al cliente de línea de comandos de MySQL?

HeidiSQL ofrece una interfaz gráfica que facilita la administración de bases de datos. Permite visualizar tablas, consultar registros, ejecutar sentencias SQL y gestionar usuarios de forma más sencilla. Además, facilita la conexión remota al servidor sin tener que utilizar constantemente comandos desde una terminal.

## Cuestión 6. ¿Qué ocurriría si un usuario dispusiera de permisos de administración sobre todas las bases de datos del servidor?

Ese usuario podría consultar, modificar y eliminar información de todas las bases de datos, además de cambiar estructuras y gestionar otros elementos según sus permisos. Si sus credenciales fueran robadas o utilizadas incorrectamente, podría provocar una pérdida importante de información y afectar al funcionamiento del servidor.

## Cuestión 7. ¿Por qué es recomendable crear usuarios específicos para cada aplicación en lugar de utilizar siempre el mismo usuario?

Porque permite asignar a cada aplicación únicamente los permisos que necesita. De esta manera, si una aplicación tiene un problema de seguridad, el daño queda más limitado. También facilita controlar qué aplicación realiza cada operación y gestionar sus permisos de forma independiente.

## Cuestión 8. ¿Qué diferencias existen entre autenticación mediante contraseña y autenticación mediante claves SSH?

La autenticación mediante contraseña utiliza una clave secreta que el usuario debe introducir para demostrar su identidad. En cambio, la autenticación mediante claves SSH utiliza un par de claves criptográficas: una pública y otra privada. La clave privada permanece en el equipo del usuario y la pública se instala en el servidor. Las claves SSH ofrecen una autenticación más segura cuando están correctamente configuradas.

## Cuestión 9. ¿En qué situaciones sería recomendable restringir el acceso a MySQL únicamente a determinadas direcciones IP?

Es recomendable cuando el servidor contiene información importante o sensible y solamente determinadas personas, equipos o aplicaciones necesitan conectarse. Por ejemplo, cuando una base de datos únicamente debe aceptar conexiones desde la IP de un administrador o desde un servidor de aplicaciones autorizado.

## Cuestión 10. ¿Qué medidas adicionales implementarías para aumentar la seguridad de este servidor?

Implementaría las siguientes medidas:

- Utilizar contraseñas largas y difíciles de adivinar.
- Limitar el acceso al puerto 3306 a direcciones IP autorizadas.
- No utilizar el usuario `root` para aplicaciones.
- Crear usuarios con permisos mínimos necesarios.
- Mantener Ubuntu y MySQL actualizados.
- Utilizar claves SSH para acceder al servidor.
- Realizar copias de seguridad periódicas.
- Supervisar los registros del servidor para detectar accesos sospechosos.
- Utilizar conexiones cifradas mediante SSL/TLS cuando sea necesario.
- Desactivar los servicios y puertos que no se utilicen.