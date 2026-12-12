// Azañero Tech - Main Application JavaScript
// Version: 2.0.0

// ========================================
// PRODUCT CATALOG - FUENTE ÚNICA DE VERDAD
// ========================================
const PRODUCTOS = [
    { id: 1, sku: "AZA-GPU-5060TI", name: "Tarjeta de Video Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB", brand: "Gigabyte", category: "tarjetas-graficas", categoryName: "Tarjetas Gráficas", price: 2490.00, priceWithoutTax: 2110.17, oldPrice: 2799.00, stock: 8, onSale: true, images: ["assets/img/rtx-5060ti.jpg"], desc: "Tarjeta gráfica Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC con 16GB GDDR7, arquitectura Blackwell, DLSS 4 y Ray Tracing de 4ta generación. Ideal para gaming 1440p y 4K.", specs: ["16GB GDDR7", "Arquitectura Blackwell", "DLSS 4", "Ray Tracing 4ta Gen", "EAGLE MAX OC", "3x DisplayPort 2.1", "1x HDMI 2.1b"], tags: ["rtx-5060ti", "gigabyte", "16gb", "gdpr7", "gaming"] },
    { id: 2, sku: "AZA-RAM-5600", name: "Memoria RAM Kingston FURY Beast RGB 16GB DDR5 5600MHz", brand: "Kingston", category: "memorias-ram", categoryName: "Memorias RAM", price: 320.00, priceWithoutTax: 271.19, oldPrice: null, stock: 25, onSale: false, images: ["assets/img/ram-kingston-ddr5.jpg"], desc: "Memoria RAM Kingston FURY Beast RGB 16GB DDR5-5600MHz CL40. Disipador de aluminio, RGB personalizable, Intel XMP 3.0 y AMD EXPO. Ideal para gaming y productividad.", specs: ["16GB DDR5", "5600MHz", "CL40", "RGB Personalizable", "Intel XMP 3.0", "AMD EXPO", "Disipador Aluminio"], tags: ["ddr5", "kingston", "rgb", "5600mhz", "16gb"] },
    { id: 3, sku: "AZA-CPU-ULTRA5", name: "Procesador Intel Core Ultra 5 Series 2", brand: "Intel", category: "procesadores", categoryName: "Procesadores", price: 1350.00, priceWithoutTax: 1144.07, oldPrice: 1599.00, stock: 12, onSale: true, images: ["assets/img/intel-core-ultra5.jpg"], desc: "Procesador Intel Core Ultra 5 Series 2 (Arrow Lake). 14 núcleos (6P + 8E), 20 hilos, hasta 5.0 GHz, caché L3 24MB. Socket LGA1851, soporte DDR5, PCIe 5.0.", specs: ["14 Núcleos / 20 Hilos", "Hasta 5.0 GHz", "24MB Caché L3", "Socket LGA1851", "DDR5", "PCIe 5.0", "Intel AI Boost"], tags: ["intel", "ultra-5", "arrow-lake", "procesador", "ddr5"] },
    { id: 4, sku: "AZA-CPU-7800X3D", name: "Procesador AMD Ryzen 7 7800X3D 5.0GHz AM5", brand: "AMD", category: "procesadores", categoryName: "Procesadores", price: 1749.00, priceWithoutTax: 1482.20, oldPrice: null, stock: 15, onSale: false, images: ["assets/img/amd-ryzen-7800x3d.jpg"], desc: "Procesador AMD Ryzen 7 7800X3D con tecnología 3D V-Cache. 8 núcleos, 16 hilos, hasta 5.0 GHz, 96MB caché L3. Socket AM5, soporte DDR5, PCIe 5.0. Ideal para gaming extremo.", specs: ["8 Núcleos / 16 Hilos", "Hasta 5.0 GHz", "96MB Caché L3 (3D V-Cache)", "Socket AM5", "DDR5-5200", "PCIe 5.0", "TDP 120W"], tags: ["amd", "ryzen-7", "7800x3d", "v-cache", "am5"] },
    { id: 5, sku: "AZA-MB-B650E", name: "Placa Madre ASUS ROG Strix B650E-F Gaming WiFi", brand: "ASUS", category: "placas-madre", categoryName: "Placas Madre", price: 1180.00, priceWithoutTax: 1000.00, oldPrice: null, stock: 12, onSale: false, images: ["assets/img/asus-b650e.jpg"], desc: "Placa madre ATX para Ryzen 7000/8000/9000 (Socket AM5). Chipset B650E, VRM 14+2 fases 80A, 4x DDR5 slots (hasta 128GB, OC 6400+), 2x PCIe 5.0 M.2, WiFi 7, 2.5G LAN, USB 20Gbps Type-C.", specs: ["Socket AM5", "Chipset B650E", "VRM 14+2 fases", "4x DDR5 hasta 128GB", "2x PCIe 5.0 M.2", "WiFi 7", "USB 20Gbps Type-C"], tags: ["asus", "rog", "b650e", "am5", "wifi7"] },
    { id: 6, sku: "AZA-SSD-990PRO", name: "SSD NVMe Samsung 990 PRO 2TB PCIe 4.0", brand: "Samsung", category: "almacenamiento", categoryName: "Almacenamiento", price: 760.00, priceWithoutTax: 644.07, oldPrice: 849.00, stock: 20, onSale: true, images: ["assets/img/samsung-990-pro.jpg"], desc: "SSD NVMe PCIe 4.0 de última generación con controlador Samsung Pascal. Lectura secuencial 7450 MB/s, escritura 6900 MB/s. 2TB capacidad, factor de forma M.2 2280. Caché DRAM LPDDR4 2GB. Garantía 5 años o 1200 TBW.", specs: ["Capacidad: 2TB", "Interfaz: PCIe 4.0 x4 NVMe 1.4c", "Factor forma: M.2 2280", "Lectura seq.: 7450 MB/s", "Escritura seq.: 6900 MB/s", "Caché: 2GB LPDDR4", "Garantía: 5 años"], tags: ["samsung", "ssd", "nvme", "990-pro", "2tb"] },
    { id: 7, sku: "AZA-PSU-850E", name: "Fuente de Poder Corsair RM850e 850W 80+ Gold", brand: "Corsair", category: "fuentes-cases", categoryName: "Fuentes y Cases", price: 520.00, priceWithoutTax: 440.68, oldPrice: null, stock: 18, onSale: false, images: ["assets/img/corsair-rm850e.jpg"], desc: "Fuente ATX 3.0 / PCIe 5.0 lista para RTX 40-series. 850W continuos, certificación 80+ Gold, full modular. Condensadores japoneses 105°C. Ventilador 140mm rifle bearing con modo Zero RPM. Incluye cable 12VHPWR nativo. Garantía 10 años.", specs: ["Potencia: 850W", "Certificación: 80+ Gold", "Estándar: ATX 3.0 / PCIe 5.0", "Modular: Full Modular", "Conector: 12VHPWR nativo", "Ventilador: 140mm Zero RPM", "Garantía: 10 años"], tags: ["corsair", "fuente", "850w", "gold", "atx3", "modular"] },
    { id: 8, sku: "AZA-LAP-LEGION", name: "Laptop Gamer Lenovo Legion Pro 5 RTX 4070", brand: "Lenovo", category: "laptops", categoryName: "Laptops", price: 6490.00, priceWithoutTax: 5500.00, oldPrice: null, stock: 10, onSale: false, images: ["assets/img/lenovo-legion-pro5.jpg"], desc: "Laptop gamer Lenovo Legion Pro 5 con RTX 4070, procesador Ryzen 7, 32GB DDR5, 1TB SSD, pantalla 16\" WQXGA 240Hz. Teclado RGB, cámara 1080p con obturador de privacidad.", specs: ["Ryzen 7", "RTX 4070 8GB", "32GB DDR5", "1TB SSD NVMe", "16\" WQXGA 240Hz", "Teclado RGB", "Cámara 1080p"], tags: ["lenovo", "legion", "laptop-gamer", "rtx-4070", "wqxga"] },
    { id: 9, sku: "AZA-LAP-STRIX", name: "Laptop ASUS ROG Strix G16 Core i7 / RTX 4060", brand: "ASUS", category: "laptops", categoryName: "Laptops", price: 5290.00, priceWithoutTax: 4483.05, oldPrice: 5899.00, stock: 14, onSale: true, images: ["assets/img/asus-rog-strix-g16.jpg"], desc: "Laptop ASUS ROG Strix G16 con Intel Core i7, RTX 4060, 16GB DDR5, 512GB SSD, pantalla 16\" FHD 165Hz. Diseño gamer con iluminación Aura Sync, teclado con curso de 1.7mm.", specs: ["Intel Core i7", "RTX 4060 8GB", "16GB DDR5", "512GB SSD NVMe", "16\" FHD 165Hz", "Teclado RGB Aura", "Windows 11"], tags: ["asus", "rog", "strix-g16", "laptop-gamer", "rtx-4060"] }
];

