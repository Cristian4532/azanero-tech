-- ============================================================================
-- AZAÑERO TECH - Script SQL para PrestaShop 8.x
-- Propietario: Cristian Daniel Azañero Capuñay
-- Moneda: PEN (Soles Peruanos) - IGV 18%
-- Compatible: MySQL 8.0+ / MariaDB 10.5+ | Engine: InnoDB | Charset: utf8mb4_unicode_ci
-- ============================================================================

-- Desactivar verificación de claves foráneas para importación segura
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';

-- ============================================================================
-- 1. CONFIGURACIÓN BÁSICA: TIENDA, IDIOMA, MONEDA, IMPUESTOS
-- ============================================================================

-- Tienda principal (ps_shop)
INSERT IGNORE INTO `ps_shop` (`id_shop`, `id_shop_group`, `name`, `active`, `theme_name`, `domain`, `domain_ssl`, `physical_uri`, `virtual_uri`) VALUES
(1, 1, 'AZAÑERO TECH', 1, 'classic', 'azanerotech.pe', 'azanerotech.pe', '/', '/');

-- Grupo de tiendas
INSERT IGNORE INTO `ps_shop_group` (`id_shop_group`, `name`, `active`, `deletion`) VALUES
(1, 'AZAÑERO TECH Group', 1, 0);

-- Idioma español (Perú)
INSERT IGNORE INTO `ps_lang` (`id_lang`, `name`, `active`, `iso_code`, `language_code`, `date_format_lite`, `date_format_full`, `is_rtl`) VALUES
(1, 'Spanish (Peru)', 1, 'es', 'es-PE', 'Y-m-d', 'Y-m-d H:i:s', 0);

-- Moneda Soles Peruanos (PEN)
INSERT IGNORE INTO `ps_currency` (`id_currency`, `name`, `iso_code`, `iso_code_num`, `sign`, `blank`, `format`, `decimals`, `conversion_rate`, `deleted`, `active`) VALUES
(1, 'Soles Peruanos', 'PEN', 604, 'S/', 0, '{sign} {price}', 2, 1.000000, 0, 1);

-- Zona geográfica: Perú
INSERT IGNORE INTO `ps_zone` (`id_zone`, `name`, `active`) VALUES
(1, 'Perú', 1);

-- País: Perú
INSERT IGNORE INTO `ps_country` (`id_country`, `id_zone`, `id_currency`, `iso_code`, `call_prefix`, `active`, `contains_states`, `need_identification_number`, `need_zip_code`, `zip_code_format`, `display_tax_label`) VALUES
(1, 1, 1, 'PE', '51', 1, 0, 1, 1, '', 'IGV');

-- Estado/Región: Lima (ejemplo)
INSERT IGNORE INTO `ps_state` (`id_state`, `id_country`, `id_zone`, `name`, `iso_code`, `active`) VALUES
(1, 1, 1, 'Lima', 'LIM', 1);

-- Regla de impuestos: IGV 18%
INSERT IGNORE INTO `ps_tax_rule` (`id_tax_rule`, `name`, `active`, `deletion`) VALUES
(1, 'IGV 18% Perú', 1, 0);

-- Impuesto: 18%
INSERT IGNORE INTO `ps_tax` (`id_tax`, `name`, `rate`, `active`, `deletion`) VALUES
(1, 'IGV', 18.000, 1, 0);

-- Relación regla-impuesto-país
INSERT IGNORE INTO `ps_tax_rule_tax` (`id_tax_rule`, `id_tax`, `id_country`, `id_state`, `zipcode_from`, `zipcode_to`, `behavior`) VALUES
(1, 1, 1, 0, '', '', 0);

-- Grupo de impuestos para productos
INSERT IGNORE INTO `ps_tax_rules_group` (`id_tax_rules_group`, `name`, `active`, `deletion`) VALUES
(1, 'IGV 18% Productos', 1, 0);

-- Relación grupo-regla
INSERT IGNORE INTO `ps_tax_rule_group` (`id_tax_rules_group`, `id_tax_rule`) VALUES
(1, 1);

-- Configuración de tienda por defecto
INSERT IGNORE INTO `ps_configuration` (`name`, `value`, `id_shop_group`, `id_shop`) VALUES
('PS_LANG_DEFAULT', '1', 0, 1),
('PS_CURRENCY_DEFAULT', '1', 0, 1),
('PS_COUNTRY_DEFAULT', '1', 0, 1),
('PS_TAX_RULES_GROUP_DEFAULT', '1', 0, 1),
('PS_SHOP_DOMAIN', 'azanerotech.pe', 0, 1),
('PS_SHOP_DOMAIN_SSL', 'azanerotech.pe', 0, 1);

-- ============================================================================
-- 2. CATEGORÍAS (ps_category, ps_category_lang, ps_category_shop)
-- ============================================================================

-- Categorías principales de hardware
INSERT IGNORE INTO `ps_category` (`id_category`, `id_parent`, `level_depth`, `nleft`, `nright`, `active`, `date_add`, `date_upd`, `position`) VALUES
(1, 0, 1, 1, 14, 1, NOW(), NOW(), 1),   -- Raíz: Componentes PC
(2, 1, 2, 2, 3, 1, NOW(), NOW(), 1),      -- Procesadores
(3, 1, 2, 4, 5, 1, NOW(), NOW(), 2),      -- Tarjetas Gráficas
(4, 1, 2, 6, 7, 1, NOW(), NOW(), 3),      -- Placas Madre
(5, 1, 2, 8, 9, 1, NOW(), NOW(), 4),      -- Memorias RAM
(6, 1, 2, 10, 11, 1, NOW(), NOW(), 5),    -- Almacenamiento
(7, 1, 2, 12, 13, 1, NOW(), NOW(), 6);    -- Fuentes y Cases

