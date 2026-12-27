# Evaluación integral

## Objetivo
Identificar riesgos del escenario.

## Procedimiento
Análisis del caso.

## Resultado
```
Empresa con 50,000 clientes, acceso amplio, copias de desarrollo y sin política de retención.
```

## Análisis
| Problema | Principio afectado | Riesgo | Control propuesto |
|---|---|---|---|
| Analítica consulta la tabla completa | Proporcionalidad | Exposición de datos | Vista agregada y rol propio |
| Analítica ve nombre y correo | Minimización | Identificación innecesaria | Quitar identificadores |
| Analítica ve el RFC | Necesidad | Uso indebido | Solo facturación |
| 12 años de datos | Retención | Fuga mayor | Plazos y depuración |
| Sin política de retención | Responsabilidad | Conservación indefinida | Política aprobada |
| Desarrollo recibe copias completas | Finalidad | Fuga desde desarrollo | Datos ficticios |
| Datos reales en desarrollo | Minimización | Exposición a terceros | Anonimizar antes de copiar |
| Marketing usa correos | Finalidad y consentimiento | Reclamos y sanciones | Revisar base jurídica y permitir oposición |
| Sin documentación de finalidades | Información | No se puede justificar el uso | Catálogo de datos |
| Todo analítica tiene acceso | Mínimo privilegio | Abuso interno | Permisos por función |
| Sin trazabilidad descrita | Responsabilidad | No saber quién consultó | Auditoría |

## Conclusión
Los problemas son técnicos y administrativos.
