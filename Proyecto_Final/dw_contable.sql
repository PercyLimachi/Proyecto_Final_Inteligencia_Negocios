DROP DATABASE IF EXISTS dw_contable;
CREATE DATABASE dw_contable
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE dw_contable;

CREATE TABLE d_tiempo
(
    id_tiempo INT AUTO_INCREMENT PRIMARY KEY,

    fecha DATE NOT NULL,

    dia TINYINT NOT NULL,

    mes TINYINT NOT NULL,

    nombre_mes VARCHAR(20) NOT NULL,

    trimestre TINYINT NOT NULL,

    semestre TINYINT NOT NULL,

    anio SMALLINT NOT NULL,

    dia_semana TINYINT NOT NULL,

    nombre_dia VARCHAR(20) NOT NULL,

    es_fin_semana BOOLEAN NOT NULL,

    UNIQUE(fecha)
);

CREATE TABLE d_empresa
(
    id_empresa_dw INT AUTO_INCREMENT PRIMARY KEY,

    id_empresa INT NOT NULL,

    razon_social VARCHAR(255) NOT NULL,

    nit VARCHAR(50),

    direccion VARCHAR(255),

    telefono VARCHAR(50),

    correo VARCHAR(120),

    actividad VARCHAR(200),

    estado TINYINT,

    INDEX idx_empresa(id_empresa)
);
DROP TABLE d_punto_venta
CREATE TABLE d_punto_venta
(
    id_punto_venta_dw INT AUTO_INCREMENT PRIMARY KEY,

    id_punto_venta INT NOT NULL,

    id_empresa INT,

    numero_sucursal INT,

    nombre VARCHAR(150),

    direccion VARCHAR(255),

    INDEX idx_punto(id_punto_venta),

    INDEX idx_empresa(id_empresa)
);

CREATE TABLE d_responsable
(
    id_responsable_dw INT AUTO_INCREMENT PRIMARY KEY,

    id_persona INT,

    nombre_completo VARCHAR(250),

    ci VARCHAR(30),

    telefono VARCHAR(50),

    tipo_responsable VARCHAR(80),

    estado TINYINT,

    INDEX idx_persona(id_persona)
);

CREATE TABLE d_cliente
(
    id_cliente_dw INT AUTO_INCREMENT PRIMARY KEY,

    nit_cliente VARCHAR(50),

    razon_social VARCHAR(255),

    origen VARCHAR(30),

    INDEX idx_cliente(nit_cliente)
);

CREATE TABLE d_proveedor
(
    id_proveedor_dw INT AUTO_INCREMENT PRIMARY KEY,

    nit_proveedor VARCHAR(50),

    razon_social VARCHAR(255),

    origen VARCHAR(30),

    INDEX idx_proveedor(nit_proveedor)
);

CREATE TABLE d_cuenta
(
    id_cuenta_dw INT AUTO_INCREMENT PRIMARY KEY,

    id_cuenta INT,

    codigo VARCHAR(30),

    nombre VARCHAR(150),

    tipo VARCHAR(50),

    nivel INT,

    cuenta_padre INT,

    estado TINYINT,

    INDEX idx_cuenta(id_cuenta),

    INDEX idx_codigo(codigo)
);

CREATE TABLE d_periodo
(
    id_periodo_dw INT AUTO_INCREMENT PRIMARY KEY,

    id_periodo INT,

    gestion INT,

    mes INT,

    nombre_mes VARCHAR(20),

    fecha_inicio DATE,

    fecha_fin DATE,

    estado VARCHAR(30),

    INDEX idx_periodo(id_periodo),

    INDEX idx_gestion(gestion, mes)
);

/*=============================================================
    TABLA DE HECHOS : VENTAS
=============================================================*/

