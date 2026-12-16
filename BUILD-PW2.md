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