// ========================================
// STATE MANAGEMENT
// ========================================
let cart = JSON.parse(localStorage.getItem('azanero_cart') || '[]');
let wishlist = JSON.parse(localStorage.getItem('azanero_wishlist') || '[]');
let filtrosActivos = { categorias: [], marcas: [], precioMin: 0, precioMax: 7000 };
let ordenActual = 'destacados';
let vistaActual = 'grid';
let productoModalActual = null;

// ========================================
// UTILITIES
// ========================================
const formatearPrecio = (precio) => `S/ ${precio.toLocaleString('es-PE', { minimumFractionDigits: 2 })}`;
const calcularIGV = (subtotal) => Math.round(subtotal * 0.18 * 100) / 100;
const guardarCarrito = () => { localStorage.setItem('azanero_cart', JSON.stringify(cart)); actualizarUICarrito(); };
const guardarWishlist = () => { localStorage.setItem('azanero_wishlist', JSON.stringify(wishlist)); };

function mostrarToast(mensaje, tipo = 'success', titulo = tipo === 'success' ? 'Éxito' : 'Error') {
    const contenedor = document.getElementById('toastContainer');
    const toast = document.createElement('div');
    toast.className = `toast ${tipo}`;
    toast.innerHTML = `<div class="toast-icon"><i class="fas fa-${tipo === 'success' ? 'check-circle' : tipo === 'error' ? 'exclamation-circle' : 'info-circle'}"></i></div><div class="toast-content"><div class="toast-title">${titulo}</div><div class="toast-message">${mensaje}</div></div><button class="toast-close" aria-label="Cerrar"><i class="fas fa-times"></i></button>`;
    contenedor.appendChild(toast);
    requestAnimationFrame(() => toast.classList.add('show'));
    toast.querySelector('.toast-close').addEventListener('click', () => removerToast(toast));
    setTimeout(() => removerToast(toast), 4000);
}
function removerToast(toast) { toast.classList.remove('show'); setTimeout(() => toast.remove(), 300); }

