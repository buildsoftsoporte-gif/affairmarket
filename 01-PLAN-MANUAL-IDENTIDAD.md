# Affair Market — Plan del Manual de Identidad
Fecha: 2026-07-28 · Documento 2 de la planeación · Depende de `00-PLAN-BRANDING.md`

---

## Nota de alcance (importante)

La cotización firmada dice: *"Manual de marca en PDF (máximo 3 páginas adicionales + portada)"*. Eso es un **mini-manual / brand sheet**, no un manual completo (un manual real son 20–40 páginas).

Propuesta para no incumplir ni entregar de menos:

| Entregable | Qué es | Dónde vive |
|---|---|---|
| **Brand Sheet PDF** (portada + 3 pp.) | El resumen ejecutivo: logo, paleta, tipografía, usos prohibidos. Lo que se comparte con terceros. | PDF — lo contratado |
| **Sistema completo** | Todos los componentes, variantes, tokens, escalas, mockups | Archivo Figma — también contratado, sin límite de páginas |
| **Tokens CSS** | Variables de diseño listas para la landing | Repositorio del sitio |

Así el PDF cumple el contrato al pie de la letra y el sistema completo vive en Figma, que es donde realmente se usa. Sin trabajo extra, solo distribuido bien.

---

## 1. Referentes

### De búsqueda (Awwwards / Behance)
La búsqueda automática devolvió principalmente páginas de listado. Los casos concretos con nombre y que valen la pena revisar:

- **DabbaDrop** (Awwwards) — suscripción de comida entregada en latas reutilizables. Modelo de suscripción explicado con claridad y estética cálida, no corporativa. El más cercano a lo que necesitamos.
- **Weezy** — supermercado a domicilio, jerarquía de producto muy limpia.
- **Burek** — pedido self-service, buen manejo de flujo de compra.
- **Farm Box Delivery** (tu referente original) — se mantiene como **benchmark de estructura**: explicación de suscripción, métodos de pago, T&C y logística. No como referente estético.

### Rutas de búsqueda manual para Fase 1
Vale más media hora navegando estas rutas que veinte búsquedas automáticas:
- `awwwards.com/inspiration_search/food-drink/`
- `behance.net/search/projects/grocery visual identity`
- `behance.net/search/projects/food brand identity`
- Buscar específicamente: *"despensa"*, *"canasta"*, *"mercado"* en Behance LatAm — hay muy poco bien hecho, y ahí está la oportunidad.

### Referentes de categoría (de conocimiento, a verificar visualmente)
Marcas que resuelven bien el problema "producto popular, percepción premium": despensas de barrio con identidad editorial, cooperativas agrícolas europeas, y marcas de canasta orgánica que usan serif + crema en vez de verde-neón. El patrón repetido: **serif editorial + fondo cálido + fotografía honesta de producto real**.

### Anti-referentes (qué NO hacer)
- Verde brillante + amarillo → D1, Ara, mercados campesinos genéricos. Nos vuelve invisibles y baja el precio percibido.
- Dorado metálico, monedas, flechas ascendentes → código de "gana dinero fácil". Mata la credibilidad del modelo de referidos.
- Ilustración plana genérica tipo Corporate Memphis.
- Fotografía de stock con familias sonrientes. En este modelo la credibilidad es el activo; una foto falsa la destruye.

---

## 2. Sistema de color — especificación completa

### Paleta principal (aprobada)

| Token | Hex | RGB | Uso |
|---|---|---|---|
| `--verde-profundo` | `#1F3A2E` | 31, 58, 46 | Base de marca, logo, headers, footer |
| `--oliva` | `#4A5D3A` | 74, 93, 58 | Secundario, ilustración, fondos de sección |
| `--crema` | `#F4EFE4` | 244, 239, 228 | **Fondo dominante** del sistema |
| `--terracota` | `#B85C38` | 184, 92, 56 | CTA de compra del combo |
| `--cobre` | `#A97142` | 169, 113, 66 | Módulo de beneficios, iconografía, detalles |
| `--carbon` | `#1A1815` | 26, 24, 21 | Texto principal |

