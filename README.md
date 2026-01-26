📄 Gestor de Pólizas – COBOL

Descripción general

Este proyecto es un gestor de pólizas desarrollado en COBOL, diseñado para simular un sistema básico de administración de pólizas de seguros mediante consola.

La aplicación permite realizar operaciones habituales como el registro, consulta y eliminación de pólizas, así como la validación de datos del cliente, aplicando una estructura modular y organizada, alineada con prácticas tradicionales de desarrollo en entornos empresariales.

Funcionalidades principales:

- Registro de nuevas pólizas

- Validación de DNI del cliente

- Comprobación de existencia de pólizas

Visualización de pólizas:

- Todas las pólizas

- Pólizas asociadas a un cliente concreto

- Eliminación de pólizas existentes

- Menú interactivo por consola

Arquitectura y estructura del proyecto:

El proyecto está organizado de forma modular, separando responsabilidades en distintos programas COBOL, lo que facilita el mantenimiento y la escalabilidad.

Archivos principales

main.cob
Punto de entrada de la aplicación. Gestiona el flujo principal y el menú de opciones.

evaluate_option.cob
Evalúa la opción seleccionada por el usuario y redirige al módulo correspondiente.

pide_datos.cob
Solicita y valida los datos introducidos por el usuario.

comprueba_dni.cob
Verifica la validez del DNI del cliente.

registrar_poliza.cob
Registra una nueva póliza en el sistema.

comprueba_poliza.cob
Comprueba la existencia de una póliza antes de operar sobre ella.

ver_polizas.cob
Muestra el listado completo de pólizas.

mostrar_polizas_cliente.cob
Muestra las pólizas asociadas a un cliente específico.

delete_poliza.cob
Elimina una póliza existente del sistema.

Flujo de funcionamiento

El usuario accede al menú principal

Selecciona la acción deseada

El sistema valida los datos necesarios (DNI, póliza)

Se ejecuta la operación correspondiente

Se muestra el resultado por consola

Tecnologías utilizadas:

- COBOL

- Programación estructurada

- Aplicación de modularidad y separación de responsabilidades

- Entrada y salida de datos por consola