CREATE TABLE dw_ventas
(
    id_venta_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,
    id_empresa_dw INT NOT NULL,
    id_punto_venta_dw INT NOT NULL,
    id_cliente_dw INT NULL,
    id_responsable_dw INT,
    id_cuenta_dw INT,

    origen VARCHAR(20) NOT NULL,

    numero_factura BIGINT,

    cantidad_facturas INT DEFAULT 1,

    subtotal DECIMAL(18,2),

    importe_total DECIMAL(18,2),

    importe_neto DECIMAL(18,2),

    importe_exento DECIMAL(18,2),

    importe_ice DECIMAL(18,2),

    descuento DECIMAL(18,2),

    debito_fiscal DECIMAL(18,2),

    importe_card DECIMAL(18,2),

    importe_iehd DECIMAL(18,2),

    importe_ipj DECIMAL(18,2),

    INDEX idx_fecha(id_tiempo),

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw),

    FOREIGN KEY (id_punto_venta_dw)
        REFERENCES d_punto_venta(id_punto_venta_dw),

    FOREIGN KEY (id_cliente_dw)
        REFERENCES d_cliente(id_cliente_dw),

    FOREIGN KEY (id_responsable_dw)
        REFERENCES d_responsable(id_responsable_dw),

    FOREIGN KEY (id_cuenta_dw)
        REFERENCES d_cuenta(id_cuenta_dw)
);
/*=============================================================
    TABLA DE HECHOS : COMPRAS
=============================================================*/

CREATE TABLE dw_compras
(
    id_compra_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,

    id_empresa_dw INT NOT NULL,

    id_proveedor_dw INT NOT NULL,

    id_punto_venta_dw INT,

    id_cuenta_dw INT,

    origen VARCHAR(30),

    numero_factura BIGINT,

    cantidad_compras INT DEFAULT 1,

    subtotal DECIMAL(18,2),

    importe_total DECIMAL(18,2),

    importe_neto DECIMAL(18,2),

    importe_exento DECIMAL(18,2),

    importe_ice DECIMAL(18,2),

    credito_fiscal DECIMAL(18,2),

    descuento DECIMAL(18,2),

    base_imponible DECIMAL(18,2),

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw),

    FOREIGN KEY (id_proveedor_dw)
        REFERENCES d_proveedor(id_proveedor_dw),

    FOREIGN KEY (id_punto_venta_dw)
        REFERENCES d_punto_venta(id_punto_venta_dw),

    FOREIGN KEY (id_cuenta_dw)
        REFERENCES d_cuenta(id_cuenta_dw)
);

/*=============================================================
    TABLA DE HECHOS : PAGOS
=============================================================*/

CREATE TABLE dw_pagos
(
    id_pago_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,

    id_empresa_dw INT NOT NULL,

    id_responsable_dw INT,

    monto_pagado DECIMAL(18,2),

    saldo DECIMAL(18,2),

    deuda DECIMAL(18,2),

    cantidad_pagos INT DEFAULT 1,

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw),

    FOREIGN KEY (id_responsable_dw)
        REFERENCES d_responsable(id_responsable_dw)
);

/*=============================================================
    TABLA DE HECHOS : NÓMINA
=============================================================*/

CREATE TABLE dw_nomina
(
    id_nomina_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,

    id_empresa_dw INT NOT NULL,

    id_responsable_dw INT,

    sueldo DECIMAL(18,2),

    haber_basico DECIMAL(18,2),

    afp DECIMAL(18,2),

    afp_patronal DECIMAL(18,2),

    cns DECIMAL(18,2),

    aguinaldo DECIMAL(18,2),

    indemnizacion DECIMAL(18,2),

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw),

    FOREIGN KEY (id_responsable_dw)
        REFERENCES d_responsable(id_responsable_dw)
);

/*=============================================================
    TABLA DE HECHOS : TRIBUTARIO
=============================================================*/

CREATE TABLE dw_tributario
(
    id_tributario_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,

    id_empresa_dw INT NOT NULL,

    ventas DECIMAL(18,2),

    compras DECIMAL(18,2),

    iva DECIMAL(18,2),

    it DECIMAL(18,2),

    iue DECIMAL(18,2),

    comision DECIMAL(18,2),

    nota_debito DECIMAL(18,2),

    saldo_it DECIMAL(18,2),

    saldo_mes_anterior DECIMAL(18,2),

    compras_no_sujetas DECIMAL(18,2),

    compras_subtotal DECIMAL(18,2),

    compras_descuentos DECIMAL(18,2),

    ventas_digitales DECIMAL(18,2),

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw)
);

/*=============================================================
    TABLA DE HECHOS : CIERRE CONTABLE
=============================================================*/

