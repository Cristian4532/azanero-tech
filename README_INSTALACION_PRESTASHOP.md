# 📋 GUÍA DE INSTALACIÓN - AZAÑERO TECH para PrestaShop 8.x

> **Proyecto:** AZAÑERO TECH (Submarca: AC Tech Components)  
> **Propietario:** Cristian Daniel Azañero Capuñay  
> **Moneda:** Soles Peruanos (PEN - S/) | **Impuesto:** IGV 18% (Perú)  
> **Compatibilidad:** PrestaShop 8.0+ | PHP 8.1+ | MySQL 8.0+ / MariaDB 10.5+  

---

## 📦 CONTENIDO DEL PAQUETE

```
prestashop_azanero_tech/
├── index.html                              # Maqueta funcional (prototipo visual)
├── database/
│   └── prestashop_azanero_tech.sql         # Script SQL completo para phpMyAdmin
├── import/
│   └── productos_prestashop.csv            # CSV para importador nativo PrestaShop
└── README_INSTALACION_PRESTASHOP.md        # Esta guía
```

---

## 🚀 INSTALACIÓN RÁPIDA (3 PASOS)

### PASO 1: Importar Base de Datos (phpMyAdmin)

1. Accede a **phpMyAdmin** en tu servidor/hosting
2. Selecciona la base de datos de tu PrestaShop (ej: `prestashop_db`)
3. Pestaña **Importar** → **Seleccionar archivo** → `database/prestashop_azanero_tech.sql`
4. Configuración:
   - **Juego de caracteres:** `utf8mb4` (o `utf8mb4_unicode_ci`)
   - **Formato:** `SQL`
   - **Separador de consultas:** `;` (punto y coma)
5. Click **Continuar** / **Importar**

✅ **Verificación post-importación:**
```sql
-- Ejecuta en pestaña SQL para confirmar:
SELECT 'Productos' as tabla, COUNT(*) as total FROM ps_product WHERE active=1
UNION SELECT 'Categorías', COUNT(*) FROM ps_category WHERE active=1
UNION SELECT 'Marcas', COUNT(*) FROM ps_manufacturer WHERE active=1
UNION SELECT 'Stock', COUNT(*) FROM ps_stock_available WHERE id_shop=1;
-- Debe devolver: 8 productos, 7 categorías, 7 marcas, 8 stocks
```

---

### PASO 2: Importar Productos via CSV (Back-Office PrestaShop)

> **⚠️ IMPORTANTE:** El CSV usa **punto y coma (`;`)** como delimitador y codificación **UTF-8**.

1. En el Back-Office de PrestaShop ve a:
   **Parámetros Avanzados → Importar → Importar datos**

2. Configuración del formulario:
   - **Tipo de entidad:** `Productos`
   - **Archivo:** Selecciona `import/productos_prestashop.csv`
   - **Idioma:** `Spanish (Peru)` / `es-PE`
   - **Separador de campos:** `;` (punto y coma)
   - **Separador de valores múltiples:** `,` (coma)
   - **Codificación:** `UTF-8`
   - **Eliminar todos los productos antes de importar:** **NO** (a menos que sea instalación limpia)
   - **Usar la referencia del producto como clave:** **SÍ** (recomendado para evitar duplicados)
   - **Forzar ID:** **NO**

3. Click **Siguiente paso** → Mapeo de columnas (debe auto-detectarse):
   ```
   Columna 0  → ID
   Columna 1  → Activo (0/1)
   Columna 2  → Nombre
   Columna 3  → Categorías (x,y,z...)
   Columna 4  → Precio sin impuestos
   Columna 5  → ID regla de impuestos
   Columna 6  → En oferta (0/1)
   Columna 7  → Referencia #
   Columna 8  → Fabricante
   Columna 9  → Cantidad
   Columna 10 → Resumen
   Columna 11 → Descripción
   Columna 12 → Etiquetas (x,y,z...)
   ```

4. Click **Importar datos** → Esperar confirmación: **"8 productos importados correctamente"**

✅ **Verificación en Back-Office:**
   - **Catálogo → Productos**: Deben aparecer 8 productos con stock, precios y categorías
   - **Catálogo → Categorías**: 7 categorías con productos asignados
   - **Catálogo → Marcas**: 7 fabricantes activos

---

### PASO 3: Integrar Tema Visual (Child Theme)

> El archivo `index.html` es un **prototipo funcional** que replica la estructura de PrestaShop. Para usarlo como tema real:

#### 3.1 Crear Child Theme

```bash
# En tu instalación PrestaShop:
cd themes/
mkdir -p azanerotech/{assets,css,js,templates,_partials}
```

#### 3.2 Estructura mínima del Child Theme