-- Traducciones de categorías (es-PE)
INSERT IGNORE INTO `ps_category_lang` (`id_category`, `id_lang`, `id_shop`, `name`, `description`, `link_rewrite`, `meta_title`, `meta_description`, `meta_keywords`) VALUES
(1, 1, 1, 'Componentes PC', 'Componentes de computadora y hardware de alto rendimiento', 'componentes-pc', 'Componentes PC - AZAÑERO TECH', 'Catálogo de componentes PC: procesadores, tarjetas gráficas, placas madre, RAM, SSD, fuentes y cases.', 'componentes, pc, hardware, gaming'),
(2, 1, 1, 'Procesadores', 'Procesadores AMD y Intel para gaming y trabajo', 'procesadores', 'Procesadores AMD e Intel - AZAÑERO TECH', 'Procesadores Ryzen, Core, Threadripper para PC gaming y workstation.', 'procesador, cpu, amd, intel, ryzen, core'),
(3, 1, 1, 'Tarjetas Gráficas', 'GPU NVIDIA GeForce RTX y AMD Radeon', 'tarjetas-graficas', 'Tarjetas Gráficas RTX y Radeon - AZAÑERO TECH', 'Tarjetas gráficas NVIDIA RTX 40/30 series y AMD Radeon RX para gaming 1440p/4K.', 'tarjeta grafica, gpu, nvidia, rtx, amd, radeon'),
(4, 1, 1, 'Placas Madre', 'Motherboards ATX, mATX, ITX para AMD AM5 e Intel LGA1700', 'placas-madre', 'Placas Madre AMD e Intel - AZAÑERO TECH', 'Placas madre ASUS, MSI, Gigabyte, ASRock para Ryzen 7000/9000 y Core 12/13/14 gen.', 'placa madre, motherboard, am5, lga1700, ddr5'),
(5, 1, 1, 'Memorias RAM', 'Kits DDR5 y DDR4 para gaming y productividad', 'memorias-ram', 'Memorias RAM DDR5/DDR4 - AZAÑERO TECH', 'Memorias Corsair, G.Skill, Kingston, Crucial DDR5 5600-7200MHz y DDR4 3200-3600MHz.', 'ram, memoria, ddr5, ddr4, corsair, gskill'),
(6, 1, 1, 'Almacenamiento', 'SSD NVMe PCIe 4.0/5.0, SATA, HDD', 'almacenamiento', 'SSD NVMe y HDD - AZAÑERO TECH', 'SSD Samsung, WD, Kingston, Crucial NVMe PCIe 4.0/5.0 y SATA. HDD para almacenamiento masivo.', 'ssd, nvme, hdd, almacenamiento, samsung, kingston'),
(7, 1, 1, 'Fuentes y Cases', 'Fuentes ATX 3.0, Cases Mid/Full Tower con RGB', 'fuentes-cases', 'Fuentes y Cases Gaming - AZAÑERO TECH', 'Fuentes Corsair, Seasonic, EVGA 80+ Gold/Platinum. Cases NZXT, Lian Li, Fractal Design.', 'fuente, psu, case, chasis, atx, rgb, modular');

-- Asociación categoría-tienda
INSERT IGNORE INTO `ps_category_shop` (`id_category`, `id_shop`, `position`) VALUES
(1, 1, 1), (2, 1, 1), (3, 1, 1), (4, 1, 1), (5, 1, 1), (6, 1, 1), (7, 1, 1);

-- ============================================================================
-- 3. MARCAS / FABRICANTES (ps_manufacturer, ps_manufacturer_lang)
-- ============================================================================

INSERT IGNORE INTO `ps_manufacturer` (`id_manufacturer`, `name`, `active`, `date_add`, `date_upd`) VALUES
(1, 'Gigabyte', 1, NOW(), NOW()),
(2, 'NVIDIA', 1, NOW(), NOW()),
(3, 'Intel', 1, NOW(), NOW()),
(4, 'AMD', 1, NOW(), NOW()),
(5, 'ASUS', 1, NOW(), NOW()),
(6, 'Kingston', 1, NOW(), NOW()),
(7, 'Samsung', 1, NOW(), NOW()),
(8, 'Corsair', 1, NOW(), NOW()),
(9, 'Lenovo', 1, NOW(), NOW()),
(10, 'MSI', 1, NOW(), NOW());