CREATE TABLE dw_cierre_contable
(
    id_cierre_dw BIGINT AUTO_INCREMENT PRIMARY KEY,

    id_tiempo INT NOT NULL,

    id_empresa_dw INT NOT NULL,

    id_periodo_dw INT NOT NULL,

    saldo DECIMAL(18,2),

    saldo_beneficios_sociales DECIMAL(18,2),

    saldo_sueldos DECIMAL(18,2),

    saldo_aportes DECIMAL(18,2),

    saldo_caja_salud DECIMAL(18,2),

    prevision_aguinaldo DECIMAL(18,2),

    prevision_beneficios_sociales DECIMAL(18,2),

    otros_saldos DECIMAL(18,2),

    FOREIGN KEY (id_tiempo)
        REFERENCES d_tiempo(id_tiempo),

    FOREIGN KEY (id_empresa_dw)
        REFERENCES d_empresa(id_empresa_dw),

    FOREIGN KEY (id_periodo_dw)
        REFERENCES d_periodo(id_periodo_dw)
);

-- ----------------
/*=============================================================
    ETL - DIMENSIÓN TIEMPO
=============================================================*/

DELETE FROM d_tiempo;
INSERT INTO d_tiempo
(
    fecha,
    dia,
    mes,
    nombre_mes,
    trimestre,
    semestre,
    anio,
    dia_semana,
    nombre_dia,
    es_fin_semana
)

SELECT DISTINCT

    fecha,

    DAY(fecha),

    MONTH(fecha),

    MONTHNAME(fecha),

    QUARTER(fecha),

    IF(MONTH(fecha)<=6,1,2),

    YEAR(fecha),

    DAYOFWEEK(fecha),

    DAYNAME(fecha),

    CASE
        WHEN DAYOFWEEK(fecha) IN (1,7)
        THEN TRUE
        ELSE FALSE
    END

FROM
(

SELECT fechaCliente AS fecha
FROM dyjdb.venta

UNION ALL

SELECT fechaCliente
FROM dyjdb.ventaestandar

UNION ALL

SELECT fechaCliente
FROM dyjdb.ventaestaciones

UNION ALL

SELECT fechaCliente
FROM dyjdb.ventaagrupadas

UNION ALL

SELECT fechaProv
FROM dyjdb.compra

UNION ALL

SELECT fechaProv
FROM dyjdb.compraestandar

UNION ALL

SELECT fecha
FROM dyjdb.pagos

UNION ALL

SELECT fecha_dev
FROM dyjdb.cp_sueldos_salarios

UNION ALL

SELECT fecha_cierre
FROM dyjdb.cp_cierre

) f

WHERE fecha IS NOT NULL
AND fecha >= '1000-01-01'

AND NOT EXISTS
(
    SELECT 1
    FROM d_tiempo t
    WHERE t.fecha=f.fecha
)

ORDER BY fecha;

/*=============================================================
    ETL - DIMENSIÓN EMPRESA
=============================================================*/


INSERT INTO d_empresa
(
    id_empresa,
    razon_social,
    nit,
    direccion,
    telefono,
    correo,
    actividad,
    estado
)

SELECT

    e.idempresa,

    TRIM(e.razonSocial),

    TRIM(CAST(e.nit AS CHAR)),

    TRIM(e.direccionFiscal),

    TRIM(e.telefonoFiscal),

    TRIM(e.correoAsignado),

    TRIM(e.actividad),

    e.estado

FROM dyjdb.empresa e

WHERE e.idempresa IS NOT NULL

AND NOT EXISTS
(
    SELECT 1
    FROM d_empresa d
    WHERE d.id_empresa = e.idempresa
);

/*=============================================================
    ETL - DIMENSIÓN PUNTO DE VENTA
=============================================================*/


INSERT INTO d_punto_venta
(
    id_punto_venta,
    id_empresa,
    numero_sucursal,
    nombre,
    direccion
)

SELECT

    p.idPuntoVenta,

    p.idEmpresa,

    p.num_sucursall,

    TRIM(p.nombre),

    TRIM(p.direccion_suc)

FROM dyjdb.puntoventa p

WHERE p.idPuntoVenta IS NOT NULL

AND NOT EXISTS
(
    SELECT 1
    FROM d_punto_venta d
    WHERE d.id_punto_venta = p.idPuntoVenta
);

/*=============================================================
    ETL - DIMENSIÓN RESPONSABLE
=============================================================*/