// ========================================
// PRODUCT RENDERING
// ========================================
function obtenerProductosFiltrados() {
    let filtrados = PRODUCTOS.filter(p => {
        const coincideCategoria = filtrosActivos.categorias.length === 0 || filtrosActivos.categorias.includes(p.category);
        const coincideMarca = filtrosActivos.marcas.length === 0 || filtrosActivos.marcas.includes(p.brand.toLowerCase());
        const coincidePrecio = p.price >= filtrosActivos.precioMin && p.price <= filtrosActivos.precioMax;
        return coincideCategoria && coincideMarca && coincidePrecio;
    });
    switch (ordenActual) {
        case 'precio-asc': filtrados.sort((a, b) => a.price - b.price); break;
        case 'precio-desc': filtrados.sort((a, b) => b.price - a.price); break;
        case 'nombre-asc': filtrados.sort((a, b) => a.name.localeCompare(b.name)); break;
        case 'nombre-desc': filtrados.sort((a, b) => b.name.localeCompare(a.name)); break;
    }
    return filtrados;
}
function crearTarjetaProducto(p, indice) {
    const article = document.createElement('article');
    article.className = 'product-card animate-in';
    article.style.animationDelay = `${Math.min(indice * 50, 300)}ms`;
    article.dataset.id = p.id;
    article.role = 'listitem';
    const badgeHtml = p.onSale ? '<span class="product-badge badge badge-warning"><i class="fas fa-tag"></i> Oferta</span>' : '';
    const wishlistActive = wishlist.includes(p.id);
    const stockClass = p.stock > 10 ? 'in-stock' : p.stock > 0 ? 'low-stock' : 'out-of-stock';
    const stockText = p.stock > 10 ? 'En stock' : p.stock > 0 ? `Quedan ${p.stock}` : 'Agotado';
    article.innerHTML = `${p.onSale ? '<span class="product-badge badge badge-warning"><i class="fas fa-tag"></i> Oferta</span>' : ''}<div class="product-image-wrapper"><img class="product-image" src="${p.images[0]}" alt="${p.name}" loading="lazy" width="400" height="300" onerror="this.src='data:image/svg+xml;utf8,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 width=%27400%27 height=%27300%27 viewBox=%270 0 400 300%27%3E%3Crect width=%27400%27 height=%27300%27 fill=%27%230c233c%27/%3E%3Ctext x=%27200%27 y=%27150%27 font-family=%27sans-serif%27 font-size=%2716%27 fill=%27%2364748b%27 text-anchor=%27middle%27%3EImagen no disponible%3C/text%3E%3C/svg%3E'"><button class="product-wishlist ${wishlist.includes(p.id) ? 'active' : ''}" data-id="${p.id}" aria-label="${wishlist.includes(p.id) ? 'Quitar de favoritos' : 'Agregar a favoritos'}" aria-pressed="${wishlist.includes(p.id)}"><i class="fas fa-heart"></i></button><button class="product-quick-view" data-id="${p.id}" aria-label="Vista rápida de ${p.name}"><i class="fas fa-eye"></i> Vista rápida</button></div><div class="product-info"><span class="product-sku">${p.sku}</span><span class="product-brand">${p.brand}</span><h3 class="product-title">${p.name}</h3><div class="product-specs">${p.specs.slice(0, 3).map(s => `<span class="spec-tag">${s}</span>`).join('')}</div><div class="product-stock"><span class="stock-indicator ${p.stock > 10 ? 'in-stock' : p.stock > 0 ? 'low-stock' : 'out-of-stock'}"></span><span class="stock-text ${p.stock > 10 ? 'in-stock' : p.stock > 0 ? 'low-stock' : 'out-of-stock'}">${p.stock > 10 ? 'En stock' : p.stock > 0 ? `Quedan ${p.stock}` : 'Agotado'}</span></div><div class="product-footer"><div class="product-price"><span class="price-current">${formatearPrecio(p.price)}</span>${p.oldPrice ? `<span class="price-old">${formatearPrecio(p.oldPrice)}</span>` : ''}<span class="price-installments">hasta 6 cuotas sin intereses</span></div><div class="product-actions"><button class="action-btn primary" data-id="${p.id}" data-action="add-cart" ${p.stock === 0 ? 'disabled' : ''}><i class="fas fa-cart-plus"></i> ${p.stock === 0 ? 'Agotado' : 'Agregar'}</button><button class="action-btn whatsapp" data-id="${p.id}" data-action="whatsapp"><i class="fab fa-whatsapp"></i> WhatsApp</button></div></div></div>`;
    return article;
}
function renderizarProductos() {
    const grid = document.getElementById('productsGrid');
    const filtrados = obtenerProductosFiltrados();
    document.getElementById('productCount').textContent = filtrados.length;
    if (filtrados.length === 0) {
        grid.innerHTML = `<div class="empty-state" role="status"><div class="empty-state-icon"><i class="fas fa-search"></i></div><h3 class="empty-state-title">No se encontraron productos</h3><p class="empty-state-text">Intenta ajustar los filtros o busca con otros términos</p><button class="btn btn-primary" onclick="limpiarFiltros()"><i class="fas fa-undo"></i> Limpiar filtros</button></div>`;
        return;
    }
    grid.innerHTML = '';
    filtrados.forEach((p, i) => grid.appendChild(crearTarjetaProducto(p, i)));
    grid.querySelectorAll('.product-wishlist').forEach(btn => btn.addEventListener('click', toggleWishlist));
    grid.querySelectorAll('.product-quick-view').forEach(btn => btn.addEventListener('click', abrirVistaRapida));
    grid.querySelectorAll('[data-action="add-cart"]').forEach(btn => btn.addEventListener('click', agregarAlCarrito));
    grid.querySelectorAll('[data-action="whatsapp"]').forEach(btn => btn.addEventListener('click', abrirWhatsApp));
}

