# Inventario y finalidad de los datos

## Objetivo
Relacionar cada dato con una finalidad.

## Procedimiento
Revisión de la tabla clientes.

## Resultado
```
Campo | Dato personal | Finalidad | Necesario | Nivel de acceso | Retención propuesta
id | Sí, al vincularse con la persona | Identificar el registro | Sí | DBA y sistemas | Mientras exista el registro
nombre | Sí | Atención y facturación | Sí | Soporte, facturación | Relación comercial y plazos legales
correo | Sí | Contacto | Sí | Soporte | Relación comercial
telefono | Sí | Contacto | Opcional | Soporte | Relación comercial
rfc | Sí | Facturación | Solo si se factura | Facturación | Plazo fiscal aplicable
edad | Sí, combinado con otros | Estadística | Cuestionable | Analítica en rangos | Mientras haya finalidad
ciudad | Sí, combinado con otros | Estadística y atención | Sí | Analítica agregada | Relación comercial
codigo_postal | Sí, combinado con otros | Región y domicilio fiscal | Según el caso | Facturación, analítica por región | Según finalidad
fecha_alta | Sí, vinculado a la persona | Antigüedad y control de retención | Sí | DBA y sistemas | Mientras exista el registro
```

## Análisis
- id: permite relacionar registros sin usar el nombre.
- nombre y correo: sin ellos no se puede atender al cliente.
- telefono: ayuda a contactar, pero puede ser opcional.
- rfc: solo se justifica para facturar.
- edad: la estadística se puede hacer con rangos.
- ciudad y codigo_postal: sirven para analizar por zona, de forma agregada.
- fecha_alta: ayuda a aplicar la retención.

Los plazos son una propuesta; los debe confirmar el área jurídica.

## Conclusión
Cada dato debe tener una finalidad, un acceso y un plazo.
