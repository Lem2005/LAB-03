# LAB-03 Privacidad, cumplimiento y gobierno de los datos

## 1. Introducción
Una base de datos puede estar bien protegida y aun así tener problemas de privacidad si guarda datos de más, los usa para otra cosa o nunca los elimina.

## 2. Inventario de datos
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
## 3. Finalidades
Soporte usa nombre, correo y teléfono. Facturación usa nombre, RFC y datos fiscales. Analítica solo necesita datos agregados. El DBA administra, pero eso no le permite usar los datos para cualquier fin.

## 4. Minimización
Soporte no necesita RFC, edad ni código postal, por eso su tabla tiene solo id, nombre, correo y teléfono. Para analítica basta con ciudad y rangos de edad, lo que expone menos que la tabla completa.

## 5. Control de acceso
El rol analista solo consulta la vista v_analitica_clientes. No puede leer clientes ni ver nombre, correo o RFC. Apliqué minimización y mínimo privilegio. La vista no agrega por sí sola, y en grupos muy pequeños alguien podría ser reconocido.

## 6. Derechos ARCO
- Acceso: se localiza con un SELECT. La organización además debe informar finalidades, origen, a quién se transfieren y cómo ejercer sus derechos.
- Rectificación: se corrige solo el dato erróneo, con solicitud autorizada y registro de quién lo cambió. Al probarlo, clientes_soporte conservó el correo anterior, así que las copias también se deben actualizar.
- Cancelación: hay que revisar copias, respaldos y sistemas externos antes de borrar.
- Oposición: no siempre implica borrar todo. Se pueden conservar los datos necesarios para la relación o por obligación y dejar de usarlos para otra finalidad, con una marca de exclusión o vistas filtradas. La decisión no es solo del DBA porque tiene implicaciones jurídicas.

La trazabilidad importa porque permite demostrar quién hizo cada cambio y cuándo.

## 7. Retención
El plazo se define según la finalidad y las obligaciones legales, y se documenta. No debe ser indefinido.

## 8. Gobierno de datos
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

## 9. Evaluación integral
Los riesgos principales son el acceso amplio de analítica, las copias reales en desarrollo, el uso de correos en marketing sin finalidad documentada y la falta de retención.

## 10. Conclusiones
Aprendí que la seguridad protege el dato y la privacidad pregunta si debo tenerlo, para qué y por cuánto tiempo.

## Controles técnicos y administrativos
```
Medida | Técnico | Administrativo
Roles de PostgreSQL | X |
Política de retención |  | X
Cifrado de datos | X |
Procedimiento ARCO |  | X
Vista limitada | X |
Clasificación de información |  | X
Registro de auditoría | X | X (hay que definir quién lo revisa)
Política de control de acceso |  | X (se aplica con controles técnicos)
```

## Preguntas de reflexión
1. No. Puede ser segura y aun así usar datos sin finalidad válida.
2. Porque cada persona ve solo lo que necesita y hay menos exposición.
3. Porque es una decisión del negocio y tiene implicaciones legales.
4. Porque para probar normalmente bastan datos ficticios o anonimizados.
5. Porque suele tener menos controles y más personas con acceso.
6. Porque todo dato debe tener un final definido, no solo un inicio.
7. El diseño decide qué se guarda, quién lo ve y cómo se elimina.
8. Roles, vistas, cifrado, TLS, enmascaramiento, auditoría y respaldos protegidos.
9. Dónde están los datos y sus copias, cómo identificar al titular, qué está autorizado y qué plazos aplican.
10. DBA: controles técnicos. Responsable de privacidad: coordina solicitudes y políticas. Jurídico: interpreta la ley. Propietario: decide el uso y quién accede.

## Verificación final
- Seguridad protege la información; privacidad cuida que su tratamiento sea adecuado para la persona.
- No se deben usar todos los datos para cualquier propósito, solo para finalidades definidas e informadas.
- Guardar más aumenta el riesgo y el costo.
- ARCO implica poder localizar, corregir, eliminar o excluir datos.
- La conservación indefinida agranda el daño de una filtración.
- El propietario de los datos decide la finalidad junto con privacidad y jurídico.
- El DBA implementa controles y escala las decisiones legales.
