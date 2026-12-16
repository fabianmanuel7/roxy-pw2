# Roxy PW2 9.3.0

Adaptación de https://github.com/RasaNovum/Roxy, revisión 4d7841d, para Minecraft 1.20.1, Forge 47.4.20, Embeddium 0.3.31 y Oculus 1.8.0. La capa de compatibilidad se compila desde el código de Roxy. El motor de Voxy se obtiene por separado de Modrinth. No se incluye el código ni el binario de Voxy.

## Construcción

En Windows con JDK 21 para Gradle y Java 17 instalado para el cliente, ejecuta desde la raíz del código:

    .\gradlew.bat :1.20.1:forge:jar

Usa el JAR roxy-1.20.1-Forge-*.jar generado en versions/1.20.1/forge/build/libs. No instales roxy-fabric-stubs.jar por separado. Si recompilas y quieres usar el instalador, renombra el archivo y actualiza su SHA-512 en Instalar.ps1.

## Cambios locales

- Compila y genera la jerarquía de Minecraft sobre Forge 47.4.20.
- Redirige LithiumHashPalette a la implementación de Radium 0.12.4 para que los hilos de conversión funcionen con las paletas de PW2.
- Detecta el cargador de Fabric anidado en Fabric API dentro de TxniLib para evitar la exportación duplicada del paquete net.fabricmc.loader.api.
- Busca el binario original de Voxy en mods/roxy/ y comprueba el hash de la versión H3w2nVdU.
- Crea el archivo de opciones de Voxy únicamente si no existe. Usa una distancia inicial de 4 secciones de 32 chunks y dos hilos de servicio.

El archivo pw2.patch registra las diferencias frente al repositorio de origen. Los cambios ya están aplicados en este ZIP.

# Voxy para PW2 9.3.0

Este paquete adapta Roxy de RasaNovum (4d7841d) a la versión de Forge de PW2. Usa el motor oficial de Voxy de MCRcortex sin modificar el archivo descargado. El adaptador transforma las clases en memoria y en su copia de trabajo al arrancar. No instales nada en el servidor.

## Instalación en Windows

1. Cierra Minecraft. Extrae el ZIP completo en una carpeta aparte.
2. Desde PowerShell abre esa carpeta y ejecuta .\Instalar.ps1. Detecta la instancia de FreesmLauncher por el identificador 10042926. Si hay más de una copia, indica la ruta con .\Instalar.ps1 -Minecraft 'C:\ruta\a\la\instancia\minecraft'
3. El instalador descarga Voxy de Modrinth y verifica las dos sumas SHA-512. Mantiene intactos Forge 47.4.20, Embeddium 0.3.31 y Oculus 1.8.0. Si PowerShell no permite ejecutar el script, usa la instalación manual.
4. Entra sin shaders la primera vez. En las opciones gráficas de Embeddium busca Voxy. Conserva 6 chunks de distancia normal. En una configuración nueva se solicitan 128 chunks de LOD y dos hilos de trabajo. Los ajustes existentes tienen prioridad.
5. Recorre terreno y vuelve sobre tus pasos. El cliente va guardando los chunks recibidos. No muestra zonas que el servidor aún no ha enviado ni actualiza entidades fuera de su alcance.

## Instalación manual

Copia Roxy-PW2-9.3.0-Forge47.4.20.jar en minecraft/mods/. Crea minecraft/mods/roxy/ y descarga en ella el archivo voxy-0.2.16-beta+1.21.11.jar desde https://modrinth.com/mod/voxy/version/H3w2nVdU . Aunque el nombre indica 1.21.11, es el archivo que necesita esta capa de compatibilidad para 1.20.1. Conserva el signo + y el nombre exacto. No uses otra versión ni lo coloques también en mods/. No combines este paquete con Distant Horizons, otro Roxy o Nvidium.

## Desinstalación

Cierra el juego y retira solamente los dos JAR indicados. Se conservan la configuración y los datos locales de Voxy. Los demás mods no necesitan cambios.

## Validación

En una copia con los 348 JAR originales de PW2 9.3.0, Java 17.0.15 y una RX 6600, se abrió un mundo local de prueba con distancia normal 6 y simulación 4. Voxy inicializó NormalRenderPipeline y su base local registró 3 677 898 bytes en el archivo de escritura al cerrar. No se probó una conexión al servidor real ni la compatibilidad de shaders. El importador de Distant Horizons avisó que no estaba disponible, lo que no impidió la creación de la caché propia de Voxy.