```
themes/azanerotech/
├── config/
│   └── theme.yml                 # Configuración del tema (ver abajo)
├── assets/
│   ├── css/
│   │   └── theme.css             # Estilos extraídos de index.html
│   ├── js/
│   │   └── theme.js              # JS extraído de index.html
│   └── img/
│       └── logo.png              # Tu logo AZAÑERO TECH
├── templates/
│   ├── catalog/
│   │   ├── listing/
│   │   │   ├── product-list.tpl
│   │   │   └── product-thumbnail.tpl
│   │   └── _partials/
│   │       └── product-cover-thumbnails.tpl
│   ├── checkout/
│   │   └── cart.tpl
│   └── _partials/
│       ├── header.tpl
│       ├── footer.tpl
│       └── javascript.tpl
└── preview.png                   # Captura 400x300px del tema
```

#### 3.3 Archivo `config/theme.yml` (obligatorio)

```yaml
name: azanerotech
display_name: 'AZAÑERO TECH'
version: 1.0.0
description: 'Tema oficial AZAÑERO TECH - Componentes PC & Hardware. Compatible PrestaShop 8.x'
author:
  name: 'Cristian Daniel Azañero Capuñay'
  email: 'ventas@azanerotech.pe'
  url: 'https://azanerotech.pe'
meta:
  compatibility:
    from: 8.0.0
    to: ~
  available_layouts:
    layout-full-width:
      name: 'Ancho completo'
      description: 'Sin columnas laterales'
    layout-both-columns:
      name: 'Dos columnas'
      description: 'Columnas izquierda y derecha'
  global_settings:
    configuration_form:
      logo:
        max_width: 300
        max_height: 100
      favicon:
        max_width: 32
        max_height: 32
assets:
  use_parent_assets: true
  css:
    - id: theme.css
      path: assets/css/theme.css
      media: all
      priority: 100
  js:
    - id: theme.js
      path: assets/js/theme.js
      priority: 100
      attribute: async
hooks:
  custom_hooks:
    - name: 'displayAZANEROTechWhatsApp'
      title: 'Botón WhatsApp AZAÑERO TECH'
      description: 'Botón flotante WhatsApp Business en todas las páginas'
    - name: 'displayAZANEROTechInstagram'
      title: 'Enlace Instagram Shop'
      description: 'Enlace a Instagram Shop en header y footer'
```

#### 3.4 Activar Child Theme

1. Back-Office → **Mejoras → Temas y logotipo**
2. Click **Añadir nuevo tema** → Seleccionar carpeta `azanerotech`
3. Click **Usar este tema** → Confirmar
4. En **Configuración del tema** sube tu logo y favicon

#### 3.5 Módulos Requeridos (Instalar y Configurar)

| Módulo | Configuración Clave |
|--------|---------------------|
| **WhatsApp Business** (oficial o `whatsappchat`) | Número: `+51 999 999 999` | Mensaje predefinido: `"Hola, quiero información sobre componentes PC"` |
| **Instagram Shop** (`instagramfeed` / `sociallogin`) | Token de acceso Instagram Business | Mostrar en: Header, Footer, Product Page |
| **Google Analytics 4** (`ganalytics`) | ID de medición: `G-XXXXXXXXXX` | Enhanced Ecommerce: ON |
| **MercadoPago / Culqi / Yape** (Perú) | Credenciales de producción | Modo test: OFF en producción |

---

## 🔧 CONFIGURACIONES ADICIONALES REQUERIDAS

### 1. Moneda e Impuestos (Localización)

Back-Office → **Internacional → Localización → Monedas**
- Verificar: **Soles Peruanos (PEN)** - S/ - Tasa 1.000000 - Activa

Back-Office → **Internacional → Impuestos → Reglas de impuestos**
- Verificar: **IGV 18% Perú** → Asignada a Perú → Grupo "IGV 18% Productos"

### 2. Transportistas (Envíos Perú)

Back-Office → **Envío → Transportistas**
- Crear: **Olva Courier**, **Serpost**, **Shalom**, **Recojo en tienda (Lima)**
- Rangos de peso/precio según tu logística
- **Envío gratis** a partir de S/ 500 (opcional)

### 3. Métodos de Pago (Perú)

Back-Office → **Pago → Métodos de pago**
- **MercadoPago** (tarjetas, Yape, Plin, efectivo)
- **Culqi** (tarjetas, Yape, agentes)
- **Transferencia Bancaria** (BCP, BBVA, Interbank, Scotiabank)
- **Contraentrega** (solo Lima Metropolitana)

### 4. SEO y URLs Amigables

Back-Office → **Parámetros de la tienda → Tráfico y SEO → SEO y URLs**
- **URLs amigables:** SÍ
- **Redirección canónica:** 302 (temporal) o 301 (permanente)
- **Formato de enlaces:**
  - Producto: `{category:/}{id}-{rewrite}.html`
  - Categoría: `{id}-{rewrite}`
  - Fabricante: `{id}-{rewrite}`

### 5. Correos Electrónicos

Back-Office → **Parámetros Avanzados → Email**
- **Servidor SMTP:** `smtp.tuproveedor.pe` (ej: Google Workspace, Zoho, cPanel)
- **Puerto:** 587 (TLS) o 465 (SSL)
- **Autenticación:** SÍ
- **Email remitente:** `ventas@azanerotech.pe`
- **Nombre remitente:** `AZAÑERO TECH`