// ========================================
// CART MANAGEMENT
// ========================================
function actualizarUICarrito() {
    const countEl = document.getElementById('cartItemsCount');
    const countBadge = document.getElementById('cartCount');
    const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
    if (countEl) countEl.textContent = totalItems;
    if (countBadge) { countBadge.textContent = totalItems; countBadge.classList.toggle('visible', totalItems > 0); }
}
function agregarAlCarrito(e) {
    const id = parseInt(e.currentTarget.dataset.id);
    const producto = PRODUCTOS.find(p => p.id === id);
    if (!producto || producto.stock === 0) return;
    const existente = cart.find(item => item.id === id);
    if (existente) { if (existente.qty >= producto.stock) { mostrarToast('No hay más stock disponible', 'warning', 'Stock límite'); return; } existente.qty += 1; } else { cart.push({ id, name: producto.name, price: producto.price, sku: producto.sku, image: producto.images[0], qty: 1, stock: producto.stock }); }
    guardarCarrito();
    mostrarToast(`${producto.name} agregado al carrito`);
    abrirCarrito();
}
function eliminarDelCarrito(id) { cart = cart.filter(item => item.id !== id); guardarCarrito(); }
function actualizarCantidadCarrito(id, delta) {
    const item = cart.find(i => i.id === id);
    if (!item) return;
    const nuevaCant = item.qty + delta;
    if (nuevaCant < 1) return;
    if (nuevaCant > item.stock) { mostrarToast(`Stock máximo: ${item.stock} unidades`, 'warning'); return; }
    item.qty = nuevaCant;
    guardarCarrito();
    renderizarCarrito();
}
function renderizarCarrito() {
    const contenedor = document.getElementById('cartItems');
    const countEl = document.getElementById('cartItemsCount');
    const subtotalEl = document.getElementById('cartSubtotal');
    const igvEl = document.getElementById('cartIgv');
    const totalEl = document.getElementById('cartTotal');
    const checkoutBtn = document.getElementById('checkoutPrestashop');
    const whatsappBtn = document.getElementById('checkoutWhatsApp');
    const countBadge = document.getElementById('cartCount');
    const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
    const subtotal = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
    const igv = calcularIGV(subtotal);
    const total = subtotal + igv;
    if (countEl) countEl.textContent = totalItems;
    if (countBadge) { countBadge.textContent = totalItems; countBadge.classList.toggle('visible', totalItems > 0); }
    if (subtotalEl) subtotalEl.textContent = formatearPrecio(subtotal);
    if (igvEl) igvEl.textContent = formatearPrecio(igv);
    if (totalEl) totalEl.textContent = formatearPrecio(total);
    if (checkoutBtn) checkoutBtn.disabled = cart.length === 0;
    if (whatsappBtn) whatsappBtn.disabled = cart.length === 0;
    if (cart.length === 0) {
        contenedor.innerHTML = `<div class="cart-empty"><div class="cart-empty-icon"><i class="fas fa-shopping-cart"></i></div><h3 class="cart-empty-title">Tu carrito está vacío</h3><p class="cart-empty-text">Agrega componentes para comenzar tu pedido</p><button class="btn btn-primary" onclick="cerrarCarrito(); document.getElementById('catalogo')?.scrollIntoView({behavior:'smooth'})"><i class="fas fa-microchip"></i> Ver catálogo</button></div>`;
        return;
    }
    contenedor.innerHTML = cart.map(item => `<div class="cart-item" data-id="${item.id}" role="listitem"><img class="cart-item-image" src="${item.image}" alt="${item.name}" loading="lazy"><div class="cart-item-info"><h4 class="cart-item-title">${item.name}</h4><span class="cart-item-sku">${item.sku}</span><div class="cart-item-price">${formatearPrecio(item.price)} c/u</div><div class="cart-item-qty"><button class="qty-btn" data-action="decrease" aria-label="Disminuir"><i class="fas fa-minus"></i></button><span class="qty-value">${item.qty}</span><button class="qty-btn" data-action="increase" aria-label="Aumentar"><i class="fas fa-plus"></i></button></div></div><div class="cart-item-total">${formatearPrecio(item.price * item.qty)}</div><button class="cart-item-remove" data-action="remove" aria-label="Eliminar ${item.name}"><i class="fas fa-trash"></i></button></div>`).join('');
    contenedor.querySelectorAll('[data-action="increase"]').forEach(btn => btn.addEventListener('click', e => actualizarCantidadCarrito(parseInt(e.currentTarget.closest('.cart-item').dataset.id), 1)));
    contenedor.querySelectorAll('[data-action="decrease"]').forEach(btn => btn.addEventListener('click', e => actualizarCantidadCarrito(parseInt(e.currentTarget.closest('.cart-item').dataset.id), -1)));
    contenedor.querySelectorAll('[data-action="remove"]').forEach(btn => btn.addEventListener('click', e => eliminarDelCarrito(parseInt(e.currentTarget.closest('.cart-item').dataset.id))));
}
function abrirCarrito() {
    document.getElementById('cartDrawer').classList.add('open');
    document.getElementById('cartBackdrop').classList.add('open');
    document.body.style.overflow = 'hidden';
    renderizarCarrito();
}
function cerrarCarrito() {
    document.getElementById('cartDrawer').classList.remove('open');
    document.getElementById('cartBackdrop').classList.remove('open');
    document.body.style.overflow = '';
}