INSERT INTO d_responsable
(
    id_persona,
    nombre_completo,
    ci,
    telefono,
    tipo_responsable,
    estado
)

SELECT

    p.idpersona,

    TRIM(
	CONCAT_WS(' ',
	p.nombre,
	p.paterno,
	p.materno)
    ),

    TRIM(p.ci),

    TRIM(p.telefono),

    TRIM(r.tipoResponsable),

    p.estado

FROM dyjdb.responsable r

INNER JOIN dyjdb.persona p
ON p.idpersona = r.idPersona

WHERE p.idpersona IS NOT NULL
AND NOT EXISTS
(
    SELECT 1
    FROM d_responsable d
    WHERE d.id_persona = p.idpersona
);

/*=============================================================
    ETL - DIMENSIÓN CLIENTE
=============================================================*/



INSERT INTO d_cliente
(
    nit_cliente,
    razon_social
)

SELECT
    c.nit_cliente,
    MAX(c.razon_social)

FROM
(
    SELECT
        TRIM(CAST(nitCliente AS CHAR)) AS nit_cliente,
        TRIM(razonSocial) AS razon_social
    FROM dyjdb.venta

    UNION ALL

    SELECT
        TRIM(CAST(nitCliente AS CHAR)),
        TRIM(razonSocial)
    FROM dyjdb.ventaestandar

    UNION ALL

    SELECT
        TRIM(CAST(nitCliente AS CHAR)),
        TRIM(razonSocial)
    FROM dyjdb.ventaestaciones
) c

WHERE c.nit_cliente IS NOT NULL
AND c.nit_cliente <> ''

GROUP BY c.nit_cliente

HAVING NOT EXISTS
(
    SELECT 1
    FROM d_cliente d
    WHERE d.nit_cliente = c.nit_cliente
);

/*=============================================================
    ETL - DIMENSIÓN PROVEEDOR
=============================================================*/


INSERT INTO d_proveedor
(
    nit_proveedor,
    razon_social,
    origen
)

SELECT
    p.nit_proveedor,
    p.razon_social,
    p.origen

FROM
(
    SELECT
        TRIM(CAST(nitProv AS CHAR)) AS nit_proveedor,
        TRIM(razonSocialProv) AS razon_social,
        'COMPRA' AS origen
    FROM dyjdb.compra

    UNION

    SELECT
        TRIM(CAST(nitProv AS CHAR)),
        TRIM(razonSocialProv),
        'COMPRA_ESTANDAR'
    FROM dyjdb.compraestandar

) p

WHERE p.nit_proveedor IS NOT NULL
AND p.nit_proveedor <> ''

AND NOT EXISTS
(
    SELECT 1
    FROM d_proveedor d
    WHERE d.nit_proveedor = p.nit_proveedor
);

/*=============================================================
    ETL - DIMENSIÓN CUENTA
=============================================================*/


INSERT INTO d_cuenta
(
    id_cuenta,
    codigo,
    nombre,
    tipo,
    nivel,
    cuenta_padre,
    estado
)

SELECT

    idcuenta,

    TRIM(cod),

    TRIM(nombre),

    TRIM(tipo),

    nivel,

    pertenece,

    estado

FROM dyjdb.cuenta c
WHERE c.idcuenta IS NOT NULL
AND NOT EXISTS
(
    SELECT 1
    FROM d_cuenta d
    WHERE d.id_cuenta = c.idcuenta
);
--
/*=============================================================
    ETL - DIMENSIÓN PERIODO
=============================================================*/


INSERT INTO d_periodo
(
    id_periodo,
    gestion,
    mes,
    nombre_mes,
    fecha_inicio,
    fecha_fin,
    estado
)

SELECT
    cp.idperiodo,
    cp.gestion,
    cp.mes,
    cp.nombre_mes,
    cp.fecha_inicio,
    cp.fecha_fin,
    cp.estado
FROM dyjdb.control_periodos cp

WHERE NOT EXISTS
(
    SELECT 1
    FROM d_periodo d
    WHERE d.gestion = cp.gestion
      AND d.mes = cp.mes
);

-- Insertar los períodos históricos que existen en cp_cierre
INSERT INTO d_periodo
(
    id_periodo,
    gestion,
    mes,
    nombre_mes,
    fecha_inicio,
    fecha_fin,
    estado
)

