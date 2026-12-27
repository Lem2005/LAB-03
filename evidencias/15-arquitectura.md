# Arquitectura de datos protegidos

## Objetivo
Separar datos por finalidad.

## Procedimiento
Diseño conceptual.

## Resultado
```
                 BASE DE DATOS
        ┌──────────────┼──────────────┐
    Operación       Analítica      Auditoría
        │              │              │
  Datos necesarios  Datos agregados  Quién, qué y cuándo
```

## Análisis
- Acceso: un rol por función, sin permisos por defecto.
- Minimización: tablas o vistas solo con lo necesario.
- Información sensible: cifrado del RFC y TLS.
- Retención: revisión periódica según fecha_alta y el fin de la relación.
- Trazabilidad: registro de cambios y accesos.
- Eliminación: procedimiento que incluya copias, réplicas y exportaciones.
- Solicitudes ARCO: registro de cada solicitud, verificación de identidad y autorización.

## Conclusión
Separar por finalidad reduce la exposición.
