# Matriz de gobierno de datos

## Objetivo
Asignar responsables y accesos.

## Procedimiento
Construcción de la matriz.

## Resultado
```
Matriz propuesta para Comercializadora Norte
```

## Análisis
| Dato | Finalidad | Responsable | Usuarios autorizados | Protección | Retención | Acción al finalizar |
|---|---|---|---|---|---|---|
| nombre | Atención y facturación | Gerencia comercial | Soporte, facturación | Roles | Relación y plazo legal | Eliminar o anonimizar |
| correo | Contacto | Gerencia comercial | Soporte | Roles y enmascaramiento | Relación comercial | Eliminar |
| telefono | Contacto | Gerencia comercial | Soporte | Roles | Relación comercial | Eliminar |
| rfc | Facturación | Finanzas | Facturación | Cifrado y roles | Plazo fiscal | Eliminar al vencer |
| edad | Estadística | Analítica | Analítica (rangos) | Vista | Mientras haya finalidad | Eliminar o agregar |
| ciudad | Estadística | Analítica | Soporte, analítica | Vista | Relación comercial | Anonimizar |
| codigo_postal | Región y domicilio fiscal | Finanzas | Facturación, analítica (región) | Generalización | Según finalidad | Eliminar o generalizar |

El DBA es custodio: implementa los controles, pero no decide las finalidades.

## Conclusión
El acceso debe depender de la función.
