-- =====================================================
-- ESQUEMA INICIAL PARA API COMUNITARIA DOLORES HIDALGO
-- =====================================================

-- Crear extensión para UUID (opcional, para IDs más seguros)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- TABLAS CATÁLOGO (independientes)
-- =====================================================

-- Comunidades donde viven los artesanos
CREATE TABLE comunidades (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    municipio VARCHAR(100) NOT NULL DEFAULT 'Dolores Hidalgo',
    descripcion TEXT,
    latitud DECIMAL(10, 8),      -- Para geolocalización futura
    longitud DECIMAL(11, 8),
    activo BOOLEAN DEFAULT true,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT comunidades_nombre_activo_unique UNIQUE (nombre, activo)
);

-- Comentarios para documentación
COMMENT ON TABLE comunidades IS 'Comunidades, ranchos y colonias de Dolores Hidalgo';
COMMENT ON COLUMN comunidades.nombre IS 'Nombre de la comunidad (ej: Rancho El Llanito)';
COMMENT ON COLUMN comunidades.municipio IS 'Siempre Dolores Hidalgo, pero flexible para expansión';

-- Oficios tradicionales
CREATE TABLE oficios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    categoria VARCHAR(50),        -- alfarería, textil, cuero, madera, etc.
    imagen_url TEXT,              -- Imagen representativa
    activo BOOLEAN DEFAULT true,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE oficios IS 'Oficios y artesanías tradicionales de la región';

-- =====================================================
-- TABLA PRINCIPAL: ARTESANOS
-- =====================================================

CREATE TABLE artesanos (
    id SERIAL PRIMARY KEY,
    -- Datos personales
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100),
    email VARCHAR(200) UNIQUE,
    telefono VARCHAR(20),
    
    -- Relaciones
    comunidad_id INTEGER REFERENCES comunidades(id) ON DELETE SET NULL,
    oficio_principal_id INTEGER REFERENCES oficios(id) ON DELETE SET NULL,
    
    -- Datos profesionales
    años_experiencia INTEGER CHECK (años_experiencia >= 0 AND años_experiencia <= 100),
    biografia TEXT,
    frase_representativa VARCHAR(300),
    
    -- Multimedia y redes
    foto_url TEXT,
    foto_galeria TEXT[],           -- Array de URLs para múltiples fotos
    sitio_web VARCHAR(200),
    facebook VARCHAR(100),
    instagram VARCHAR(100),
    whatsapp VARCHAR(20),
    
    -- Ubicación del taller
    taller_direccion VARCHAR(300),
    taller_latitud DECIMAL(10, 8),
    taller_longitud DECIMAL(11, 8),
    como_llegar TEXT,              -- Instrucciones en lenguaje natural
    
    -- Estado del registro
    verificado BOOLEAN DEFAULT false,        -- Verificado por la cámara/municipio
    verificado_por INTEGER,                    -- Usuario que verificó (futuro)
    fecha_verificacion TIMESTAMP,
    
    activo BOOLEAN DEFAULT true,
    destacado BOOLEAN DEFAULT false,          -- Para mostrar en portada
    visitas INTEGER DEFAULT 0,                 -- Contador de visitas al perfil
    
    -- Auditoría
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    registrado_por INTEGER,                    -- Usuario que registró (futuro)
    
    -- Restricciones
    CONSTRAINT email_formato CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT telefono_formato CHECK (telefono ~ '^[0-9+\-\s()]{10,20}$')
);

-- Índices para búsquedas frecuentes
CREATE INDEX idx_artesanos_comunidad ON artesanos(comunidad_id);
CREATE INDEX idx_artesanos_oficio ON artesanos(oficio_principal_id);
CREATE INDEX idx_artesanos_verificado ON artesanos(verificado);
CREATE INDEX idx_artesanos_destacado ON artesanos(destacado);
CREATE INDEX idx_artesanos_nombre ON artesanos(nombre);
CREATE INDEX idx_artesanos_activo ON artesanos(activo);

-- Índice de texto completo para búsquedas
CREATE INDEX idx_artesanos_busqueda ON artesanos 
USING GIN (to_tsvector('spanish', nombre || ' ' || COALESCE(apellidos, '') || ' ' || COALESCE(biografia, '')));

COMMENT ON TABLE artesanos IS 'Maestros artesanos de Dolores Hidalgo';
COMMENT ON COLUMN artesanos.verificado IS 'Indica si el artesano ha sido verificado por autoridades locales';

-- =====================================================
-- PRODUCTOS DE LOS ARTESANOS
-- =====================================================

CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    artesano_id INTEGER NOT NULL REFERENCES artesanos(id) ON DELETE CASCADE,
    
    -- Información básica
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    categoria VARCHAR(100),
    
    -- Precios y disponibilidad
    precio DECIMAL(10, 2) CHECK (precio >= 0),
    unidad VARCHAR(50) DEFAULT 'pieza',  -- pieza, docena, juego, etc.
    stock INTEGER DEFAULT 0 CHECK (stock >= 0),
    stock_disponible BOOLEAN GENERATED ALWAYS AS (stock > 0) STORED,
    
    -- Multimedia
    foto_url TEXT,
    foto_galeria TEXT[],
    video_url TEXT,
    
    -- Dimensiones (para piezas)
    peso_kg DECIMAL(8, 2),
    dimensiones_cm VARCHAR(100),  -- "30x20x15"
    
    -- Estado
    activo BOOLEAN DEFAULT true,
    destacado BOOLEAN DEFAULT false,
    visitas INTEGER DEFAULT 0,
    
    -- Auditoría
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Restricciones
    CONSTRAINT precio_consistente CHECK (precio IS NOT NULL OR stock = 0) -- Si no hay precio, no debe haber stock
);

-- Índices
CREATE INDEX idx_productos_artesano ON productos(artesano_id);
CREATE INDEX idx_productos_categoria ON productos(categoria);
CREATE INDEX idx_productos_precio ON productos(precio);

COMMENT ON TABLE productos IS 'Productos creados por los artesanos';

-- =====================================================
-- TABLAS AUXILIARES (relaciones muchos a muchos)
-- =====================================================

-- Artesanos pueden tener múltiples oficios (secundarios)
CREATE TABLE artesano_oficios (
    artesano_id INTEGER REFERENCES artesanos(id) ON DELETE CASCADE,
    oficio_id INTEGER REFERENCES oficios(id) ON DELETE CASCADE,
    es_principal BOOLEAN DEFAULT false,
    años_experiencia INTEGER,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (artesano_id, oficio_id)
);

-- Etiquetas para búsqueda facetada
CREATE TABLE etiquetas (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    categoria VARCHAR(50),
    activo BOOLEAN DEFAULT true
);

-- Productos pueden tener múltiples etiquetas
CREATE TABLE producto_etiquetas (
    producto_id INTEGER REFERENCES productos(id) ON DELETE CASCADE,
    etiqueta_id INTEGER REFERENCES etiquetas(id) ON DELETE CASCADE,
    PRIMARY KEY (producto_id, etiqueta_id)
);