---

## ✅ CHECKLIST DE VERIFICACIÓN FINAL

| Ítem | Verificación | Estado |
|------|--------------|--------|
| **Base de datos** | 8 productos, 7 categorías, 7 marcas, stock sincronizado | ☐ |
| **Precios** | Precio sin IGV en BD × 1.18 = Precio final web (ej: 1270.34 × 1.18 = 1499.00) | ☐ |
| **SKUs** | AZA-CPU-001, AZA-GPU-001, AZA-MOB-001, AZA-RAM-001, AZA-SSD-001, AZA-PSU-001, AZA-CAS-001, AZA-CLR-001 | ☐ |
| **Categorías** | Cada producto en su categoría + raíz "Componentes PC" | ☐ |
| **Marcas** | AMD, NVIDIA, ASUS, Corsair, Samsung, NZXT, Arctic vinculadas | ☐ |
| **Ofertas** | 4 productos con precio anterior (RTX 4070, RAM, Fuente, AIO) | ☐ |
| **Imágenes** | Placeholders en BD; subir imágenes reales vía Back-Office | ☐ |
| **Stock** | Cantidades coinciden: 15, 8, 12, 25, 20, 18, 10, 14 | ☐ |
| **Tema hijo** | `themes/azanerotech/` activo y funcional | ☐ |
| **WhatsApp** | Botón flotante + header + footer + checkout | ☐ |
| **Instagram** | Enlace Shop en header + footer | ☐ |
| **SSL/HTTPS** | Certificado válido, HSTS activado | ☐ |
| **Backups** | Programados diarios (BD + archivos) | ☐ |

---

## 🐛 SOLUCIÓN DE PROBLEMAS COMUNES

### Error: "Duplicate entry" al importar SQL
```sql
-- El script usa INSERT IGNORE, pero si persiste:
DELETE FROM ps_product WHERE reference IN ('AZA-CPU-001','AZA-GPU-001','AZA-MOB-001','AZA-RAM-001','AZA-SSD-001','AZA-PSU-001','AZA-CAS-001','AZA-CLR-001');
DELETE FROM ps_category WHERE id_category BETWEEN 1 AND 7;
DELETE FROM ps_manufacturer WHERE id_manufacturer BETWEEN 1 AND 7;
-- Luego re-importar
```

### Error: "Invalid CSV encoding" al importar CSV
- Abrir `productos_prestashop.csv` en **VS Code** / **Notepad++**
- **File → Save with Encoding → UTF-8 with BOM** (o UTF-8 sin BOM)
- Verificar que el delimitador sea `;` y no `,`

### Productos no aparecen en Front-Office
1. Verificar: **Catálogo → Productos → Activo = Sí**
2. Verificar: **Cantidades → Stock > 0** y "Depende del stock" = Sí
3. Verificar: **Asociaciones → Categorías** tiene al menos una marcada
4. Regenerar: **Parámetros Avanzados → Rendimiento → Limpiar caché**

### Precios muestran "0.00" o incorrectos
- Verificar: `ps_product.price` = precio SIN impuestos
- Verificar: `ps_product_shop.price` = mismo valor
- Verificar: Regla de impuestos (ID 1) asignada al producto
- Verificar: Moneda por defecto = PEN (ID 1)

### WhatsApp no abre en móvil
- Verificar formato: `https://wa.me/51999999999?text=...`
- Código país Perú: `51` (sin + ni 00)
- Probar en navegador desktop primero

---

## 📞 SOPORTE Y CONTACTO

| Canal | Detalle |
|-------|---------|
| **WhatsApp Business** | `+51 999 999 999` (asesoría técnica) |
| **Email** | `ventas@azanerotech.pe` |
| **Documentación PrestaShop** | https://devdocs.prestashop.com/8.0/ |
| **Foro PrestaShop ES** | https://www.prestashop.com/forums/forum/12-spanish/ |

---

## 📝 CHANGELOG

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 1.0.0 | 2025-01-15 | Versión inicial: 8 productos, 7 categorías, 7 marcas, SQL + CSV + HTML prototype + Child Theme guide |

---

## ⚖️ LICENCIA Y USO

Este proyecto fue desarrollado para el **Curso de Comercio Electrónico - IESTP Argentina** bajo la tutela de la **Docente María Adelaida Mamani Pelinco**.

**Uso educativo y comercial permitido** para AZAÑERO TECH (Cristian Daniel Azañero Capuñay).

Queda prohibida la reventa o distribución del código como plantilla genérica sin autorización.

---

> **Última actualización:** 15 de Enero 2025  
> **Generado por:** Arquitecto Senior de Comercio Electrónico / Full-Stack Developer  
> **Compatible con:** PrestaShop 8.x, PHP 8.1+, MySQL 8.0+/MariaDB 10.5+