NHTM (Network Health and Topology Manager)
NHTM es una aplicación de escritorio desarrollada en Java diseñada para el monitoreo de redes en tiempo real y la administración de bitácoras de mantenimiento. El sistema simplifica la supervisión técnica abstrayendo el estado de los nodos de red mediante un panel visual de semaforización: Verde para estados estables, Amarillo para latencia alta y Rojo para nodos caídos. Toda la información de los usuarios, equipos y reportes de fallas se gestiona de forma persistente a través de una base de datos relacional en MySQL.

OBJETIVOS PRINCIPALES

* Monitoreo automatizado: Supervisar la disponibilidad de los nodos de la red mediante el envío constante de paquetes de diagnóstico (ICMPv4) en segundo plano, evitando la congelación de la interfaz gráfica.
* Semaforización visual: Proveer una interfaz gráfica intuitiva que permita a los técnicos identificar de manera inmediata el estado de salud de la topología sin necesidad de interpretar logs complejos.
* Control de accesos: Asegurar el entorno mediante autenticación de usuarios, dividiendo las funciones del sistema por perfiles específicos (Administrador y Técnico).
* Gestión de incidencias: Registrar de forma estructurada los reportes de fallas y las acciones de mantenimiento correctivo aplicadas a cada equipo, garantizando el histórico de la infraestructura.


REQUISITOS DE HARDWARE Y SOFTWARE

Requisitos de Software:
* Java Development Kit (JDK): Versión 11 o superior.
* Gestor de Base de Datos: MySQL Server 8.0 o superior (Local o Remoto).
* Entorno de Desarrollo (IDE): Apache NetBeans preferentemente.
* Sistema Operativo Recomendado: Entorno Linux nativo o Windows Subsystem for Linux (WSL2).

Requisitos de Hardware:
* Procesador: Arquitectura x86_64 con soporte de virtualización (si se usa WSL2).
* Memoria RAM: Mínimo 4 GB disponibles (8 GB recomendados para ejecutar el IDE y el servidor de base de datos de manera simultánea).
* Conexión: Tarjeta de red con acceso activo a una Red de Área Local (LAN).


PROCEDIMIENTO DE INSTALACIÓN

* Abre la terminal de tu entorno Linux o WSL2.
* Clona el repositorio oficial del proyecto utilizando Git: git clone https://github.com/Danit120/NHTM-Project.git
* Navega al directorio del proyecto descargado: cd NHTM-Project
* Abre Apache NetBeans, selecciona la opción Open Project y busca la carpeta src/NHTM_Project.
* Ejecuta el script SQL incluido en la documentación para montar la estructura de las tablas en tu servidor local de MySQL.


CONFIGURACIÓN DEL ENTORNO DE DESARROLLO

Para el desarrollo íntegro de este software se configuró un entorno basado en Linux mediante WSL2, aprovechando el manejo nativo de redes y herramientas de consola.

Modelo de Trabajo (Control de Versiones):
El equipo adoptó el flujo de trabajo GitHub Flow. Elegimos este modelo por su ligereza y simplicidad en comparación con estructuras más densas como Git Flow. Bajo este enfoque, la rama principal (main) actúa como la versión de producción y siempre permanece estable. Cualquier tarea específica (como la refactorización de variables de base de datos o la adición del botón de cierre de sesión) se trabaja en ramas independientes (feature-, refactor-). Una vez que la tarea funciona de forma local, se envía a la nube y se integra a main tras una revisión de código formal mediante Pull Requests.


EJEMPLOS DE EJECUCIÓN

* Módulo de Login: Al arrancar la aplicación, el usuario debe introducir sus credenciales. Dependiendo del rol almacenado en la base de datos, el sistema le dará acceso al panel de administración global o únicamente al tablero de reporte técnico.
* Dashboard de Monitoreo: Al activar el chequeo de red, la interfaz gráfica lanza hilos de ejecución que hacen ping a las direcciones IP configuradas. El estado se actualiza dinámicamente en pantalla modificando los colores de los componentes visuales y alimentando una gráfica de pastel en tiempo real.
* Bitácora de Fallas: Cuando un nodo cambia a estado crítico (Rojo), el personal técnico puede seleccionarlo en la tabla, abrir el formulario de mantenimiento, redactar la acción correctiva aplicada y guardar el reporte directo en la base de datos MySQL.


ESTRUCTURA DE DIRECTORIOS

El repositorio se encuentra organizado bajo una estructura modular estándar para facilitar su mantenimiento:

* src/ (Código fuente en Java: Paquetes, clases de conexión, formularios y vistas)
* docs/ (Documentación del proyecto, diagramas de bases de datos y manuales)
* assets/ (Capturas de evidencia de la terminal WSL2 y recursos gráficos del sistema)
* .gitignore (Archivo de exclusión para evitar subir archivos temporales de NetBeans)
* README.md (Punto de entrada e información general del proyecto)


LICENCIA Y AUTORES

Autores del Proyecto:
* Daniel Lissandro Cruz Ruanova (Líder de Proyecto - Matrícula: zS24006892)
* Fredy Castro Hernández (Desarrollador - Colaborador)
* David Silva Mercado (Desarrollador - Colaborador)

Institución: Universidad Veracruzana  
Facultad: Ingeniería en Electrónica y Comunicaciones  
Experiencia Educativa: Tecnologías Computacionales  

Texto Oficial de la Licencia MIT:

Copyright (c) 2026 Daniel Lissandro Cruz Ruanova, Fredy Castro Hernández, David Silva Mercado

Por la presente se concede permiso, sin cargo, a cualquier persona que obtenga una copia de este software y de los archivos de documentación asociados (el Software), para utilizar el Software sin restricción, incluyendo sin limitación los derechos de usar, copiar, modificar, fusionar, publicar, distribuir, sublicenciar y/o vender copias del Software, y para permitir a las personas a quienes se les proporcione el Software a hacer lo mismo, sujeto a las siguientes condiciones:

El aviso de copyright anterior y este aviso de permiso se incluirán en todas las copias o partes sustanciales del Software.

EL SOFTWARE SE PROPORCIONA TAL CUAL, SIN GARANTÍA DE NINGÚN TIPO, EXPRESA O IMPLÍCITA, INCLUYENDO PERO NO LIMITADO A GARANTÍAS DE COMERCIALIZACIÓN, IDONEIDAD PARA UN PROPÓSITO PARTICULAR Y NO INFRACCIÓN. EN NINGÚN CASO LOS AUTORES O TITULARES DEL COPYRIGHT SERÁN RESPONSABLES DE NINGUNA RECLAMACIÓN, DAÑOS U OTRA RESPONSABILIDAD, YA SEA EN UNA ACCIÓN DE CONTRATO, AGRAVIO O DE OTRO MODO, QUE SURJA DE, FUERA DE O EN CONEXIÓN CON EL SOFTWARE O EL USO U OTROS TRATOS EN EL SOFTWARE.
