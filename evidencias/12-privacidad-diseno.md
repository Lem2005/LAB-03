# Privacidad por diseño

## Objetivo
Evaluar un diseño de tabla.

## Procedimiento
Análisis del CREATE TABLE propuesto.

## Resultado
```
Diseño que guarda muchos datos 'por si se necesitan'.
```

## Análisis
- Problemas: exceso de datos, todo en TEXT, sin llave primaria clara, sin finalidad ni controles.
- Principio ignorado: minimización (y finalidad).
- Preguntaría: ¿para qué es cada dato?, ¿quién lo usa?, ¿cuánto se guarda?, ¿es obligatorio?
- Eliminaría: salario, estado_civil, ocupacion y los campos sin definir. También edad si ya hay fecha_nacimiento.
- Requieren justificación: fecha_nacimiento, direccion, rfc y salario si alguien insiste en guardarlo.
- Por defecto: acceso denegado salvo permiso, campos opcionales vacíos, vistas limitadas y sin marketing hasta que esté autorizado.

## Conclusión
La privacidad se decide desde el diseño.