### Neutrales de apoyo (a definir en Fase 2)
Escala derivada del crema y el carbón: `--crema-100` a `--carbon-900`, 7 pasos. Necesaria para bordes, estados deshabilitados, y fondos de tarjeta.

### Semánticos (a definir en Fase 2)
Éxito, advertencia, error. Deben derivarse de la paleta, no importarse de Bootstrap. La advertencia es especialmente crítica: se usa para "si no compras esta quincena pierdes tus puntos" y debe leerse como información honesta, no como alarma.

### Especificaciones a producir por color
Cada color se entrega con **HEX, RGB, CMYK y Pantone** (es lo cotizado). El CMYK y Pantone se calculan para impresión de empaque y material físico del combo.

### Validación obligatoria
- Contraste WCAG AA (4.5:1 texto normal, 3:1 texto grande) en todas las combinaciones usadas.
- Punto de riesgo conocido: **terracota `#B85C38` sobre crema `#F4EFE4`** queda justo en el límite para texto pequeño. Se usa para botones con texto blanco encima, no como color de texto sobre crema.
- Prueba en escala de grises: la jerarquía debe sobrevivir sin color.

### Reglas de proporción
Regla 60/30/10 adaptada:
- 60% crema (fondo)
- 30% verde profundo (estructura, texto de marca)
- 10% terracota + cobre (acción y beneficio)

El acento nunca domina. Un CTA terracota por pantalla visible.

---

## 3. Tipografía

### Candidatos a evaluar en Fase 2

**Títulos (serif editorial)** — el serif es el mayor atajo a percepción premium y ningún competidor colombiano del sector lo usa:
| Fuente | Carácter | Nota |
|---|---|---|
| **Fraunces** | Serif variable, con "wonk" ajustable. Cálida, agrícola, contemporánea | Recomendada. Variable = un solo archivo, buen peso |
| **Instrument Serif** | Alto contraste, muy editorial | Más elegante, menos cálida |
| **Bitter** | Slab serif, robusta | Más "honesta/rural", menos premium |

**Texto (sans neutral)**:
| Fuente | Nota |
|---|---|
| **Inter** | Máxima legibilidad en móvil, soporte completo de español, variable |
| **Public Sans** | Alternativa con más personalidad |

Todas Google Fonts / open source → **sin costo de licencia para el cliente**, punto relevante en un proyecto de $800.000.

### Criterios de decisión
1. Soporte completo de acentos y ñ.
2. Legibilidad a 14px en móvil (el tráfico llega por WhatsApp).
3. Peso del archivo — presupuesto de performance de landing: < 150kb JS, fuentes precargadas solo el peso crítico.
4. Que el serif no se caiga en tamaños pequeños.

### Escala tipográfica a producir
Escala fluida con `clamp()`, no tamaños fijos:
```css
--text-xs   : clamp(0.75rem, ...)
--text-base : clamp(1rem, 0.92rem + 0.4vw, 1.125rem)
--text-lg   :
--text-xl   :
--text-2xl  :
--text-hero : clamp(2.5rem, 1rem + 6vw, 5.5rem)
```
Más: line-height por nivel, letter-spacing (los serif en display necesitan tracking negativo), y ancho máximo de línea (65–75 caracteres).

### Jerarquía a documentar
H1 / H2 / H3 / body / body-small / caption / label / número (la calculadora de referidos necesita un estilo numérico propio, tabular).

---

## 4. Logo

### Proceso
1. **Bocetos en B/N** — si no funciona en negro sobre blanco, no funciona. Sin color hasta que la forma esté resuelta.
2. **3 rutas** presentadas al cliente (ver `00-PLAN-BRANDING.md` §3): monograma "am", wordmark tipográfico puro, marca + símbolo de canasta.
3. **Refinamiento** de la elegida.
4. **Construcción** de variantes y reglas.

### Nombre — CERRADO 2026-07-28
**"Affair Market" es fijo.** Se mantiene la lectura `affair MARKET` (minúscula + versalitas) que ya existe en los documentos.