SELECT
    NULL,
    YEAR(c.fecha_cierre),
    MONTH(c.fecha_cierre),
    MONTHNAME(c.fecha_cierre),
    DATE_FORMAT(c.fecha_cierre,'%Y-%m-01'),
    LAST_DAY(c.fecha_cierre),
    'HISTORICO'

FROM dyjdb.cp_cierre c

WHERE c.fecha_cierre >= '1000-01-01'

AND NOT EXISTS
(
    SELECT 1
    FROM d_periodo d
    WHERE d.gestion = YEAR(c.fecha_cierre)
      AND d.mes = MONTH(c.fecha_cierre)
);


/*=============================================================
    ETL - HECHOS VENTAS
    ORIGEN: venta
=============================================================*/

INSERT INTO dw_ventas
(
    id_tiempo,
    id_empresa_dw,
    id_punto_venta_dw,
    id_cliente_dw,
    id_responsable_dw,
    id_cuenta_dw,

    origen,

    numero_factura,

    cantidad_facturas,

    subtotal,

    importe_total,

    importe_neto,

    importe_exento,

    importe_ice,

    descuento,

    debito_fiscal,

    importe_card,

    importe_iehd,

    importe_ipj
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dpv.id_punto_venta_dw,

    dc.id_cliente_dw,

    dr.id_responsable_dw,

    dcu.id_cuenta_dw,

    'VENTA',

    v.numFact,

    1,

    v.totalFact,

    v.totalFact,

    v.importeNeto,

    v.importeExento,

    v.importeIce,

    0,

    v.debitoFiscal,

    0,

    0,

    0

FROM dyjdb.venta v

INNER JOIN d_tiempo dt
ON dt.fecha = v.fechaCliente

INNER JOIN d_punto_venta dpv
ON dpv.id_punto_venta = v.idpuntoVenta

INNER JOIN d_empresa de
ON de.id_empresa = dpv.id_empresa

INNER JOIN d_cliente dc
ON dc.nit_cliente = TRIM(CAST(v.nitCliente AS CHAR))

LEFT JOIN d_responsable dr
ON dr.id_persona = v.idresponsable

LEFT JOIN d_cuenta dcu
ON dcu.id_cuenta = v.idcuenta

WHERE v.fechaCliente >= '1000-01-01';
--
/*=============================================================
    ETL - HECHOS VENTAS
    ORIGEN: ventaestandar
=============================================================*/

INSERT INTO dw_ventas
(
    id_tiempo,
    id_empresa_dw,
    id_punto_venta_dw,
    id_cliente_dw,
    id_responsable_dw,
    id_cuenta_dw,

    origen,

    numero_factura,

    cantidad_facturas,

    subtotal,

    importe_total,

    importe_neto,

    importe_exento,

    importe_ice,

    descuento,

    debito_fiscal,

    importe_card,

    importe_iehd,

    importe_ipj
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dpv.id_punto_venta_dw,

    dc.id_cliente_dw,

    dr.id_responsable_dw,

    dcu.id_cuenta_dw,

    'VENTA_ESTANDAR',

    v.numFact,

    1,

    v.subtotal,

    v.importeTotal,

    v.ventastasa,

    v.exportacionexentos,

    v.importeICETasa,

    v.descuento,

    v.debitofiscal,

    COALESCE(v.importecard,0),

    COALESCE(v.importeIEHD,0),

    COALESCE(v.importeIPJ,0)

FROM dyjdb.ventaestandar v

INNER JOIN d_tiempo dt
    ON dt.fecha = v.fechaCliente

INNER JOIN d_punto_venta dpv
    ON dpv.id_punto_venta = v.idpuntoVenta

INNER JOIN d_empresa de
    ON de.id_empresa = dpv.id_empresa

INNER JOIN d_cliente dc
ON dc.nit_cliente = TRIM(v.nitCliente)

LEFT JOIN d_responsable dr
    ON dr.id_persona = v.idresponsable

LEFT JOIN d_cuenta dcu
    ON dcu.id_cuenta = v.idcuenta

WHERE v.fechaCliente >= '1000-01-01';


/*=============================================================
    ETL - HECHOS VENTAS
    ORIGEN: ventaestaciones
=============================================================*/

INSERT INTO dw_ventas
(
    id_tiempo,
    id_empresa_dw,
    id_punto_venta_dw,
    id_cliente_dw,
    id_responsable_dw,
    id_cuenta_dw,

    origen,

    numero_factura,

    cantidad_facturas,

    subtotal,

    importe_total,

    importe_neto,

    importe_exento,

    importe_ice,

    descuento,

    debito_fiscal,

    importe_card,

    importe_iehd,

    importe_ipj
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dpv.id_punto_venta_dw,

    dc.id_cliente_dw,

    dr.id_responsable_dw,

    dcu.id_cuenta_dw,

    'VENTA_ESTACIONES',

    v.numFact,

    1,

    0,

    v.importeTotal,

    0,

    0,

    0,

    COALESCE(v.descuento,0),

    v.debitofiscal,

    0,

    0,

    0

FROM dyjdb.ventaestaciones v

INNER JOIN d_tiempo dt
    ON dt.fecha = v.fechaCliente

INNER JOIN d_punto_venta dpv
    ON dpv.id_punto_venta = v.idpuntoVenta

INNER JOIN d_empresa de
    ON de.id_empresa = dpv.id_empresa

INNER JOIN d_cliente dc
    ON dc.nit_cliente = TRIM(v.nitCliente)

LEFT JOIN d_responsable dr
    ON dr.id_persona = v.idresponsable

LEFT JOIN d_cuenta dcu
    ON dcu.id_cuenta = v.idcuenta

WHERE v.fechaCliente >= '1000-01-01';


/*=============================================================
    ETL - HECHOS VENTAS
    ORIGEN: ventaagrupadas
=============================================================*/

INSERT INTO dw_ventas
(
    id_tiempo,
    id_empresa_dw,
    id_punto_venta_dw,
    id_cliente_dw,
    id_responsable_dw,
    id_cuenta_dw,

    origen,

    numero_factura,

    cantidad_facturas,

    subtotal,

    importe_total,

    importe_neto,

    importe_exento,

    importe_ice,

    descuento,

    debito_fiscal,

    importe_card,

    importe_iehd,

    importe_ipj
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dpv.id_punto_venta_dw,

    NULL,

    dr.id_responsable_dw,

    dcu.id_cuenta_dw,

    'VENTA_AGRUPADA',

    v.numFactini,

    COALESCE(v.cantidad,1),

    v.importetotalgravadas,

    v.importeTotal,

    v.importetotalgravadas,

    v.importetotalexentas,

    v.importeice,

    0,

    v.debitofiscal,

    0,

    0,

    0

FROM dyjdb.ventaagrupadas v

INNER JOIN d_tiempo dt
    ON dt.fecha = v.fechaCliente

INNER JOIN d_punto_venta dpv
    ON dpv.id_punto_venta = v.idpuntoVenta

INNER JOIN d_empresa de
    ON de.id_empresa = dpv.id_empresa

LEFT JOIN d_responsable dr
    ON dr.id_persona = v.idresponsable

LEFT JOIN d_cuenta dcu
    ON dcu.id_cuenta = v.idcuenta

WHERE v.fechaCliente >= '1000-01-01';


/*=============================================================
    ETL - HECHOS COMPRAS
    ORIGEN: compra
=============================================================*/

INSERT INTO dw_compras
(
    id_tiempo,
    id_empresa_dw,
    id_proveedor_dw,
    id_punto_venta_dw,
    id_cuenta_dw,

    origen,

    numero_factura,

    cantidad_compras,

    subtotal,

    importe_total,

    importe_neto,

    importe_exento,

    importe_ice,

    credito_fiscal,

    descuento,

    base_imponible
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dpr.id_proveedor_dw,

    dpv.id_punto_venta_dw,

    dcu.id_cuenta_dw,

    'COMPRA',

    c.numfact,

    1,

    c.importeNeto,

    c.totalFact,

    c.importeNeto,

    c.importexecto,

    c.totalIce,

    c.creditoFiscal,

    COALESCE(c.descuentos,0),

    c.importeNeto

FROM dyjdb.compra c

INNER JOIN d_tiempo dt
    ON dt.fecha = c.fechaProv

INNER JOIN d_punto_venta dpv
    ON dpv.id_punto_venta = c.idPuntoVenta

INNER JOIN d_empresa de
    ON de.id_empresa = dpv.id_empresa

INNER JOIN d_proveedor dpr
    ON dpr.nit_proveedor = TRIM(CAST(c.nitProv AS CHAR))

LEFT JOIN d_cuenta dcu
    ON dcu.id_cuenta = c.idcuenta

WHERE c.fechaProv >= '1000-01-01';


/*=============================================================
    ETL - HECHOS PAGOS
    ORIGEN: pagos
=============================================================*/

INSERT INTO dw_pagos
(
    id_tiempo,
    id_empresa_dw,
    id_responsable_dw,

    monto_pagado,

    saldo,

    deuda,

    cantidad_pagos
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dr.id_responsable_dw,

    p.monto,

    COALESCE(p.saldo,0),

    COALESCE(p.deuda,0),

    1

FROM dyjdb.pagos p

INNER JOIN d_tiempo dt
    ON dt.fecha = p.fecha

INNER JOIN d_empresa de
    ON de.id_empresa = p.idempresa

LEFT JOIN d_responsable dr
    ON dr.id_persona = p.idresponsable

WHERE p.fecha >= '1000-01-01';
/*=============================================================
    ETL - HECHOS PAGOS
    ORIGEN: deudas
=============================================================*/


INSERT INTO dw_pagos
(
    id_tiempo,
    id_empresa_dw,
    id_responsable_dw,

    monto_pagado,

    saldo,

    deuda,

    cantidad_pagos
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    NULL,

    0,

    0,

    d.monto,

    1

FROM dyjdb.deudas d

INNER JOIN d_tiempo dt
    ON dt.fecha = d.fecha

INNER JOIN d_empresa de
    ON de.id_empresa = d.idempresa

WHERE d.fecha >= '1000-01-01';
--

/*=============================================================
    ETL - HECHOS NÓMINA
    ORIGEN: cp_sueldos_salarios
=============================================================*/

INSERT INTO dw_nomina
(
    id_tiempo,
    id_empresa_dw,
    id_responsable_dw,

    sueldo,

    haber_basico,

    afp,

    afp_patronal,

    cns,

    aguinaldo,

    indemnizacion
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dr.id_responsable_dw,

    ss.sueldo,

    ss.haberbasico,

    ss.afp,

    ss.afp_patronal,

    ss.cns,

    ss.aguinaldo,

    ss.indeminizacion

FROM dyjdb.cp_sueldos_salarios ss

INNER JOIN d_tiempo dt
    ON dt.fecha = ss.fecha_dev

INNER JOIN d_empresa de
    ON de.id_empresa = ss.id_empresa

LEFT JOIN d_responsable dr
    ON dr.id_persona = ss.id_usuario

WHERE ss.fecha_dev IS NOT NULL
  AND ss.fecha_dev >= '1000-01-01';
  
  --
  
  /*=============================================================
    ETL - HECHOS TRIBUTARIO
    ORIGEN: Kardex Tributario
=============================================================*/
DELETE FROM dw_tributario;
INSERT INTO dw_tributario
(
    id_tiempo,
    id_empresa_dw,

    ventas,
    compras,

    iva,
    it,
    iue,

    comision,

    nota_debito,

    saldo_it,

    saldo_mes_anterior,

    compras_no_sujetas,

    compras_subtotal,

    compras_descuentos,

    ventas_digitales
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    COALESCE(ks.total_ventas,0),

    COALESCE(ks.compras_total1,0),

    COALESCE(kr.ivas,0),

    COALESCE(kr.it,0),

    COALESCE(ks.iue,0),

    COALESCE(ks.comision,0),

    COALESCE(ks.nota_debito,0),

    COALESCE(kr.saldo_it,0),

    COALESCE(kr.saldo_mes_anterior,0),

    COALESCE(ks.compras_no_sujeto,0),

    COALESCE(ks.compras_subtotal,0),

    COALESCE(ks.compras_descuentos,0),

    COALESCE(SUM(kvd.digitales),0)

FROM dyjdb.kardex_sumas ks

INNER JOIN dyjdb.kardex_registro kr
       ON kr.idempresa = ks.idempresa
      AND kr.gestion  = ks.anio
      AND kr.mes      = ks.mes

INNER JOIN d_empresa de
       ON de.id_empresa = ks.idempresa

INNER JOIN
(
    SELECT
        MIN(id_tiempo) id_tiempo,
        anio,
        mes
    FROM d_tiempo
    GROUP BY anio,mes
) dt2

ON dt2.anio=ks.anio
AND dt2.mes=ks.mes

INNER JOIN d_tiempo dt
ON dt.id_tiempo=dt2.id_tiempo

LEFT JOIN dyjdb.kardex_ventas_detalle kvd
       ON kvd.idkardex = kr.idkardex

GROUP BY

    dt.id_tiempo,
    de.id_empresa_dw,

    ks.total_ventas,
    ks.compras_total1,

    kr.ivas,
    kr.it,

    ks.iue,

    ks.comision,

    ks.nota_debito,

    kr.saldo_it,

    kr.saldo_mes_anterior,

    ks.compras_no_sujeto,

    ks.compras_subtotal,

    ks.compras_descuentos;
  --
  SELECT * FROM dyjdb.cp_cierre;
  
  --
  /*=============================================================
    ETL - HECHOS CIERRE CONTABLE
=============================================================*/

INSERT INTO dw_cierre_contable
(
    id_tiempo,
    id_empresa_dw,
    id_periodo_dw,

    saldo,

    saldo_beneficios_sociales,

    saldo_sueldos,

    saldo_aportes,

    saldo_caja_salud,

    prevision_aguinaldo,

    prevision_beneficios_sociales,

    otros_saldos
)

SELECT

    dt.id_tiempo,

    de.id_empresa_dw,

    dp.id_periodo_dw,

    cc.saldo,

    cc.saldo_be_so,

    cc.saldo_su_sa,

    cc.saldo_ap_pa,

    cc.saldo_ca_so,

    cc.saldo_pre_agui,

    cc.saldo_pre_be_so,

    (
        COALESCE(cc.saldo_su_sa_pa,0)
      + COALESCE(cc.saldo_ap_la_pa,0)
      + COALESCE(cc.saldo_apo_pa_pa,0)
      + COALESCE(cc.saldo_do_agui,0)
    )

FROM dyjdb.cp_cierre cc

INNER JOIN d_tiempo dt
    ON dt.fecha = cc.fecha_cierre

INNER JOIN d_empresa de
    ON de.id_empresa = cc.id_empresa

LEFT JOIN d_periodo dp
    ON dp.gestion = YEAR(cc.fecha_cierre)
   AND dp.mes = MONTH(cc.fecha_cierre)

WHERE cc.fecha_cierre IS NOT NULL
  AND cc.fecha_cierre >= '1000-01-01';
  
--  

--

--
SHOW COLUMNS FROM dyjdb.kardex_registro;
  SHOW COLUMNS FROM dyjdb.kardex_sumas;
  SHOW COLUMNS FROM dyjdb.kardex_sumas_compras;
  SHOW COLUMNS FROM dyjdb.kardex_sumas_ventas;
  SHOW COLUMNS FROM dyjdb.kardex_ventas_detalle;
  --
SHOW COLUMNS FROM dyjdb.cp_sueldos_salarios;
SHOW COLUMNS FROM dyjdb.cp_valores;
--
--
SHOW COLUMNS FROM dyjdb.pagos;
SHOW COLUMNS FROM dyjdb.deudas;
--
--

SELECT * FROM d_periodo;

SHOW COLUMNS FROM dyjdb.venta;
SHOW COLUMNS FROM dyjdb.ventaestandar;
SHOW COLUMNS FROM dyjdb.ventaestaciones;
SHOW COLUMNS FROM dyjdb.ventaagrupadas;
SELECT * FROM dw_ventas WHERE id_venta_dw BETWEEN 592000 AND 592500;
SELECT COUNT(*) FROM dw_ventas;

SHOW COLUMNS FROM dyjdb.compra;
SHOW COLUMNS FROM dyjdb.compraestandar;
--
  SELECT DISTINCT gestion
FROM dyjdb.cp_cierre;

--
SELECT * FROM dw_cierre_contable;
SELECT * FROM dw_compras;
SELECT * FROM dw_nomina;
SELECT * FROM dw_pagos;
SELECT * FROM dw_tributario;
SELECT * FROM dw_ventas;