// ========================================
// WISHLIST
// ========================================
function toggleWishlist(e) {
    const btn = e.currentTarget;
    const id = parseInt(btn.dataset.id);
    const idx = wishlist.indexOf(id);
    if (idx > -1) { wishlist.splice(idx, 1); btn.classList.remove('active'); btn.setAttribute('aria-label', 'Agregar a favoritos'); btn.setAttribute('aria-pressed', 'false'); mostrarToast('Eliminado de favoritos', 'success', 'Favoritos'); } else { wishlist.push(id); btn.classList.add('active'); btn.setAttribute('aria-label', 'Quitar de favoritos'); btn.setAttribute('aria-pressed', 'true'); mostrarToast('Agregado a favoritos'); }
    guardarWishlist();
}

// ========================================
// MODAL QUICK VIEW
// ========================================
function abrirVistaRapida(e) {
    const id = parseInt(e.currentTarget.dataset.id);
    const producto = PRODUCTOS.find(p => p.id === id);
    if (!producto) return;
    productoModalActual = producto;
    document.getElementById('modalSku').textContent = producto.sku;
    document.getElementById('modalBrand').textContent = producto.brand;
    document.getElementById('modalName').textContent = producto.name;
    document.getElementById('modalPrice').textContent = formatearPrecio(producto.price);
    document.getElementById('modalInstallments').textContent = `Hasta 6 cuotas de ${formatearPrecio(Math.round(producto.price / 6 * 100) / 100)} sin intereses`;
    document.getElementById('modalDesc').textContent = producto.desc;
    document.getElementById('modalMainImage').src = producto.images[0];
    document.getElementById('modalMainImage').alt = producto.name;
    const thumbs = document.getElementById('modalThumbs');
    thumbs.innerHTML = producto.images.map((img, i) => `<button class="modal-thumb ${i === 0 ? 'active' : ''}" data-index="${i}" aria-label="Imagen ${i+1}" role="listitem"><img src="${img}" alt="" loading="lazy"></button>`).join('');
    const specs = document.getElementById('modalSpecs');
    specs.innerHTML = producto.specs.map(s => `<span class="spec-tag">${s}</span>`).join('');
    const stockClass = producto.stock > 10 ? 'in-stock' : producto.stock > 0 ? 'low-stock' : 'out-of-stock';
    const stockText = producto.stock > 10 ? 'En stock' : producto.stock > 0 ? `Quedan ${producto.stock}` : 'Agotado';
    document.getElementById('modalStock').innerHTML = `<span class="stock-indicator ${stockClass}"></span><span class="stock-text ${stockClass}">${stockText}</span>`;
    document.getElementById('modalAddCart').dataset.id = producto.id;
    document.getElementById('modalWhatsApp').dataset.id = producto.id;
    document.getElementById('modalOverlay').classList.add('open');
    document.body.style.overflow = 'hidden';
    thumbs.querySelectorAll('.modal-thumb').forEach(btn => { btn.addEventListener('click', () => { thumbs.querySelectorAll('.modal-thumb').forEach(b => b.classList.remove('active')); btn.classList.add('active'); document.getElementById('modalMainImage').src = producto.images[parseInt(btn.dataset.index)]; }); });
}
function cerrarModal() { document.getElementById('modalOverlay').classList.remove('open'); document.body.style.overflow = ''; productoModalActual = null; }
function abrirWhatsApp(e) {
    const id = parseInt(e.currentTarget.dataset.id);
    const producto = PRODUCTOS.find(p => p.id === id);
    if (producto) { const mensaje = `Hola, quiero información sobre: ${producto.name} (${producto.sku}) - Precio: ${formatearPrecio(producto.price)}`; window.open(`https://wa.me/51999888777?text=${encodeURIComponent(mensaje)}`, '_blank'); }
}