Consecuencia para el diseño: como el nombre no se puede cambiar, el trabajo tipográfico tiene que **desactivar la connotación coloquial de "affair"** y anclarla a lo doméstico. Se logra por contexto visual, no por explicación: serif cálido (no de moda/lujo), verde profundo (no rojo ni negro), y el término "MARKET" con peso suficiente para que la lectura dominante sea *mercado*. El isotipo debe ser inequívocamente de alimento — canasta, grano u hoja.

### Entregables del logo
- Logo principal (vertical)
- Versión horizontal (para header web y firma de correo)
- Monograma / isotipo (favicon, avatar de WhatsApp Business, sello de empaque)
- Versión monocromática positiva y negativa
- Versión de una sola tinta (para impresión barata en caja de cartón — **relevante, el combo se entrega en caja**)

### Reglas a documentar
- Área de protección (medida en unidades del propio logo, no en px)
- Tamaño mínimo impreso y digital
- Usos correctos sobre cada color de la paleta
- **Usos prohibidos**: deformar, rotar, cambiar colores, aplicar sombra, poner sobre foto sin capa de contraste, encerrar en formas ajenas
- Convivencia con marcas de producto (Diana, Águila Roja) en la ficha del combo

### Formatos de entrega
SVG, AI, PDF vectorial, PNG con transparencia en 3 tamaños, favicon (ICO + SVG + 180px Apple touch).

---

## 5. Iconografía

- **Estilo:** lineal, grosor 1.5–2px, esquinas ligeramente redondeadas. Coherente con el trazo del logo elegido.
- **Color:** cobre `#A97142` por defecto sobre crema; verde profundo en contextos de estructura.
- **Set mínimo a producir (~14 iconos):** cobertura/ubicación, camión de entrega, calendario quincenal, canasta, puntos/estrella, referido/personas, pago, WhatsApp, garantía/escudo, sustitución/intercambio, reloj, check, alerta, chevron.
- **Base:** partir de una librería open source (Lucide o Phosphor) y ajustar el trazo a la marca. No dibujar 14 iconos desde cero — no está presupuestado y no aporta.

---

## 6. Fotografía y estilo visual

Regla central: **fotografía real del combo, siempre**. En un modelo de referidos, la credibilidad es el producto. Una foto de stock la destruye.

- **Dirección:** luz natural lateral, fondo crema o superficie de madera clara, producto ordenado sin ser estéril. Debe parecer una mesa de casa, no un catálogo.
- **Tomas requeridas:** combo completo desplegado (hero), detalle de 3–4 productos, caja cerrada con marca aplicada, momento de entrega.
- **Tratamiento:** sin filtros saturados, sin viñeteado, temperatura ligeramente cálida.
- **Textura:** grano sutil de papel en fondos y separadores — refuerza lo artesanal y aleja del look "supermercado fluorescente".
- **Bloqueado:** stock de familias sonrientes, manos sosteniendo billetes, gráficas de crecimiento.

*Pendiente decisión #4: ¿existen fotos reales o hay que producirlas? Afecta cronograma.*

---

## 7. Tono de voz

A desarrollar en Fase 2 con `brand-voice` + `humanizalo`. Marco:

- **Atributos:** claro, directo, cálido, sin adornos. Cercano sin ser informal de más.
- **Tensión a resolver:** el modelo de referidos empuja al lenguaje de hype ("¡gana sin límites!"). La marca debe ir en dirección contraria: la transparencia *es* el diferenciador. Decir las condiciones antes de que las pregunten.
- **Léxico prohibido:** inversión, rentabilidad, ingreso garantizado, oportunidad única, cupos limitados falsos, proyecciones de ganancia.
- **Léxico propio:** beneficio, recompensa, referido, afiliado, quincena, combo, cobertura.
- **Entregable:** 10 frases modelo aplicadas a situaciones reales (hero, CTA, error de cobertura fuera de zona, recordatorio de compra quincenal, confirmación de pago de beneficio, FAQ).

---

## 8. Mockups a producir

Los mockups son lo que vende el manual. Lista mínima:

