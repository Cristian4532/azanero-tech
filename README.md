# 🛍️ Azañero Tech - E-commerce de Componentes PC

> **Tienda online de componentes de computadora y hardware de alto rendimiento**  
> Fundada por **Cristian Daniel Azañero Capuñay** - Comercio Electrónico (IESTP Argentina)

[![Vercel Deploy](https://img.shields.io/badge/Deploy-Vercel-black?logo=vercel)](https://vercel.com)
[![PrestaShop 8.x](https://img.shields.io/badge/PrestaShop-8.x-orange?logo=prestashop)](https://prestashop.com)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## 📋 Descripción

**Azañero Tech** es una tienda online especializada en componentes de computadora y hardware de alto rendimiento para gamers, creadores de contenido y profesionales. La plataforma implementa un modelo de **comercio conversacional** vía WhatsApp Business, permitiendo asesoría experta y cierre de ventas directo.

### ✨ Características Principales

- 🎮 **Catálogo de 9 productos** premium (GPU, CPU, RAM, SSD, PSU, Motherboard, Laptops)
- 💬 **Comercio Conversacional** - Cierre de ventas vía WhatsApp Business
- 🛒 **Carrito lateral** con cálculo automático de IGV (18%) y envío
- 🔍 **Búsqueda en tiempo real** con sugerencias inteligentes
- 🎯 **Filtros avanzados** por categoría, marca y rango de precio
- 🌙 **Tema oscuro/claro** con persistencia en localStorage
- 📱 **100% Responsivo** - PC (3 columnas), Laptop (2), Móvil (1)
- ♿ **Accesibilidad completa** - ARIA labels, navegación por teclado, screen readers
- 🌙 **Modo oscuro automático** según preferencia del sistema

---

## 🏗️ Arquitectura del Proyecto

```
prestashop_azanero_tech/
├── index.html                    # Página principal (entrada)
├── vercel.json                   # Configuración Vercel
├── .gitignore                    # Archivos ignorados por Git
├── README.md                     # Este archivo
├── assets/
│   ├── css/
│   │   └── styles.css            # Estilos principales (12KB minified)
│   ├── js/
│   │   └── app.js                # Lógica de la aplicación (45KB)
│   └── img/
│       ├── rtx-5060ti.jpg
│       ├── ram-kingston-ddr5.jpg
│       ├── intel-core-ultra5.jpg
│       ├── amd-ryzen-7800x3d.jpg
│       ├── asus-b650e.jpg
│       ├── samsung-990-pro.jpg
│       ├── corsair-rm850e.jpg
│       ├── lenovo-legion-pro5.jpg
│       └── asus-rog-strix-g16.jpg
├── database/
│   └── prestashop_azanero_tech.sql    # Script SQL para PrestaShop 8.x
├── import/
│   └── productos_prestashop.csv       # CSV para importador nativo PrestaShop
└── README.md
```

---

## 🚀 Despliegue en Vercel

### Opción 1: Desde GitHub (Recomendado)

1. Sube este repositorio a GitHub
2. Conecta tu repositorio en [Vercel Dashboard](https://vercel.com/dashboard)
3. Vercel detectará automáticamente la configuración estática
4. ¡Deploy automático en `https://tu-proyecto.vercel.app`!

### Opción 2: Vercel CLI

```bash
# Instalar Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

### Configuración `vercel.json`

```json
{
  "version": 2,
  "builds": [{ "src": "index.html", "use": "@vercel/static" }],
  "routes": [
    { "src": "/", "dest": "/index.html" },
    { "src": "/(.*)", "dest": "/$1" }
  ],
  "cleanUrls": true,
  "trailingSlash": false
}
```

---

## 🗄️ Base de Datos PrestaShop 8.x

### Instalación

```bash
# 1. Importar SQL en phpMyAdmin / MySQL
mysql -u usuario -p prestashop_db < database/prestashop_azanero_tech.sql

# 2. Importar CSV en Back-Office PrestaShop
# Parámetros Avanzados > Importar > Productos
# Delimitador: ; (punto y coma)
# Codificación: UTF-8
```

### Estructura de Tablas

| Tabla | Registros | Descripción |
|-------|-----------|-------------|
| `ps_category` | 7 | Categorías (PC, Procesadores, GPU, RAM, etc.) |
| `ps_manufacturer` | 10 | Marcas (Gigabyte, NVIDIA, Intel, AMD, ASUS, Kingston, Samsung, Corsair, Lenovo, MSI) |
| `ps_product` | 9 | Productos con precios sin IGV |
| `ps_product_lang` | 9 | Traducciones español (es-PE) |
| `ps_product_shop` | 9 | Precios por tienda |
| `ps_stock_available` | 9 | Stock por tienda |
| `ps_category_product` | 18 | Relaciones producto-categoría |
| `ps_image` | 18 | 2 imágenes por producto |
| `ps_specific_price` | 4 | Precios de oferta |

### Verificación Post-Importación

```sql
SELECT COUNT(*) FROM ps_product WHERE active = 1;           -- Debe ser 9
SELECT COUNT(*) FROM ps_category WHERE active = 1;          -- Debe ser 7
SELECT COUNT(*) FROM ps_manufacturer WHERE active = 1;      -- Debe ser 10
SELECT COUNT(*) FROM ps_stock_available WHERE id_shop = 1;  -- Debe ser 9
```

---

## 📦 Catálogo de Productos

| ID | SKU | Producto | Marca | Categoría | Precio (S/) | Stock |
|----|-----|----------|-------|-----------|-------------|-------|
| 1 | AZA-GPU-5060TI | Gigabyte RTX 5060 Ti EAGLE MAX OC 16GB | Gigabyte | Tarjetas Gráficas | 2,490.00 | 8 |
| 2 | AZA-RAM-5600 | Kingston FURY Beast RGB 16GB DDR5 5600MHz | Kingston | Memorias RAM | 320.00 | 25 |
| 3 | AZA-CPU-ULTRA5 | Intel Core Ultra 5 Series 2 | Intel | Procesadores | 1,350.00 | 12 |
| 4 | AZA-CPU-7800X3D | AMD Ryzen 7 7800X3D 5.0GHz AM5 | AMD | Procesadores | 1,749.00 | 15 |
| 5 | AZA-MB-B650E | ASUS ROG Strix B650E-F Gaming WiFi | ASUS | Placas Madre | 1,180.00 | 12 |
| 6 | AZA-SSD-990PRO | Samsung 990 PRO 2TB NVMe PCIe 4.0 | Samsung | Almacenamiento | 760.00 | 20 |
| 6 | AZA-PSU-850E | Corsair RM850e 850W 80+ Gold | Corsair | Fuentes y Cases | 520.00 | 18 |
| 7 | AZA-LAP-LEGION | Lenovo Legion Pro 5 RTX 4070 | Lenovo | Laptops | 6,490.00 | 10 |
| 8 | AZA-LAP-STRIX | ASUS ROG Strix G16 Core i7/RTX 4060 | ASUS | Laptops | 5,290.00 | 14 |

> **Precios finales incluyen IGV (18%)** | Precios sin IGV almacenados en BD

---

## 🛠️ Stack Tecnológico

| Capa | Tecnología |
|------|------------|
| **Frontend** | HTML5 semántico, CSS3 (Custom Properties), Vanilla JS ES6+ |
| **Estilos** | CSS Custom Properties, Grid/Flexbox, Mobile-First |
| **Iconos** | Font Awesome 6.5.1 (CDN) |
| **Fuentes** | Inter + JetBrains Mono (Google Fonts) |
| **Persistencia** | localStorage (carrito, wishlist, tema) |
| **Deploy** | Vercel (Static Site) |
| **Backend (Opcional)** | PrestaShop 8.x + MySQL/MariaDB |

---

## 🎯 Funcionalidades Implementadas

### 🛒 Carrito de Compras
- Sidebar deslizable con overlay
- Cálculo automático: Subtotal + IGV (18%) = Total
- Incrementar/Disminuir cantidad con validación de stock
- Persistencia en localStorage
- Checkout dual: PrestaShop + WhatsApp Business

### 🔍 Búsqueda Inteligente
- Autocompletado en tiempo real (debounce 200ms)
- Búsqueda por nombre, marca, SKU, categoría, specs
- Navegación por teclado (Enter/Escape)
- Click fuera para cerrar

### 🎯 Filtros Avanzados
- **Categoría**: 6 categorías con conteo dinámico
- **Marca**: 8 marcas con conteo dinámico
- **Precio**: Slider + inputs numéricos sincronizados
- **Ordenamiento**: Destacados, Precio ↑↓, Nombre A-Z/Z-A

### 🛍️ Vista de Producto
- Grid 3 cols (desktop) / 2 (tablet) / 1 (móvil)
- Vista rápida modal con galería de imágenes
- Badge "Oferta" automático
- Wishlist con persistencia
- Stock visual: Verde (>10), Amarillo (1-10), Rojo (0)

### 📱 Responsive Breakpoints
| Dispositivo | Ancho | Grid Productos | Sidebar | Navegación |
|-------------|-------|----------------|---------|------------|
| Desktop | ≥1024px | 3 columnas | Fija (sticky) | Horizontal |
| Laptop | 769-1023px | 2 columnas | Fija (sticky) | Horizontal |
| Tablet | 481-768px | 1 columna | Ocultable (toggle) | Hamburguesa |
| Móvil | ≤480px | 1 columna | Ocultable (toggle) | Hamburguesa |

---

## 🎨 Paleta de Colores

| Variable | Light | Dark | Uso |
|----------|-------|------|-----|
| `--accent-blue` | `#0275b8` | `#0275b8` | Primaria, CTAs, Links |
| `--accent-blue-hover` | `#0369a0` | `#0369a0` | Hover states |
| `--whatsapp` | `#16a34a` | `#16a34a` | WhatsApp CTAs |
| `--bg-primary` | `#f8fafc` | `#08101f` | Fondo principal |
| `--bg-card` | `#ffffff` | `#0f1d35` | Tarjetas, Modales |
| `--text-primary` | `#0f172a` | `#e8f0fe` | Texto principal |

---

## 📱 PWA Ready

```html
<!-- En <head> para instalar como app -->
<link rel="manifest" href="manifest.json">
<meta name="theme-color" content="#0275b8">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
```

```json
// manifest.json
{
  "name": "Azañero Tech",
  "short_name": "Azañero",
  "description": "Componentes PC & Hardware - Cristian Daniel Azañero Capuñay",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#0c233c",
  "theme_color": "#0275b8",
  "icons": [
    { "src": "assets/img/icon-192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "assets/img/icon-512.png", "sizes": "512x512", "type": "image/png" }
  ]
}
```

---

## 🔧 Desarrollo Local

```bash
# Servidor simple para testing
python -m http.server 8000
# o
npx serve .
# o
php -S localhost:8000
```

Luego abre `http://localhost:8000`

---

## 📄 Licencia

MIT License - Ver [LICENSE](LICENSE) para detalles.

---

## 👨‍💻 Autor

**Cristian Daniel Azañero Capuñay**  
Estudiante de Comercio Electrónico - IESTP Argentina  
Docente: María Adelaida Mamani Pelinco

---

## 🙏 Agradecimientos

- [Unsplash](https://unsplash.com) / [Picsum](https://picsum.photos) - Imágenes de productos
- [Font Awesome](https://fontawesome.com) - Iconos
- [Google Fonts](https://fonts.google.com) - Tipografías
- [Vercel](https://vercel.com) - Hosting gratuito
- [PrestaShop](https://prestashop.com) - E-commerce Open Source

---

> **¡Gracias por visitar Azañero Tech!** 🚀  
> *Potencia tu setup con los mejores componentes.*