// ========================================
// FILTERS & SEARCH
// ========================================
function aplicarFiltros() {
    filtrosActivos.categorias = Array.from(document.querySelectorAll('input[name="categoria"]:checked')).map(cb => cb.value);
    filtrosActivos.marcas = Array.from(document.querySelectorAll('input[name="marca"]:checked')).map(cb => cb.value);
    filtrosActivos.precioMin = parseInt(document.getElementById('priceMin').value) || 0;
    filtrosActivos.precioMax = parseInt(document.getElementById('priceMax').value) || 7000;
    renderizarProductos();
}
function limpiarFiltros() {
    document.querySelectorAll('input[name="categoria"], input[name="marca"]').forEach(cb => cb.checked = false);
    document.getElementById('priceMin').value = '';
    document.getElementById('priceMax').value = '';
    document.getElementById('priceSlider').value = 7000;
    filtrosActivos = { categorias: [], marcas: [], precioMin: 0, precioMax: 7000 };
    renderizarProductos();
}
function toggleFilterSection(btn) {
    const filterId = btn.dataset.filter;
    const content = document.getElementById(`filter-${filterId}`);
    const isCollapsed = btn.classList.toggle('collapsed');
    content.classList.toggle('collapsed', isCollapsed);
    btn.setAttribute('aria-expanded', !isCollapsed);
}
let searchDebounce = null;
function realizarBusqueda(query) {
    const termino = query.toLowerCase().trim();
    const resultados = document.getElementById('searchResults');
    const clearBtn = document.getElementById('mainSearchClear');
    const input = document.getElementById('mainSearchInput');
    clearBtn.classList.toggle('visible', input.value.length > 0);
    if (!termino || termino.length < 2) { resultados.classList.remove('open'); resultados.innerHTML = ''; return; }
    const coincidencias = PRODUCTOS.filter(p => p.name.toLowerCase().includes(termino) || p.brand.toLowerCase().includes(termino) || p.sku.toLowerCase().includes(termino) || p.categoryName.toLowerCase().includes(termino) || p.specs.some(s => s.toLowerCase().includes(termino))).slice(0, 8);
    if (coincidencias.length === 0) { resultados.classList.remove('open'); resultados.innerHTML = '<div class="search-result-item" style="cursor:default;padding:var(--space-3);text-align:center;color:var(--text-muted)"><i class="fas fa-search"></i> No hay coincidencias</div>'; return; }
    resultados.innerHTML = coincidencias.map(p => `<button class="search-result-item" data-id="${p.id}" role="option"><div class="search-result-name">${p.name}</div><div class="search-result-meta"><span>${p.brand}</span><span>${p.categoryName}</span><span>${formatearPrecio(p.price)}</span></div></button>`).join('');
    resultados.classList.add('open');
    resultados.querySelectorAll('.search-result-item[data-id]').forEach(btn => { btn.addEventListener('click', () => { const pid = parseInt(btn.dataset.id); const prod = PRODUCTOS.find(p => p.id === pid); if (prod) { input.value = prod.name; realizarBusqueda(prod.name); setTimeout(() => { resultados.classList.remove('open'); input.blur(); filtrosActivos = { categorias: [], marcas: [], precioMin: 0, precioMax: 7000 }; renderizarProductos(); const card = document.querySelector(`.product-card[data-id="${pid}"]`); card?.scrollIntoView({ behavior: 'smooth', block: 'center' }); card?.classList.add('animate-in'); }, 100); } }); });
}