| Mockup | Por qué |
|---|---|
| **Caja del combo con marca aplicada** | Es el punto de contacto físico más importante. La caja llega a la casa. |
| **Sticker / sello de sellado** | Barato de producir, alto impacto percibido |
| Landing en móvil (mano sosteniendo teléfono) | El tráfico llega por WhatsApp |
| Landing en desktop | Presentación al cliente |
| Perfil de WhatsApp Business + avatar | Canal primario de adquisición |
| Tarjeta de referido (física o digital) | Herramienta central del modelo de negocio |
| Post de Instagram (3 formatos) | Contenido orgánico |
| Bolsa o cinta de empaque | Extiende la marca al momento de entrega |

**DECISIÓN 2026-07-28: los mockups los produce Germán.** Mi entregable para este bloque son las **especificaciones**, no las piezas: para cada mockup, medidas, ubicación del logo, área de protección aplicada, colores permitidos en esa superficie y qué se prohíbe. El logo vectorial (SVG/AI) se entrega listo para aplicar.

---

## 9. Estructura del Brand Sheet PDF (portada + 3 páginas)

**Portada** — logo sobre verde profundo, nombre, "Manual de Identidad", fecha, versión.

**Página 1 — Marca**
Logo principal · variantes (horizontal, monograma, mono) · área de protección · tamaño mínimo · usos prohibidos (4 ejemplos tachados).

**Página 2 — Color y Tipografía**
Paleta con HEX/RGB/CMYK/Pantone · regla de proporción 60/30/10 · familias tipográficas con muestra · jerarquía H1–caption.

**Página 3 — Aplicación y Voz**
Iconografía (set) · estilo fotográfico (3 ejemplos) · tono de voz (atributos + 4 frases modelo) · 2 mockups clave.

Todo lo demás (tokens, componentes, escalas completas, resto de mockups) → Figma.

---

## 10. Secuencia de trabajo

| # | Paso | Skill | Salida |
|---|---|---|---|
| 1 | Revisión de referentes (Awwwards, Behance, LatAm) | manual + `ui-ux-pro-max` | Moodboard, 12–15 referencias |
| 2 | Brief de marca: propósito, atributos, personalidad | `brand` | 1 página, aprobada antes de dibujar |
| 3 | Exploración de logo, 3 rutas en B/N | `banana` + vectorización | 3 propuestas |
| 4 | **Gate: cliente elige ruta** | — | Decisión firmada |
| 5 | Refinamiento + variantes + reglas | — | SVG/AI completos |
| 6 | Sistema de color: neutrales, semánticos, CMYK/Pantone, contraste | `ui-ux-pro-max` + `design-system` | Tokens |
| 7 | Tipografía: elección, escala, jerarquía | `ui-ux-pro-max` | Escala CSS |
| 8 | Iconografía sobre base open source | — | 14 SVG |
| 9 | Tono de voz + 10 frases modelo | `brand-voice` + `humanizalo` | Documento |
| 10 | Mockups | `banana` | 8 piezas |
| 11 | Librería en Figma | `figma-generate-library` | Archivo editable |
| 12 | Maquetación del Brand Sheet PDF | — | PDF final |

**Gate único de aprobación en el paso 4.** Si el cliente cambia de ruta de logo después del paso 5, cuenta como ronda de revisión.

---

## 11. Riesgos de esta fase

1. **Sin fotos reales del combo**, los mockups y la landing pierden el activo principal. Es el riesgo #1 y sigue abierto.
2. **El límite de 3 páginas del PDF** puede generar expectativa de "manual completo". Se aclara por escrito al entregar el brief (paso 2).
3. ~~Indecisión sobre el nombre~~ — **cerrado**, "Affair Market" es fijo.
4. **Pantone** requiere validación con el proveedor de impresión de la caja. Si no hay proveedor definido, se entregan valores de referencia con esa advertencia.
5. **Coordinación de mockups.** Como los produce Germán, el paso 10 deja de ser producción y pasa a ser entrega de especificaciones + revisión. Acorta el cronograma, pero exige que el logo vectorial esté cerrado antes.
