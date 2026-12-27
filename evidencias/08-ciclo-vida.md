# Cancelación y ciclo de vida

## Objetivo
Identificar dónde puede haber copias.

## Procedimiento
Mapa de datos, sin ejecutar DELETE.

## Resultado
```
clientes
   ├── clientes_soporte (copia)
   ├── respaldos
   ├── réplicas
   ├── reportes
   ├── exportaciones
   └── sistemas externos
```

## Análisis
Borrar de una tabla no borra la información de toda la organización, porque puede seguir en clientes_soporte, respaldos, réplicas, registros de auditoría, reportes, archivos exportados y sistemas externos. Además, algunos datos podrían tener que conservarse por obligación legal. Eso lo decide el área responsable y el DBA aplica lo autorizado.

## Conclusión
Una cancelación debe considerar todas las copias.