// ========================================
// CHECKOUT
// ========================================
function generarPedidoPrestashop() {
    if (cart.length === 0) return;
    const params = cart.map(item => `id_product=${item.id}&qty=${item.qty}`).join('&');
    const url = `https://tutienda.azanertech.pe/cart?${params}&action=add`;
    mostrarToast('Redirigiendo a PrestaShop...', 'info', 'Generando pedido');
    setTimeout(() => { window.open(url, '_blank'); cerrarCarrito(); }, 800);
}
function generarPedidoWhatsApp() {
    if (cart.length === 0) return;
    const subtotal = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
    const igv = calcularIGV(subtotal);
    const total = subtotal + igv;
    let mensaje = `🛒 *NUEVO PEDIDO - AZAÑERO TECH*\n\n👤 Cliente: [Tu nombre]\n📱 Teléfono: [Tu teléfono]\n📍 Dirección: [Tu dirección]\n\n📋 *DETALLE:*\n`;
    cart.forEach((item, i) => { mensaje += `${i+1}. ${item.name} (${item.sku})\n   Cantidad: ${item.qty} x ${formatearPrecio(item.price)} = ${formatearPrecio(item.price * item.qty)}\n`; });
    mensaje += `\n💰 Subtotal: ${formatearPrecio(subtotal)}\n📊 IGV (18%): ${formatearPrecio(igv)}\n💵 *TOTAL: ${formatearPrecio(total)}*\n\n✅ Confirmar pedido por este medio.`;
    window.open(`https://wa.me/51999888777?text=${encodeURIComponent(mensaje)}`, '_blank');
    cerrarCarrito();
}

// ========================================
// SORT & VIEW
// ========================================
function setOrden(valor) { ordenActual = valor; renderizarProductos(); }
function setVista(vista) {
    vistaActual = vista;
    const grid = document.getElementById('productsGrid');
    grid.classList.toggle('list-view', vista === 'list');
    document.querySelectorAll('.view-btn').forEach(btn => {
        const activo = btn.dataset.view === vista;
        btn.classList.toggle('active', activo);
        btn.setAttribute('aria-pressed', activo);
    });
}

// ========================================
// THEME & SCROLL
// ========================================
function initTheme() {
    const saved = localStorage.getItem('azanero_theme');
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    const isDark = saved ? saved === 'dark' : prefersDark;
    document.documentElement.setAttribute('data-theme', isDark ? 'dark' : 'light');
}
function handleScroll() {
    const btn = document.getElementById('backToTop');
    if (window.scrollY > 300) btn.classList.add('visible');
    else btn.classList.remove('visible');
}