INSERT IGNORE INTO `ps_manufacturer_lang` (`id_manufacturer`, `id_lang`, `id_shop`, `description`, `meta_title`, `meta_description`, `meta_keywords`) VALUES
(1, 1, 1, 'Gigabyte Technology - Tarjetas gráficas, placas madre, periféricos', 'Gigabyte - Hardware Gaming', 'Tarjetas gráficas GeForce RTX, placas madre AORUS/UD, monitores gaming.', 'gigabyte, rtx, aorus, motherboard, gpu'),
(2, 1, 1, 'NVIDIA - Tarjetas gráficas GeForce RTX para gaming y IA', 'NVIDIA - Tarjetas Gráficas RTX', 'Tarjetas GeForce RTX 40/50 series con DLSS 3/4, Ray Tracing y IA.', 'nvidia, rtx, geforce, dlss, raytracing'),
(3, 1, 1, 'Intel - Procesadores Core Ultra y Core para gaming y trabajo', 'Intel - Procesadores Core Ultra', 'Procesadores Core Ultra Series 2 (Arrow Lake), Core 13/14 gen para gaming y workstation.', 'intel, core ultra, arrow lake, procesador, cpu'),
(4, 1, 1, 'Advanced Micro Devices - Procesadores Ryzen y tarjetas Radeon', 'AMD - Procesadores y Gráficos', 'Procesadores Ryzen 7000/9000 y tarjetas gráficas Radeon RX 7000 series.', 'amd, ryzen, radeon, procesador, grafica'),
(4, 1, 1, 'ASUS Republic of Gamers - Placas madre, monitores, periféricos', 'ASUS ROG - Hardware Gaming', 'Placas madre ROG Strix, TUF, Prime. Monitores, tarjetas gráficas y periféricos.', 'asus, rog, strix, tuf, motherboard'),
(6, 1, 1, 'Kingston - Memorias, SSD, periféricos gaming', 'Kingston - Memoria y Almacenamiento', 'Memorias FURY Beast/RENEGADE, SSD NVMe KC3000/KC600, periféricos HyperX.', 'kingston, memoria, ram, ssd, nvme, hyperx'),
(7, 1, 1, 'Samsung - SSD NVMe 990/980 PRO, memorias, monitores', 'Samsung - Almacenamiento SSD', 'SSD 990 PRO, 980 PRO, 970 EVO Plus. Memorias DDR5, monitores Odyssey.', 'samsung, ssd, nvme, 990 pro, 980 pro'),
(8, 1, 1, 'Corsair - Memorias, fuentes, casos, refrigeración, periféricos', 'Corsair - Componentes Gaming', 'Memorias Vengeance/Dominator, fuentes RM/HX, cases 4000D/5000D, AIO iCUE.', 'corsair, memoria, fuente, case, aio, icue'),
(9, 1, 1, 'Lenovo - Laptops Legion, ThinkPad, IdeaPad', 'Lenovo - Laptops Gaming y Trabajo', 'Laptops Legion Pro/5i/7i, ThinkPad X1/X13, IdeaPad Gaming/Slim.', 'lenovo, legion, thinkpad, ideapad, laptop'),
(10, 1, 1, 'MSI - Placas madre, tarjetas gráficas, laptops, monitores', 'MSI - Hardware Gaming Completo', 'Placas madre MEG/MPG/MAG, tarjetas gráficas SUPRIM/VENTUS, laptops Raider/Vector.', 'msi, motherboard, gpu, laptop, monitor');

