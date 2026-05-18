# FastCGI

FastCGI es un protocolo para interconectar programas interactivos con un servidor web.
FastCGI es una variación de la ya conocida Common Gateway Interface (CGI o Interfaz Común de Entrada).
El principal objetivo de FastCGI es reducir la carga asociada con el hecho de interconectar el servidor web y los programas Common Gateway Interface, permitiéndole a un servidor atender más peticiones a la vez. 

1. independencia del lenguaje utilizado. Libertad de elección de la plataforma de desarrollo: C++, PHP, Python, Perl, Java, entre otros.
2. Se utiliza un proceso separado. Libertad de elección del servidor web. Facilidad para el tratamiento de errores y depuración.
3. Es posible la ejecución en host separado. Mayor libertad para configuración del sistema, tanto en el diseño de la red como en la elección de los sistemas operativos. Disminución de la carga de trabajo del servidor principal.

En resumen, la libertad de diseño de CGI a la velocidad de un módulo del servidor.