// ========================================
// INITIALIZATION
// ========================================
function init() {
    initTheme();
    const mobileBtn = document.getElementById('mobileMenuBtn');
    const sidebar = document.getElementById('sidebar');
    const sidebarBackdrop = document.getElementById('sidebarBackdrop');
    mobileBtn?.addEventListener('click', () => {
        const isOpen = sidebar.classList.toggle('open');
        sidebarBackdrop.classList.toggle('open', isOpen);
        mobileBtn.setAttribute('aria-expanded', isOpen);
        mobileBtn.innerHTML = isOpen ? '<i class="fas fa-times"></i>' : '<i class="fas fa-bars"></i>';
        document.body.style.overflow = isOpen ? 'hidden' : '';
    });
    sidebarBackdrop?.addEventListener('click', () => {
        sidebar.classList.remove('open');
        sidebarBackdrop.classList.remove('open');
        mobileBtn.setAttribute('aria-expanded', 'false');
        mobileBtn.innerHTML = '<i class="fas fa-bars"></i>';
        document.body.style.overflow = '';
    });
    const mainNavList = document.getElementById('mainNavList');
    const mainNavToggle = document.getElementById('mainNavToggle');
    mainNavToggle?.addEventListener('click', () => {
        const isOpen = mainNavList.classList.toggle('open');
        mainNavToggle.setAttribute('aria-expanded', isOpen);
        mainNavToggle.innerHTML = isOpen ? '<i class="fas fa-times"></i>' : '<i class="fas fa-bars"></i>';
    });
    document.querySelectorAll('.main-nav-link[data-nav]').forEach(btn => {
        btn.addEventListener('click', (e) => {
            const nav = btn.dataset.nav;
            document.querySelectorAll('.main-nav-link[data-nav]').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            mainNavList.classList.remove('open');
            mainNavToggle.setAttribute('aria-expanded', 'false');
            mainNavToggle.innerHTML = '<i class="fas fa-bars"></i>';
            if (nav === 'inicio') { limpiarFiltros(); document.getElementById('mainSearchInput').value = ''; window.scrollTo({ top: 0, behavior: 'smooth' }); }
            else if (nav === 'laptops') { filtrosActivos.categorias = ['laptops']; document.querySelectorAll('input[name="categoria"]').forEach(cb => cb.checked = cb.value === 'laptops'); document.querySelectorAll('input[name="marca"]').forEach(cb => cb.checked = false); filtrosActivos.marcas = []; renderizarProductos(); document.getElementById('catalogo')?.scrollIntoView({ behavior: 'smooth' }); }
            else if (nav === 'ofertas') { const ofertas = PRODUCTOS.filter(p => p.onSale); document.getElementById('productsGrid').innerHTML = ''; ofertas.forEach((p, i) => document.getElementById('productsGrid').appendChild(crearTarjetaProducto(p, i))); document.getElementById('productCount').textContent = ofertas.length; document.getElementById('catalogo')?.scrollIntoView({ behavior: 'smooth' }); }
            else if (nav === 'contacto') { document.querySelector('footer')?.scrollIntoView({ behavior: 'smooth' }); }
        });
    });
    document.querySelectorAll('.main-nav-dropdown-link[data-brand]').forEach(btn => {
        btn.addEventListener('click', (e) => {
            e.stopPropagation();
            const brand = btn.dataset.brand;
            document.querySelectorAll('.main-nav-dropdown-link[data-brand]').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            filtrosActivos.marcas = [brand];
            document.querySelectorAll('input[name="marca"]').forEach(cb => { cb.checked = cb.value === brand; });
            document.querySelectorAll('input[name="categoria"]').forEach(cb => cb.checked = false);
            filtrosActivos.categorias = [];
            renderizarProductos();
            document.getElementById('catalogo')?.scrollIntoView({ behavior: 'smooth' });
            document.querySelectorAll('.main-nav-dropdown').forEach(dd => dd.style.opacity = '');
        });
    });
    document.addEventListener('click', (e) => {
        if (!e.target.closest('.main-nav')) { mainNavList.classList.remove('open'); mainNavToggle.setAttribute('aria-expanded', 'false'); mainNavToggle.innerHTML = '<i class="fas fa-bars"></i>'; }
    });
    document.querySelectorAll('.filter-title').forEach(btn => { btn.addEventListener('click', () => toggleFilterSection(btn)); });
    document.getElementById('applyFilters')?.addEventListener('click', aplicarFiltros);
    document.getElementById('clearFilters')?.addEventListener('click', limpiarFiltros);
    const priceSlider = document.getElementById('priceSlider');
    const priceMin = document.getElementById('priceMin');
    const priceMax = document.getElementById('priceMax');
    priceSlider?.addEventListener('input', () => { priceMax.value = priceSlider.value; });
    priceMax?.addEventListener('input', () => { priceSlider.value = priceMax.value || 7000; });
    const searchInput = document.getElementById('mainSearchInput');
    const searchClear = document.getElementById('mainSearchClear');
    const searchResults = document.getElementById('searchResults');
    searchInput?.addEventListener('input', e => { clearTimeout(searchDebounce); searchDebounce = setTimeout(() => realizarBusqueda(e.target.value), 200); });
    searchClear?.addEventListener('click', () => { searchInput.value = ''; realizarBusqueda(''); searchInput.focus(); });
    document.addEventListener('click', e => { if (!e.target.closest('.search-box')) searchResults.classList.remove('open'); });
    document.getElementById('sortSelect')?.addEventListener('change', e => setOrden(e.target.value));
    document.querySelectorAll('.view-btn').forEach(btn => btn.addEventListener('click', () => setVista(btn.dataset.view)));
    document.getElementById('cartToggle')?.addEventListener('click', abrirCarrito);
    document.getElementById('cartClose')?.addEventListener('click', cerrarCarrito);
    document.getElementById('cartBackdrop')?.addEventListener('click', e => { if (e.target === e.currentTarget) cerrarCarrito(); });
    document.getElementById('checkoutPrestashop')?.addEventListener('click', generarPedidoPrestashop);
    document.getElementById('checkoutWhatsApp')?.addEventListener('click', generarPedidoWhatsApp);
    document.getElementById('modalClose')?.addEventListener('click', cerrarModal);
    document.getElementById('modalOverlay')?.addEventListener('click', e => { if (e.target === e.currentTarget) cerrarModal(); });
    document.getElementById('modalAddCart')?.addEventListener('click', e => { const id = parseInt(e.currentTarget.dataset.id); agregarAlCarrito({ currentTarget: { dataset: { id } } }); cerrarModal(); });
    document.getElementById('modalWhatsApp')?.addEventListener('click', e => { const id = parseInt(e.currentTarget.dataset.id); abrirWhatsApp({ currentTarget: { dataset: { id } } }); });
    document.getElementById('toggleSidebar')?.addEventListener('click', () => {
        sidebar.classList.toggle('open');
        sidebarBackdrop.classList.toggle('open', sidebar.classList.contains('open'));
    });
    document.getElementById('backToTop')?.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));
    window.addEventListener('scroll', handleScroll, { passive: true });
    document.addEventListener('keydown', e => { if (e.key === 'Escape') { cerrarModal(); cerrarCarrito(); searchResults.classList.remove('open'); } });
    renderizarProductos();
    renderizarCarrito();
    if (window.innerWidth < 1024) { document.getElementById('toggleSidebar').style.display = 'flex'; }
    console.log('%c🚀 Azañero Tech - Inicializado', 'color:#0275b8;font-size:14px;font-weight:bold');
    console.log('%cProductos cargados:', PRODUCTOS.length, '| Carrito:', cart.length, '| Wishlist:', wishlist.length);
}
if (document.readyState === 'loading') { document.addEventListener('DOMContentLoaded', init); } else { init(); }