-- Asociación marca-tienda
INSERT IGNORE INTO `ps_manufacturer_shop` (`id_manufacturer`, `id_shop`) VALUES
(1, 1), (2, 1), (3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (7, 1), (8, 1), (9, 1), (10, 1);

-- ============================================================================
-- 4. PRODUCTOS (ps_product, ps_product_lang, ps_product_shop, ps_stock_available)
-- ============================================================================

-- NOTA: Precios en ps_product se almacenan SIN impuestos (price = precio_base)
-- El precio final con IGV = price * 1.18
-- Los valores price aquí ya están calculados: precio_final / 1.18

INSERT IGNORE INTO `ps_product` (
    `id_product`, `id_manufacturer`, `id_tax_rules_group`, `id_category_default`, `reference`, `supplier_reference`, `location`, `width`, `height`, `depth`, `weight`, `quantity`, `minimal_quantity`, `low_stock_threshold`, `visibility`, `additional_shipping_cost`, `unity`, `unit_price_ratio`, `price`, `wholesale_price`, `id_currency`, `id_shop_default`, `id_supplier`, `id_shop`, `advanced_stock_management`, `depends_on_stock`, `state`, `available_for_order`, `available_date`, `condition`, `show_price`, `indexed`, `cache_default_attribute`, `date_add`, `date_upd`
) VALUES
-- 1. Gigabyte RTX 5060 Ti EAGLE MAX OC 16GB
(1, 1, 1, 3, 'AZA-GPU-5060TI', '', '', 0, 0, 0, 1.2, 8, 1, 3, 'both', 0, '', 0, 2110.169492, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 2. Kingston FURY Beast RGB 16GB DDR5 5600MHz
(2, 6, 1, 5, 'AZA-RAM-5600', '', '', 0, 0, 0, 0.15, 25, 1, 5, 'both', 0, '', 0, 271.186441, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 3. Intel Core Ultra 5 Series 2
(3, 3, 1, 2, 'AZA-CPU-ULTRA5', '', '', 0, 0, 0, 0.05, 12, 1, 5, 'both', 0, '', 0, 1144.067797, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 4. AMD Ryzen 7 7800X3D
(4, 4, 1, 2, 'AZA-CPU-7800X3D', '', '', 0, 0, 0, 0.05, 15, 1, 5, 'both', 0, '', 0, 1482.203390, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 5. ASUS ROG Strix B650E-F Gaming WiFi
(5, 5, 1, 4, 'AZA-MB-B650E', '', '', 0, 0, 0, 0.8, 12, 1, 3, 'both', 0, '', 0, 1000.000000, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 6. Samsung 990 PRO 2TB
(6, 7, 1, 6, 'AZA-SSD-990PRO', '', '', 0, 0, 0, 0.01, 20, 1, 5, 'both', 0, '', 0, 644.067797, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 7. Corsair RM850e 850W
(6, 7, 1, 7, 'AZA-PSU-850E', '', '', 0, 0, 0, 1.5, 18, 1, 3, 'both', 0, '', 0, 440.677966, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 8. Lenovo Legion Pro 5 RTX 4070
(7, 9, 1, 1, 'AZA-LAP-LEGION', '', '', 0, 0, 0, 2.5, 10, 1, 2, 'both', 0, '', 0, 5500.000000, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 8. ASUS ROG Strix G16 Core i7 / RTX 4060
(8, 5, 1, 1, 'AZA-LAP-STRIX', '', '', 0, 0, 0, 2.3, 14, 1, 2, 'both', 0, '', 0, 4483.050847, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW()),

-- 9. Gigabyte RTX 5060 Ti EAGLE MAX OC 16GB
(9, 1, 1, 3, 'AZA-GPU-5060TI', '', '', 0, 0, 0, 1.2, 8, 1, 3, 'both', 0, '', 0, 2110.169492, 0, 1, 1, 0, 1, 0, 1, 'new', 1, '2025-01-01', 'new', 1, 1, 0, NOW(), NOW());

-- Traducciones de productos (es-PE)
INSERT IGNORE INTO `ps_product_lang` (
    `id_product`, `id_lang`, `id_shop`, `name`, `description`, `description_short`, `link_rewrite`, `meta_title`, `meta_description`, `meta_keywords`, `available_now`, `available_later`
) VALUES
-- 1. Gigabyte RTX 5060 Ti EAGLE MAX OC 16GB
(9, 1, 1, 'Tarjeta de Video Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB',
'Tarjeta gráfica Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC con 16GB GDDR7, arquitectura Blackwell, DLSS 4 y Ray Tracing de 4ta generación. Ideal para gaming 1440p y 4K.',
'16GB GDDR7, Arquitectura Blackwell, DLSS 4, Ray Tracing 4ta Gen, EAGLE MAX OC',
'tarjeta-de-video-gigabyte-geforce-rtx-5060-ti-eagle-max-oc-16gb',
'Tarjeta de Video Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB - AZAÑERO TECH',
'Tarjeta gráfica Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB GDDR7. DLSS 4, Ray Tracing 4ta gen, arquitectura Blackwell.',
'tarjeta grafica, gigabyte, rtx, 5060, ti, 16gb, gddr7, dlss, raytracing',
'En stock', 'Pedidos anticipados'),

-- 2. Kingston FURY Beast RGB 16GB DDR5 5600MHz
(2, 1, 1, 'Memoria RAM Kingston FURY Beast RGB 16GB DDR5 5600MHz',
'Memoria RAM Kingston FURY Beast RGB 16GB DDR5-5600MHz CL40. Disipador de aluminio, RGB personalizable, Intel XMP 3.0 y AMD EXPO. Ideal para gaming y productividad.',
'16GB DDR5-5600MHz CL40, RGB iCUE, Intel XMP 3.0 / AMD EXPO',
'memoria-ram-kingston-fury-beast-rgb-ddr5-16gb',
'Kingston FURY Beast RGB 16GB DDR5 5600MHz - AZAÑERO TECH',
'Memoria RAM Kingston FURY Beast RGB 16GB DDR5-5600MHz CL40. RGB, XMP 3.0/EXPO.',
'memoria, ram, kingston, fury, ddr5, 5600, rgb, 16gb',
'En stock', 'Pedidos anticipados'),

-- 3. Intel Core Ultra 5 Series 2
(3, 1, 1, 'Procesador Intel Core Ultra 5 Series 2',
'Procesador Intel Core Ultra 5 Series 2 (Arrow Lake). 14 núcleos (6P + 8E), 20 hilos, hasta 5.0 GHz, caché L3 24MB. Socket LGA1851, soporte DDR5, PCIe 5.0.',
'14 núcleos (6P+8E), 20 hilos, 5.0 GHz, 24MB L3, Socket LGA1851, DDR5/PCIe 5.0',
'procesador-intel-core-ultra-5-series-2',
'Intel Core Ultra 5 Series 2 - AZAÑERO TECH',
'Procesador Intel Core Ultra 5 Series 2 (Arrow Lake). 14C/20H, 5.0 GHz, LGA1851, DDR5/PCIe 5.0.',
'procesador, intel, ultra-5, arrow-lake, procesador, ddr5',
'En stock', 'Pedidos anticipados'),

-- 4. AMD Ryzen 7 7800X3D
(4, 1, 1, 'Procesador AMD Ryzen 7 7800X3D 5.0GHz AM5',
'Procesador AMD Ryzen 7 7800X3D con tecnología 3D V-Cache. 8 núcleos, 16 hilos, hasta 5.0 GHz, 96MB caché L3. Socket AM5, soporte DDR5, PCIe 5.0. Ideal para gaming extremo.',
'8 núcleos, 16 hilos, 96MB 3D V-Cache, hasta 5.0 GHz, Socket AM5, DDR5/PCIe 5.0',
'procesador-amd-ryzen-7-7800x3d',
'Procesador AMD Ryzen 7 7800X3D - AZAÑERO TECH',
'Procesador AMD Ryzen 7 7800X3D con 3D V-Cache para gaming extremo. 8C/16H, 96MB L3, 5.0 GHz Boost. Socket AM5.',
'procesador, amd, ryzen, 7800x3d, v-cache, gaming, am5',
'En stock', 'Pedidos anticipados'),

-- 5. ASUS ROG Strix B650E-F Gaming WiFi
(5, 1, 1, 'Placa Madre ASUS ROG Strix B650E-F Gaming WiFi',
'Placa madre ATX para Ryzen 7000/8000/9000 (Socket AM5). Chipset B650E, VRM 14+2 fases 80A, 4x DDR5 slots (hasta 128GB, OC 6400+), 2x PCIe 5.0 M.2, 1x PCIe 5.0 x16, WiFi 7, 2.5G LAN, USB 20Gbps Type-C.',
'Socket AM5, B650E, VRM 14+2 fases, 4x DDR5, 2x PCIe 5.0 M.2, WiFi 7, USB 20Gbps',
'placa-madre-asus-rog-strix-b650e-f',
'ASUS ROG Strix B650E-F Gaming WiFi - AZAÑERO TECH',
'Placa madre ASUS ROG Strix B650E-F para Ryzen 7000/9000. B650E, VRM 14+2, DDR5, PCIe 5.0, WiFi 7.',
'placa madre, asus, rog, b650e, am5, ddr5, pcie5, wifi7',
'En stock', 'Pedidos anticipados'),

-- 6. Samsung 990 PRO 2TB
(6, 1, 1, 'SSD NVMe Samsung 990 PRO 2TB PCIe 4.0',
'SSD NVMe PCIe 4.0 de última generación con controlador Samsung Pascal. Lectura secuencial 7450 MB/s, escritura 6900 MB/s. 2TB capacidad, factor de forma M.2 2280. Caché DRAM LPDDR4 2GB. Garantía 5 años o 1200 TBW.',
'2TB PCIe 4.0, 7450/6900 MB/s, M.2 2280, DRAM 2GB, 5 años / 1200 TBW',
'ssd-nvme-samsung-990-pro-2tb',
'Samsung 990 PRO 2TB NVMe PCIe 4.0 - AZAÑERO TECH',
'SSD Samsung 990 PRO 2TB NVMe PCIe 4.0. 7450/6900 MB/s, M.2 2280, DRAM 2GB, 5 años garantía.',
'ssd, nvme, samsung, 990 pro, 2tb, pcie4, m2',
'En stock', 'Pedidos anticipados'),

-- 7. Corsair RM850e 850W
(7, 1, 1, 'Fuente Corsair RM850e 850W 80+ Gold Full Modular',
'Fuente ATX 3.0 / PCIe 5.0 lista para RTX 40-series. 850W continuos, certificación 80+ Gold, full modular. Condensadores japoneses 105°C. Ventilador 140mm rifle bearing con modo Zero RPM. Incluye cable 12VHPWR nativo. Garantía 10 años.',
'850W 80+ Gold, ATX 3.0 / PCIe 5.0, Full Modular, 12VHPWR nativo, 10 años garantía',
'fuente-corsair-rm850e-850w',
'Corsair RM850e 850W 80+ Gold ATX 3.0 - AZAÑERO TECH',
'Fuente Corsair RM850e 850W 80+ Gold Full Modular. ATX 3.0, PCIe 5.0, 12VHPWR nativo, 10 años.',
'fuente, corsair, rm850e, 850w, gold, atx3, modular, 12vhpwr',
'En stock', 'Pedidos anticipados'),

-- 8. Lenovo Legion Pro 5 RTX 4070
(8, 1, 1, 'Laptop Gamer Lenovo Legion Pro 5 RTX 4070',
'Laptop gamer Lenovo Legion Pro 5 con RTX 4070, procesador Ryzen 7, 32GB DDR5, 1TB SSD, pantalla 16" WQXGA 240Hz. Teclado RGB, cámara 1080p con obturador de privacidad.',
'Ryzen 7, RTX 4070 8GB, 32GB DDR5, 1TB SSD, 16" WQXGA 240Hz, RGB',
'laptop-gamer-lenovo-legion-pro-5-rtx-4070',
'Lenovo Legion Pro 5 RTX 4070 - AZAÑERO TECH',
'Laptop gamer Lenovo Legion Pro 5 con RTX 4070, Ryzen 7, 32GB DDR5, 1TB SSD, 16" WQXGA 240Hz.',
'laptop, lenovo, legion, pro-5, rtx-4070, wqxga',
'En stock', 'Pedidos anticipados'),

-- 8. ASUS ROG Strix G16 Core i7 / RTX 4060
(8, 1, 1, 'Laptop ASUS ROG Strix G16 Core i7 / RTX 4060',
'Laptop ASUS ROG Strix G16 con Intel Core i7, RTX 4060, 16GB DDR5, 512GB SSD, pantalla 16" FHD 165Hz. Diseño gamer con iluminación Aura Sync, teclado con curso de 1.7mm.',
'i7, RTX 4060 8GB, 16GB DDR5, 512GB SSD, 16" FHD 165Hz, RGB',
'laptop-asus-rog-strix-g16-core-i7-rtx-4060',
'ASUS ROG Strix G16 Core i7 / RTX 4060 - AZAÑERO TECH',
'Laptop ASUS ROG Strix G16 con Intel Core i7, RTX 4060, 16GB DDR5, 512GB SSD, 16" FHD 165Hz.',
'laptop, asus, rog, strix-g16, rtx-4060, fhd',
'En stock', 'Pedidos anticipados'),

-- 9. Gigabyte RTX 5060 Ti EAGLE MAX OC 16GB
(9, 1, 1, 'Tarjeta de Video Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB',
'Tarjeta gráfica Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC con 16GB GDDR7, arquitectura Blackwell, DLSS 4 y Ray Tracing de 4ta generación. Ideal para gaming 1440p y 4K.',
'16GB GDDR7, Arquitectura Blackwell, DLSS 4, Ray Tracing 4ta Gen, EAGLE MAX OC',
'tarjeta-de-video-gigabyte-geforce-rtx-5060-ti-eagle-max-oc-16gb',
'Tarjeta de Video Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB - AZAÑERO TECH',
'Tarjeta gráfica Gigabyte GeForce RTX 5060 Ti EAGLE MAX OC 16GB GDDR7. DLSS 4, Ray Tracing 4ta gen, arquitectura Blackwell.',
'tarjeta grafica, gigabyte, rtx, 5060, ti, 16gb, gddr7, dlss, raytracing',
'En stock', 'Pedidos anticipados');

-- Asociación producto-tienda (ps_product_shop)
INSERT IGNORE INTO `ps_product_shop` (`id_product`, `id_shop`, `id_category_default`, `id_tax_rules_group`, `price`, `wholesale_price`, `id_currency`, `id_supplier`, `available_for_order`, `active`, `show_price`, `date_add`, `date_upd`) VALUES
(1, 1, 3, 1, 2110.169492, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(2, 1, 5, 1, 271.186441, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(3, 1, 2, 1, 1144.067797, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(4, 1, 2, 1, 1482.203390, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(5, 1, 4, 1, 1000.000000, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(6, 1, 6, 1, 644.067797, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(6, 1, 7, 1, 440.677966, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(7, 1, 1, 1, 5500.000000, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(8, 1, 1, 1, 4483.050847, 0, 1, 0, 1, 1, 1, NOW(), NOW()),
(9, 1, 3, 1, 2110.169492, 0, 1, 0, 1, 1, 1, NOW(), NOW());

-- Stock disponible (ps_stock_available)
INSERT IGNORE INTO `ps_stock_available` (`id_product`, `id_product_attribute`, `id_shop`, `id_shop_group`, `quantity`, `depends_on_stock`, `out_of_stock`, `low_stock_alert`) VALUES
(1, 0, 1, 1, 8, 1, 2, 3),
(2, 0, 1, 1, 25, 1, 2, 5),
(3, 0, 1, 1, 12, 1, 2, 5),
(4, 0, 1, 1, 15, 1, 2, 5),
(5, 0, 1, 1, 12, 1, 2, 3),
(6, 0, 1, 1, 20, 1, 2, 5),
(7, 0, 1, 1, 18, 1, 2, 3),
(8, 0, 1, 1, 10, 1, 2, 2),
(9, 0, 1, 1, 8, 1, 2, 3);

-- ============================================================================
-- 5. RELACIONES PRODUCTO-CATEGORÍA (ps_category_product)
-- ============================================================================

INSERT IGNORE INTO `ps_category_product` (`id_category`, `id_product`, `position`) VALUES
(1, 1, 1), (3, 1, 1),  -- GPU en raíz y Tarjetas Gráficas
(1, 2, 2), (5, 2, 1),  -- RAM en raíz y Memorias RAM
(1, 3, 3), (2, 3, 1),  -- Intel CPU en raíz y Procesadores
(1, 4, 4), (2, 4, 1),  -- AMD CPU en raíz y Procesadores
(1, 5, 5), (4, 5, 1),  -- Motherboard en raíz y Placas Madre
(1, 6, 6), (6, 6, 1),  -- SSD en raíz y Almacenamiento
(1, 7, 7), (7, 7, 1),  -- PSU en raíz y Fuentes y Cases
(1, 8, 8), (1, 8, 1),  -- Laptop Lenovo en raíz y Laptops
(1, 9, 9), (3, 9, 1);  -- GPU Gigabyte en raíz y Tarjetas Gráficas

-- ============================================================================
-- 6. ETIQUETAS / TAGS (ps_tag, ps_tag_lang, ps_product_tag)
-- ============================================================================

INSERT IGNORE INTO `ps_tag` (`id_tag`, `id_lang`) VALUES
(1, 1), (2, 1), (3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (8, 1), (9, 1), (10, 1),
(11, 1), (12, 1), (13, 1), (14, 1), (15, 1), (16, 1), (17, 1), (18, 1), (19, 1), (20, 1),
(21, 1), (22, 1), (23, 1), (24, 1), (25, 1), (26, 1), (27, 1), (28, 1), (29, 1), (30, 1);

INSERT IGNORE INTO `ps_tag_lang` (`id_tag`, `id_lang`, `name`) VALUES
(1, 1, 'gaming'), (2, 1, 'gigabyte'), (3, 1, 'rtx'), (4, 1, '5060ti'), (5, 1, 'gddr7'),
(6, 1, 'nvidia'), (7, 1, 'kingston'), (8, 1, 'fury'), (9, 1, 'ddr5'), (10, 1, '5600mhz'),
(11, 1, 'intel'), (12, 1, 'ultra5'), (13, 1, 'arrowlake'), (14, 1, 'procesador'), (15, 1, 'ddr5'),
(16, 1, 'amd'), (17, 1, 'ryzen7'), (18, 1, '7800x3d'), (18, 1, 'v-cache'), (20, 1, 'am5'),
(21, 1, 'asus'), (22, 1, 'b650e'), (23, 1, 'am5'), (24, 1, 'ddr5'), (25, 1, 'pcie5'),
(26, 1, 'samsung'), (27, 1, 'ssd'), (28, 1, 'nvme'), (29, 1, '990pro'), (30, 1, '2tb'),
(31, 1, 'corsair'), (32, 1, 'fuente'), (33, 1, '850w'), (34, 1, 'gold'), (35, 1, 'atx3'),
(36, 1, 'lenovo'), (37, 1, 'legion'), (38, 1, 'laptop-gamer'), (39, 1, 'rtx-4070'), (40, 1, 'wqxga'),
(41, 1, 'asus'), (42, 1, 'rog'), (43, 1, 'strix-g16'), (44, 1, 'laptop-gamer'), (45, 1, 'rtx-4060');

-- Relación producto-tag
INSERT IGNORE INTO `ps_product_tag` (`id_product`, `id_tag`) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 7), (2, 8), (2, 9), (2, 10),
(3, 1), (3, 11), (3, 12), (3, 13), (3, 14), (3, 15),
(4, 1), (4, 16), (4, 17), (4, 18), (4, 19), (4, 20),
(5, 1), (5, 21), (5, 22), (5, 23), (5, 24), (5, 25),
(6, 1), (6, 26), (6, 27), (6, 28), (6, 29), (6, 30),
(7, 1), (7, 31), (7, 32), (7, 33), (7, 34), (7, 35),
(8, 1), (8, 36), (8, 37), (8, 38), (8, 39), (8, 40),
(9, 1), (9, 2), (9, 3), (9, 4), (9, 5);

-- ============================================================================
-- 7. IMÁGENES (ps_image, ps_image_lang, ps_image_shop)
-- ============================================================================
-- NOTA: Las imágenes se almacenan en assets/img/ con nombres específicos

INSERT IGNORE INTO `ps_image` (`id_image`, `id_product`, `position`, `cover`) VALUES
(1, 1, 1, 1), (2, 1, 2, 0),
(3, 2, 1, 1), (4, 2, 2, 0),
(5, 3, 1, 1), (6, 3, 2, 0),
(7, 4, 1, 1), (8, 4, 2, 0),
(9, 5, 1, 1), (10, 5, 2, 0),
(11, 6, 1, 1), (12, 6, 2, 0),
(13, 7, 1, 1), (14, 7, 2, 0),
(15, 8, 1, 1), (16, 8, 2, 0),
(17, 9, 1, 1), (18, 9, 2, 0);

INSERT IGNORE INTO `ps_image_lang` (`id_image`, `id_lang`, `legend`) VALUES
(1, 1, 'Gigabyte RTX 5060 Ti EAGLE MAX OC - Vista frontal'),
(2, 1, 'Gigabyte RTX 5060 Ti EAGLE MAX OC - Detalle ventiladores'),
(3, 1, 'Kingston FURY Beast RGB DDR5 - Kit 16GB'),
(4, 1, 'Kingston FURY Beast RGB DDR5 - Perfil disipador'),
(5, 1, 'Intel Core Ultra 5 Series 2 - Vista frontal'),
(6, 1, 'Intel Core Ultra 5 Series 2 - Socket LGA1851'),
(7, 1, 'AMD Ryzen 7 7800X3D - Vista frontal'),
(8, 1, 'AMD Ryzen 7 7800X3D - Socket AM5'),
(9, 1, 'ASUS ROG Strix B650E-F - Vista frontal'),
(10, 1, 'ASUS ROG Strix B650E-F - Panel I/O trasero'),
(11, 1, 'Samsung 990 PRO 2TB - Vista frontal'),
(12, 1, 'Samsung 990 PRO 2TB - Factor forma M.2'),
(13, 1, 'Corsair RM850e 850W - Vista frontal'),
(14, 1, 'Corsair RM850e 850W - Cables modulares'),
(15, 1, 'Lenovo Legion Pro 5 RTX 4070 - Vista frontal'),
(16, 1, 'Lenovo Legion Pro 5 RTX 4070 - Teclado RGB'),
(17, 1, 'ASUS ROG Strix G16 Core i7 - Vista frontal'),
(18, 1, 'ASUS ROG Strix G16 Core i7 - Teclado RGB');

INSERT IGNORE INTO `ps_image_shop` (`id_image`, `id_shop`, `cover`) VALUES
(1, 1, 1), (2, 1, 0), (3, 1, 1), (4, 1, 0), (5, 1, 1), (6, 1, 0),
(7, 1, 1), (8, 1, 0), (9, 1, 1), (10, 1, 0), (11, 1, 1), (12, 1, 0),
(13, 1, 1), (14, 1, 0), (15, 1, 1), (16, 1, 0), (17, 1, 1), (18, 1, 0);

-- ============================================================================
-- 8. CARACTERÍSTICAS / ATRIBUTOS (ps_feature, ps_feature_lang, ps_feature_product)
-- ============================================================================

INSERT IGNORE INTO `ps_feature` (`id_feature`, `position`) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8);

INSERT IGNORE INTO `ps_feature_lang` (`id_feature`, `id_lang`, `name`) VALUES
(1, 1, 'Núcleos / Hilos'), (2, 1, 'Frecuencia Base / Boost'),
(3, 1, 'Caché L3'), (4, 1, 'Socket'), (5, 1, 'Memoria Soportada'),
(6, 1, 'TDP'), (7, 1, 'VRAM'), (8, 1, 'Interfaz / Factor Forma');

-- Valores por producto
INSERT IGNORE INTO `ps_feature_product` (`id_feature`, `id_product`, `id_lang`, `value`) VALUES
-- Gigabyte RTX 5060 Ti
(7, 1, 1, '16GB GDDR7'), (8, 1, 1, 'PCIe 5.0 x16'), (6, 1, 1, '220W'),
-- Kingston FURY Beast
(5, 2, 1, 'DDR5-5600 CL40'), (8, 2, 1, 'DIMM 288-pin'),
-- Intel Core Ultra 5
(1, 3, 1, '14 / 20'), (2, 3, 1, '4.2 / 5.0 GHz'), (3, 3, 1, '24MB L3'),
(4, 3, 1, 'LGA1851'), (5, 3, 1, 'DDR5-5600'), (6, 3, 1, '125W'),
-- AMD Ryzen 7 7800X3D
(1, 4, 1, '8 / 16'), (2, 4, 1, '4.2 / 5.0 GHz'), (3, 4, 1, '96MB (3D V-Cache)'),
(4, 4, 1, 'AM5'), (5, 4, 1, 'DDR5-5200'), (6, 4, 1, '120W'),
-- ASUS ROG Strix B650E-F
(4, 5, 1, 'AM5'), (5, 5, 1, 'DDR5-6400+ (OC)'),
-- Samsung 990 PRO
(5, 6, 1, 'PCIe 4.0 x4 NVMe'), (8, 6, 1, 'M.2 2280'),
-- Corsair RM850e
(6, 7, 1, '850W'), (8, 7, 1, 'ATX 3.0 / PCIe 5.0'),
-- Lenovo Legion Pro 5
(8, 8, 1, '16" WQXGA 240Hz'),
-- ASUS ROG Strix G16
(8, 9, 1, '16" FHD 165Hz');

-- ============================================================================
-- 9. REGLAS DE PRECIOS ESPECÍFICAS (ps_specific_price) - Ofertas
-- ============================================================================

-- RTX 5060 Ti: Precio anterior 2799 -> 2499 (oferta)
INSERT IGNORE INTO `ps_specific_price` (`id_product`, `id_shop`, `id_currency`, `id_country`, `id_group`, `id_product_attribute`, `price`, `from_quantity`, `reduction`, `reduction_type`, `reduction_tax`, `from`, `to`) VALUES
(9, 1, 1, 0, 0, 0, 2110.169492, 1, 0.1071, 'percentage', 1, '2025-01-01', '2025-12-31');

-- Intel Core Ultra 5: 1599 -> 1350 (oferta)
INSERT IGNORE INTO `ps_specific_price` (`id_product`, `id_shop`, `id_currency`, `id_country`, `id_group`, `id_product_attribute`, `price`, `from_quantity`, `reduction`, `reduction_type`, `reduction_tax`, `from`, `to`) VALUES
(3, 1, 1, 0, 0, 0, 1144.067797, 1, 0.1557, 'percentage', 1, '2025-01-01', '2025-12-31');

-- Samsung 990 PRO: 849 -> 760 (oferta)
INSERT IGNORE INTO `ps_specific_price` (`id_product`, `id_shop`, `id_currency`, `id_country`, `id_group`, `id_product_attribute`, `price`, `from_quantity`, `reduction`, `reduction_type`, `reduction_tax`, `from`, `to`) VALUES
(6, 1, 1, 0, 0, 0, 644.067797, 1, 0.1048, 'percentage', 1, '2025-01-01', '2025-12-31');

-- ASUS ROG Strix G16: 5899 -> 5290 (oferta)
INSERT IGNORE INTO `ps_specific_price` (`id_product`, `id_shop`, `id_currency`, `id_country`, `id_group`, `id_product_attribute`, `price`, `from_quantity`, `reduction`, `reduction_type`, `reduction_tax`, `from`, `to`) VALUES
(8, 1, 1, 0, 0, 0, 4483.050847, 1, 0.1032, 'percentage', 1, '2025-01-01', '2025-12-31');

-- ============================================================================
-- REACTIVAR CLAVES FORÁNEAS
-- ============================================================================
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- VERIFICACIÓN POST-IMPORTACIÓN
-- ============================================================================
-- Ejecutar estas consultas para verificar integridad:
-- SELECT COUNT(*) FROM ps_product WHERE active = 1;           -- Debe ser 9
-- SELECT COUNT(*) FROM ps_category WHERE active = 1;          -- Debe ser 7
-- SELECT COUNT(*) FROM ps_manufacturer WHERE active = 1;      -- Debe ser 10
-- SELECT COUNT(*) FROM ps_product_shop WHERE id_shop = 1;     -- Debe ser 9
-- SELECT COUNT(*) FROM ps_stock_available WHERE id_shop = 1;  -- Debe ser 9
-- SELECT p.reference, pl.name, ps.price, ps.price * 1.18 as precio_con_igv
-- FROM ps_product p
-- JOIN ps_product_lang pl ON p.id_product = pl.id_product
-- JOIN ps_product_shop ps ON p.id_product = ps.id_product
-- WHERE pl.id_lang = 1 AND ps.id_shop = 1;
-- ============================================================================