DROP DATABASE dyjdb
CREATE DATABASE /*!32312 IF NOT EXISTS*/`dyjdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `dyjdb`;

/*Table structure for table `actividad` */

DROP TABLE IF EXISTS `actividad`;

CREATE TABLE `actividad` (
  `idActividad` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) DEFAULT NULL,
  `descripcion` VARCHAR(500) DEFAULT NULL,
  `padre` INT(11) DEFAULT NULL,
  `mescierre` INT(11) DEFAULT NULL,
  `dia` TINYINT(4) DEFAULT NULL,
  PRIMARY KEY (`idActividad`)
) ENGINE=INNODB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `activos`;

CREATE TABLE `activos` (
  `idactivos` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `idclaActivos` INT(11) NOT NULL,
  `iddistamb` INT(11) NOT NULL,
  `idarea` INT(11) NOT NULL,
  `clase` VARCHAR(45) NOT NULL,
  `codigo` VARCHAR(45) NOT NULL,
  `descripcion` VARCHAR(45) NOT NULL,
  `unidad` VARCHAR(45) NOT NULL,
  `cantidad` INT(11) NOT NULL,
  `responsable` VARCHAR(45) NOT NULL,
  `fechaCompra` DATETIME NOT NULL,
  `ufv` DECIMAL(5,3) NOT NULL,
  `costoTotal` DECIMAL(18,3) NOT NULL,
  `costoNeto` DECIMAL(18,3) NOT NULL,
  `tipoRegistro` VARCHAR(45) NOT NULL,
  `estado` VARCHAR(45) NOT NULL,
  `garantia` VARCHAR(10) NOT NULL,
  `bienDepresiable` VARCHAR(10) NOT NULL,
  `numeroComponentes` INT(11) NOT NULL,
  `datosAdicionales` TEXT NOT NULL,
  PRIMARY KEY (`idactivos`),
  KEY `idempresa` (`idempresa`),
  CONSTRAINT `activos_ibfk_1` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `activos` */

/*Table structure for table `af_activofijo` */

DROP TABLE IF EXISTS `af_activofijo`;

CREATE TABLE `af_activofijo` (
  `idaf` INT(11) NOT NULL AUTO_INCREMENT,
  `idpersonal` INT(11) DEFAULT NULL,
  `idequipo` INT(11) DEFAULT NULL,
  `cant` INT(11) DEFAULT NULL,
  `fechaAsig` DATE DEFAULT NULL,
  `idunidad` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `baja` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idaf`),
  KEY `FK_af_activofijo_personal` (`idpersonal`),
  KEY `FK_af_activofijo_equipo` (`idequipo`),
  KEY `FK_af_activofijo:_ambien` (`idunidad`),
  CONSTRAINT `FK_af_activofijo:_ambien` FOREIGN KEY (`idunidad`) REFERENCES `af_ambientes` (`idarea`),
  CONSTRAINT `FK_af_activofijo_equipo` FOREIGN KEY (`idequipo`) REFERENCES `af_equipo` (`idequipo`),
  CONSTRAINT `FK_af_activofijo_personal` FOREIGN KEY (`idpersonal`) REFERENCES `af_personal` (`idpersonal`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `af_activofijo` */

/*Table structure for table `af_ambientes` */

DROP TABLE IF EXISTS `af_ambientes`;

CREATE TABLE `af_ambientes` (
  `idarea` INT(11) NOT NULL AUTO_INCREMENT,
  `idpadre` INT(11) DEFAULT NULL,
  `codigo` VARCHAR(15) DEFAULT NULL,
  `ambiente` VARCHAR(150) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idarea`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `af_ambientes` */

/*Table structure for table `af_area` */

DROP TABLE IF EXISTS `af_area`;

CREATE TABLE `af_area` (
  `idarea` INT(11) NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(50) DEFAULT NULL,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `direccion` VARCHAR(150) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  PRIMARY KEY (`idarea`)
) ENGINE=INNODB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_cargo`;

CREATE TABLE `af_cargo` (
  `idcargo` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `nivel` INT(11) DEFAULT NULL,
  `catergoria` INT(11) DEFAULT NULL,
  `tipopago` INT(11) DEFAULT NULL,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `dependencia` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idcargo`),
  KEY `FK_af_cargo` (`catergoria`),
  KEY `FK_af_cargo_tipopago` (`tipopago`),
  KEY `FK_af_cargo_cargo` (`dependencia`),
  CONSTRAINT `FK_af_cargo` FOREIGN KEY (`catergoria`) REFERENCES `af_categoria` (`idcategoria`),
  CONSTRAINT `FK_af_cargo_cargo` FOREIGN KEY (`dependencia`) REFERENCES `af_cargo` (`idcargo`),
  CONSTRAINT `FK_af_cargo_tipopago` FOREIGN KEY (`tipopago`) REFERENCES `af_tipopago` (`idtipopago`)
) ENGINE=INNODB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_categoria`;

CREATE TABLE `af_categoria` (
  `idcategoria` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT 1,
  PRIMARY KEY (`idcategoria`)
) ENGINE=INNODB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_cuentas`;

CREATE TABLE `af_cuentas` (
  `idcuenta` INT(11) NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(10) DEFAULT NULL,
  `decripcion` VARCHAR(250) DEFAULT NULL,
  `vidautil` FLOAT DEFAULT NULL,
  `pdep` FLOAT DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idcuenta`)
) ENGINE=INNODB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_equipo`;

CREATE TABLE `af_equipo` (
  `idequipo` INT(11) NOT NULL AUTO_INCREMENT,
  `codigo` VARCHAR(40) DEFAULT NULL,
  `descripcion` VARCHAR(150) DEFAULT NULL,
  `unidad` INT(11) DEFAULT NULL,
  `cantidad` INT(11) DEFAULT NULL,
  `fechaing` DATE DEFAULT NULL,
  `costoUni` DECIMAL(18,2) DEFAULT NULL,
  `estadofis` INT(11) DEFAULT NULL,
  `numserie` VARCHAR(30) DEFAULT NULL,
  `marca` VARCHAR(50) DEFAULT NULL,
  `modelo` VARCHAR(50) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idequipo`),
  KEY `FK_af_equipo_cuentas` (`idcuenta`),
  KEY `FK_af_equipo_estado` (`estadofis`),
  KEY `FK_af_equipo_unidad` (`unidad`),
  CONSTRAINT `FK_af_equipo_cuentas` FOREIGN KEY (`idcuenta`) REFERENCES `af_cuentas` (`idcuenta`),
  CONSTRAINT `FK_af_equipo_estado` FOREIGN KEY (`estadofis`) REFERENCES `af_estadofis` (`idestadofis`),
  CONSTRAINT `FK_af_equipo_unidad` FOREIGN KEY (`unidad`) REFERENCES `af_unidad` (`idunidad`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `af_equipo` */

/*Table structure for table `af_estadofis` */

DROP TABLE IF EXISTS `af_estadofis`;

CREATE TABLE `af_estadofis` (
  `idestadofis` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(80) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idestadofis`)
) ENGINE=INNODB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_laboral`;

CREATE TABLE `af_laboral` (
  `idlaboral` INT(11) NOT NULL AUTO_INCREMENT,
  `laboral` VARCHAR(50) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idlaboral`)
) ENGINE=INNODB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `af_nacionalidades`;

CREATE TABLE `af_nacionalidades` (
  `idnac` INT(11) NOT NULL AUTO_INCREMENT,
  `pais` VARCHAR(100) DEFAULT NULL,
  `padre` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idnac`)
) ENGINE=INNODB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_personal`;

CREATE TABLE `af_personal` (
  `idpersonal` INT(11) NOT NULL,
  `sexo` BIT(1) DEFAULT NULL,
  `fechanac` DATE DEFAULT NULL,
  `nacionalidad` INT(11) DEFAULT NULL,
  `cargo` INT(11) DEFAULT NULL,
  `fechaingreso` DATE DEFAULT NULL,
  `area` INT(11) DEFAULT NULL,
  `relacionlab` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idpersonal`),
  KEY `FK_af_personal_cargo` (`cargo`),
  KEY `FK_af_personal_nac` (`nacionalidad`),
  KEY `FK_af_personal_labo` (`relacionlab`),
  KEY `FK_af_personal_AREA` (`area`),
  CONSTRAINT `FK_af_personal_AREA` FOREIGN KEY (`area`) REFERENCES `af_area` (`idarea`),
  CONSTRAINT `FK_af_personal_cargo` FOREIGN KEY (`cargo`) REFERENCES `af_cargo` (`idcargo`),
  CONSTRAINT `FK_af_personal_labo` FOREIGN KEY (`relacionlab`) REFERENCES `af_laboral` (`idlaboral`),
  CONSTRAINT `FK_af_personal_nac` FOREIGN KEY (`nacionalidad`) REFERENCES `af_nacionalidades` (`idnac`),
  CONSTRAINT `FK_af_personal_persona` FOREIGN KEY (`idpersonal`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `af_personal` */

/*Table structure for table `af_tipopago` */

DROP TABLE IF EXISTS `af_tipopago`;

CREATE TABLE `af_tipopago` (
  `idtipopago` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idtipopago`)
) ENGINE=INNODB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `af_unidad`;

CREATE TABLE `af_unidad` (
  `idunidad` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idunidad`)
) ENGINE=INNODB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `area`;

CREATE TABLE `area` (
  `idarea` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `cod` VARCHAR(45) NOT NULL,
  `nombreArea` VARCHAR(45) NOT NULL,
  `responsable` VARCHAR(45) NOT NULL,
  `descripcion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idarea`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `area` */

/*Table structure for table `areaact` */

DROP TABLE IF EXISTS `areaact`;

CREATE TABLE `areaact` (
  `idareaAct` INT(11) NOT NULL AUTO_INCREMENT,
  `codArea` VARCHAR(50) NOT NULL,
  `descripcion` TEXT NOT NULL,
  PRIMARY KEY (`idareaAct`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `areaact` */

/*Table structure for table `areainter` */

DROP TABLE IF EXISTS `areainter`;

CREATE TABLE `areainter` (
  `idarea_inter` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(200) DEFAULT NULL,
  `cod` VARCHAR(100) DEFAULT NULL,
  `iduser` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idarea_inter`)
) ENGINE=INNODB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `bancarizacion`;

CREATE TABLE `bancarizacion` (
  `idbancarizacion` INT(11) NOT NULL AUTO_INCREMENT,
  `modalidadTrans` INT(11) DEFAULT NULL,
  `fechaFac` DATE DEFAULT NULL,
  `tipoTrancaccion` INT(11) DEFAULT NULL,
  `nit` VARCHAR(15) DEFAULT NULL,
  `razonSocial` VARCHAR(60) DEFAULT NULL,
  `numFactura` VARCHAR(25) DEFAULT NULL,
  `numAutorizacion` BIGINT(20) DEFAULT NULL,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `numCuenta` MEDIUMTEXT DEFAULT NULL,
  `montoPago` DECIMAL(18,2) DEFAULT NULL,
  `montoAcumulado` DECIMAL(18,2) DEFAULT NULL,
  `fechaDoc` DATE DEFAULT NULL,
  `nitEntidadFinan` MEDIUMTEXT DEFAULT NULL,
  `numDocp` MEDIUMTEXT DEFAULT NULL,
  `tipoDocPago` INT(11) DEFAULT NULL,
  `tipo` INT(11) DEFAULT NULL,
  `idcv` INT(11) DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  `anio` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idbancarizacion`)
) ENGINE=INNODB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `bancarizacion_detalle`;

CREATE TABLE `bancarizacion_detalle` (
  `iddetalle` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `mes` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `idventa` INT(11) DEFAULT NULL,
  `idcompra` INT(11) DEFAULT NULL,
  `nro_secuencial` INT(11) NOT NULL,
  `tipo_transaccion` VARCHAR(5) DEFAULT NULL,
  `forma_pago` VARCHAR(5) DEFAULT NULL,
  `tipo_doc_respaldo` VARCHAR(5) DEFAULT NULL,
  `num_doc_respaldo` VARCHAR(100) DEFAULT NULL,
  `num_contrato` VARCHAR(100) DEFAULT NULL,
  `tipo_doc_pago` VARCHAR(5) DEFAULT NULL,
  `fecha_doc_pago` VARCHAR(20) DEFAULT NULL,
  `num_cuenta_proveedor` VARCHAR(100) DEFAULT NULL,
  `nit_entidad_financiera` VARCHAR(20) DEFAULT NULL,
  `num_transaccion` VARCHAR(100) DEFAULT NULL,
  `monto_percibido` DECIMAL(14,2) DEFAULT NULL,
  `idusuario_creador` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `excluido` TINYINT(1) DEFAULT 0,
  `motivo_exclusion` VARCHAR(255) DEFAULT NULL,
  `num_cuenta_comprador` VARCHAR(100) DEFAULT NULL,
  `nit_entidad_financiera_abono` VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idx_emp_mes_anio` (`idempresa`,`mes`,`anio`)
) ENGINE=INNODB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;

DROP TABLE IF EXISTS `bancarizacion_entidades_financieras`;

CREATE TABLE `bancarizacion_entidades_financieras` (
  `identidad` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(200) NOT NULL,
  `sigla` VARCHAR(20) NOT NULL,
  `nit` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`identidad`)
) ENGINE=INNODB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;
DROP TABLE IF EXISTS `bancarizacion_registro`;

CREATE TABLE `bancarizacion_registro` (
  `idregistro` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `mes` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `tipo` ENUM('venta','compra') NOT NULL,
  `nit` VARCHAR(20) NOT NULL,
  `razon_social` VARCHAR(500) DEFAULT NULL,
  `num_factura` VARCHAR(20) DEFAULT NULL,
  `fecha` VARCHAR(20) DEFAULT NULL,
  `importe` DECIMAL(14,2) DEFAULT 0.00,
  `acumulado` DECIMAL(14,2) DEFAULT 0.00,
  `estado_bancarizacion` VARCHAR(30) DEFAULT 'PENDIENTE',
  `observaciones` TEXT DEFAULT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idregistro`),
  KEY `idx_emp_mes_anio` (`idempresa`,`mes`,`anio`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;

DROP TABLE IF EXISTS `bitacora`;

CREATE TABLE `bitacora` (
  `idbitacora` INT(11) NOT NULL AUTO_INCREMENT,
  `idresTemp` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) NOT NULL,
  `iddocumento` INT(11) NOT NULL,
  `idarea` INT(11) NOT NULL COMMENT 'Area actual\n',
  `idresponsableAnterior` INT(11) DEFAULT NULL COMMENT 'Area Anterior\n',
  `idproceso` INT(11) NOT NULL,
  `fechaRecepcion` DATETIME NOT NULL,
  `fechaAceptar` DATETIME DEFAULT NULL,
  `estado` INT(11) NOT NULL,
  `confirmacion` TINYINT(1) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idbitacora`),
  KEY `idarea` (`idarea`),
  KEY `iddocumento` (`iddocumento`),
  KEY `idproceso` (`idproceso`),
  KEY `idresponsable` (`idresponsable`),
  KEY `idresTemp` (`idresTemp`),
  KEY `FK_bitacora_empresa` (`idempresa`),
  KEY `FK_bitacora_persona_ant` (`idresponsableAnterior`),
  CONSTRAINT `FK_bitacora_bita` FOREIGN KEY (`idarea`) REFERENCES `areainter` (`idarea_inter`),
  CONSTRAINT `FK_bitacora_empresa` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `FK_bitacora_persona` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `FK_bitacora_persona_ant` FOREIGN KEY (`idresponsableAnterior`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `bitacora_ibfk_3` FOREIGN KEY (`idproceso`) REFERENCES `proceso` (`idproceso`),
  CONSTRAINT `bitacora_ibfk_6` FOREIGN KEY (`idresTemp`) REFERENCES `origen` (`idorigen`)
) ENGINE=INNODB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `chat`;

CREATE TABLE `chat` (
  `id` VARCHAR(50) NOT NULL,
  `name` VARCHAR(500) NOT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;
DROP TABLE IF EXISTS `claactivos`;

CREATE TABLE `claactivos` (
  `idclaActivos` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(45) NOT NULL,
  `vidaUtil` DECIMAL(18,3) NOT NULL,
  `coefDepreciacion` DECIMAL(18,3) NOT NULL,
  PRIMARY KEY (`idclaActivos`),
  CONSTRAINT `claactivos_ibfk_1` FOREIGN KEY (`idclaActivos`) REFERENCES `activos` (`idactivos`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `cobalance_apoyo`;

CREATE TABLE `cobalance_apoyo` (
  `idapoyo` INT(11) NOT NULL AUTO_INCREMENT,
  `digito` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `iduser_apoyo` INT(11) NOT NULL,
  PRIMARY KEY (`idapoyo`)
) ENGINE=INNODB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

DROP TABLE IF EXISTS `cobalance_estado`;

CREATE TABLE `cobalance_estado` (
  `idregistro` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `estado` VARCHAR(50) NOT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP() ON UPDATE CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idregistro`)
) ENGINE=INNODB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

DROP TABLE IF EXISTS `cobalance_grupo`;

CREATE TABLE `cobalance_grupo` (
  `idgrupo` INT(11) NOT NULL AUTO_INCREMENT,
  `digito` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `iduser_cabeza` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idgrupo`),
  UNIQUE KEY `uk_digito_anio` (`digito`,`anio`)
) ENGINE=INNODB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

DROP TABLE IF EXISTS `compra`;

CREATE TABLE `compra` (
  `idcompra` INT(11) NOT NULL AUTO_INCREMENT,
  `idPuntoVenta` INT(11) NOT NULL,
  `nitProv` BIGINT(20) NOT NULL,
  `razonSocialProv` VARCHAR(100) NOT NULL,
  `numfact` BIGINT(20) NOT NULL,
  `fechaProv` DATE NOT NULL,
  `totalFact` DECIMAL(18,2) NOT NULL,
  `totalIce` DECIMAL(18,2) NOT NULL,
  `importexecto` DECIMAL(18,2) NOT NULL,
  `importeNeto` DECIMAL(18,2) NOT NULL,
  `creditoFiscal` DECIMAL(18,2) NOT NULL,
  `codigoControl` VARCHAR(45) NOT NULL,
  `Mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `idrubro` INT(11) NOT NULL,
  `tipo` INT(11) DEFAULT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idcuenta` INT(11) DEFAULT NULL,
  `polizaImp` BIGINT(20) DEFAULT 0,
  `numAut` BIGINT(20) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num_dui` VARCHAR(16) DEFAULT '0',
  `tipocompra` INT(11) DEFAULT NULL,
  `idnit` INT(11) DEFAULT NULL,
  `descuentos` DECIMAL(18,2) DEFAULT 0.00,
  PRIMARY KEY (`idcompra`),
  KEY `idPuntoVenta` (`idPuntoVenta`),
  KEY `FK_compra_tipofactura` (`tipo`),
  KEY `FK_compra_cuenta` (`idcuenta`),
  KEY `FK_compra_tipocompra` (`tipocompra`),
  CONSTRAINT `FK_compra_cuenta` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_compra_tipocompra` FOREIGN KEY (`tipocompra`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `FK_compra_tipofactura` FOREIGN KEY (`tipo`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`idPuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB AUTO_INCREMENT=7789 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `compradebito`;

CREATE TABLE `compradebito` (
  `idcompra` INT(11) NOT NULL,
  `idPuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechadebito` DATE NOT NULL,
  `numdebito` BIGINT(20) NOT NULL,
  `numAutdebito` BIGINT(20) NOT NULL,
  `estadotipo` INT(11) DEFAULT NULL,
  `nitProv` BIGINT(20) NOT NULL,
  `razonSocialProv` VARCHAR(100) NOT NULL,
  `importetotaldebito` DECIMAL(18,2) NOT NULL,
  `creditoFiscal` DECIMAL(18,2) NOT NULL,
  `codigoControl` VARCHAR(45) NOT NULL,
  `fechafact` DATE NOT NULL,
  `numfact` BIGINT(20) NOT NULL,
  `numAutfact` VARCHAR(64) NOT NULL,
  `importetotalfact` DECIMAL(18,2) NOT NULL,
  `Mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idcuenta` INT(11) DEFAULT NULL
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `compraestandar`;

CREATE TABLE `compraestandar` (
  `idcompra` INT(11) NOT NULL AUTO_INCREMENT,
  `idPuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT 1,
  `num` INT(11) DEFAULT 0,
  `fechaProv` DATE NOT NULL,
  `nitProv` BIGINT(20) NOT NULL,
  `razonSocialProv` VARCHAR(240) DEFAULT NULL,
  `numfact` BIGINT(20) NOT NULL,
  `num_dui` VARCHAR(16) DEFAULT '0',
  `numAut` VARCHAR(100) NOT NULL,
  `importetotal` DECIMAL(18,5) NOT NULL,
  `importenocredito` DECIMAL(18,5) NOT NULL,
  `subtotal` DECIMAL(18,5) NOT NULL,
  `descuentos` DECIMAL(18,5) DEFAULT 0.00000,
  `importecredito` DECIMAL(18,5) NOT NULL,
  `creditoFiscal` DECIMAL(18,5) NOT NULL,
  `codigoControl` VARCHAR(45) NOT NULL,
  `tipo` INT(11) DEFAULT NULL,
  `Mes` INT(11) NOT NULL,
  `ano` INT(11) NOT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idcuenta` INT(11) DEFAULT NULL,
  `complemento` CHAR(2) DEFAULT NULL,
  `importecard` DECIMAL(18,3) DEFAULT 0.000,
  `importeICE` DECIMAL(18,5) DEFAULT 0.00000,
  `importeIEHD` DECIMAL(18,5) DEFAULT 0.00000,
  `importeIPJ` DECIMAL(18,5) DEFAULT 0.00000,
  `tasas` DECIMAL(18,5) DEFAULT 0.00000,
  `importeexentos` DECIMAL(18,5) DEFAULT 0.00000,
  `importetasacero` DECIMAL(18,5) DEFAULT 0.00000,
  `tipoCompra` VARCHAR(100) DEFAULT NULL,
  `conSinderecho` VARCHAR(4) DEFAULT 'SI',
  `estadoConsolidado` VARCHAR(30) DEFAULT NULL,
  `importebase` DECIMAL(18,5) DEFAULT 0.00000,
  PRIMARY KEY (`idcompra`),
  UNIQUE KEY `control_num_fact_auto` (`numfact`,`numAut`,`num_dui`),
  KEY `puntoventa` (`idPuntoVenta`),
  KEY `num_aut_fact_dui` (`numAut`),
  KEY `fecha` (`fechaProv`),
  KEY `nit` (`nitProv`),
  KEY `num_fact` (`numfact`),
  KEY `num_dui` (`num_dui`),
  KEY `mes` (`Mes`),
  KEY `anio` (`ano`),
  KEY `razon_so` (`razonSocialProv`)
) ENGINE=INNODB AUTO_INCREMENT=1729872 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `contratos`;

CREATE TABLE `contratos` (
  `idcontrato` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha` DATE DEFAULT NULL,
  `inicio` DATE DEFAULT NULL,
  `fin` DATE DEFAULT NULL,
  `HB` DECIMAL(10,0) DEFAULT NULL,
  `HT` INT(11) DEFAULT NULL,
  `idcargo` INT(11) DEFAULT NULL,
  `profesion` VARCHAR(50) DEFAULT NULL,
  `idpersona` INT(11) DEFAULT NULL,
  `idusuario` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idcontrato`),
  KEY `FK_contratos` (`idusuario`),
  KEY `FK_contratos_per` (`idpersona`),
  CONSTRAINT `FK_contratos` FOREIGN KEY (`idusuario`) REFERENCES `cruge_user` (`iduser`),
  CONSTRAINT `FK_contratos_per` FOREIGN KEY (`idpersona`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;


DROP TABLE IF EXISTS `control_aprobaciones`;

CREATE TABLE `control_aprobaciones` (
  `idaprobacion` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `idregistro` BIGINT(20) NOT NULL,
  `idaprobador` INT(11) NOT NULL,
  `accion` ENUM('enviado','aprobado','rechazado','solicitado_cambio') NOT NULL,
  `comentario` TEXT DEFAULT NULL,
  `fecha_accion` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `nivel_aprobacion` TINYINT(4) DEFAULT 1 COMMENT '1=Supervisor, 2=Gerente, 3=Director',
  PRIMARY KEY (`idaprobacion`),
  KEY `idx_registro` (`idregistro`),
  KEY `idx_aprobador` (`idaprobador`),
  KEY `idx_accion` (`accion`),
  KEY `idx_fecha` (`fecha_accion`),
  CONSTRAINT `fk_control_aprobaciones_persona` FOREIGN KEY (`idaprobador`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_control_aprobaciones_registro` FOREIGN KEY (`idregistro`) REFERENCES `control_registros` (`idregistro`) ON DELETE CASCADE
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Flujo de trabajo de aprobaciones';


DROP TABLE IF EXISTS `control_archivos`;

CREATE TABLE `control_archivos` (
  `idarchivo` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `idregistro` BIGINT(20) NOT NULL,
  `nombre_archivo` VARCHAR(255) NOT NULL,
  `ruta_archivo` VARCHAR(500) NOT NULL,
  `tipo_mime` VARCHAR(100) DEFAULT NULL,
  `tamano_bytes` BIGINT(20) DEFAULT NULL,
  `tipo_documento` ENUM('factura','comprobante','reporte','otro') DEFAULT 'otro',
  `descripcion` VARCHAR(500) DEFAULT NULL,
  `subido_por` INT(11) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idarchivo`),
  KEY `idx_registro` (`idregistro`),
  KEY `idx_tipo` (`tipo_documento`),
  KEY `idx_subido_por` (`subido_por`),
  CONSTRAINT `fk_control_archivos_persona` FOREIGN KEY (`subido_por`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_control_archivos_registro` FOREIGN KEY (`idregistro`) REFERENCES `control_registros` (`idregistro`) ON DELETE CASCADE
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Archivos adjuntos a registros';


DROP TABLE IF EXISTS `control_auditoria`;

CREATE TABLE `control_auditoria` (
  `idauditoria` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `tabla` VARCHAR(100) NOT NULL,
  `id_registro` BIGINT(20) NOT NULL,
  `accion` ENUM('create','update','delete') NOT NULL,
  `datos_anteriores` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (JSON_VALID(`datos_anteriores`)),
  `datos_nuevos` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (JSON_VALID(`datos_nuevos`)),
  `idusuario` INT(11) DEFAULT NULL,
  `ip_address` VARCHAR(45) DEFAULT NULL,
  `user_agent` VARCHAR(500) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idauditoria`),
  KEY `idx_tabla_registro` (`tabla`,`id_registro`),
  KEY `idx_usuario` (`idusuario`),
  KEY `idx_accion` (`accion`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `fk_control_auditoria_persona` FOREIGN KEY (`idusuario`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Auditoría de cambios';


DROP TABLE IF EXISTS `control_configuracion`;

CREATE TABLE `control_configuracion` (
  `idconfig` INT(11) NOT NULL AUTO_INCREMENT,
  `clave` VARCHAR(100) NOT NULL,
  `valor` TEXT DEFAULT NULL,
  `tipo` ENUM('string','number','boolean','json') DEFAULT 'string',
  `descripcion` VARCHAR(500) DEFAULT NULL,
  `grupo` VARCHAR(50) DEFAULT 'general',
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idconfig`),
  UNIQUE KEY `uk_clave` (`clave`),
  KEY `idx_grupo` (`grupo`)
) ENGINE=INNODB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Configuración del sistema';

DROP TABLE IF EXISTS `control_detalles`;

CREATE TABLE `control_detalles` (
  `iddetalle` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `idregistro` BIGINT(20) NOT NULL,
  `concepto` VARCHAR(200) NOT NULL,
  `categoria` ENUM('venta','compra','impuesto','comision','otro') NOT NULL,
  `monto` DECIMAL(18,5) NOT NULL DEFAULT 0.00000,
  `fecha_operacion` DATE DEFAULT NULL,
  `referencia` VARCHAR(100) DEFAULT NULL,
  `descripcion` TEXT DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`iddetalle`),
  KEY `idx_registro` (`idregistro`),
  KEY `idx_categoria` (`categoria`),
  KEY `idx_fecha` (`fecha_operacion`),
  CONSTRAINT `fk_control_detalles_registro` FOREIGN KEY (`idregistro`) REFERENCES `control_registros` (`idregistro`) ON DELETE CASCADE
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Desglose detallado de operaciones por registro';

DROP TABLE IF EXISTS `control_notificaciones`;

CREATE TABLE `control_notificaciones` (
  `idnotificacion` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `iddestinatario` INT(11) NOT NULL,
  `tipo` ENUM('info','warning','error','success') DEFAULT 'info',
  `titulo` VARCHAR(200) NOT NULL,
  `mensaje` TEXT NOT NULL,
  `enlace` VARCHAR(500) DEFAULT NULL,
  `leido` TINYINT(1) DEFAULT 0,
  `fecha_leido` DATETIME DEFAULT NULL,
  `idregistro` BIGINT(20) DEFAULT NULL COMMENT 'Referencia opcional',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idnotificacion`),
  KEY `idx_destinatario` (`iddestinatario`),
  KEY `idx_leido` (`leido`),
  KEY `idx_tipo` (`tipo`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_registro` (`idregistro`),
  CONSTRAINT `fk_control_notif_persona` FOREIGN KEY (`iddestinatario`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE,
  CONSTRAINT `fk_control_notif_registro` FOREIGN KEY (`idregistro`) REFERENCES `control_registros` (`idregistro`) ON DELETE SET NULL
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Notificaciones del sistema';

DROP TABLE IF EXISTS `control_periodos`;

CREATE TABLE `control_periodos` (
  `idperiodo` INT(11) NOT NULL AUTO_INCREMENT,
  `gestion` INT(11) NOT NULL COMMENT 'Año fiscal',
  `mes` INT(11) NOT NULL COMMENT '1-12',
  `nombre_mes` VARCHAR(20) NOT NULL,
  `fecha_inicio` DATE NOT NULL,
  `fecha_fin` DATE NOT NULL,
  `estado` ENUM('abierto','cerrado','proceso') DEFAULT 'abierto',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idperiodo`),
  UNIQUE KEY `uk_gestion_mes` (`gestion`,`mes`),
  KEY `idx_estado` (`estado`),
  KEY `idx_gestion` (`gestion`)
) ENGINE=INNODB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Períodos fiscales del sistema';

DROP TABLE IF EXISTS `control_registros`;

CREATE TABLE `control_registros` (
  `idregistro` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `idperiodo` INT(11) NOT NULL,
  `idresponsable` INT(11) NOT NULL,
  `ventas` DECIMAL(18,5) DEFAULT 0.00000,
  `compras` DECIMAL(18,5) DEFAULT 0.00000,
  `iva` DECIMAL(18,5) DEFAULT 0.00000,
  `it` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_iva` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_iue` DECIMAL(18,5) DEFAULT 0.00000,
  `comision` DECIMAL(18,5) DEFAULT 0.00000,
  `total` DECIMAL(18,5) DEFAULT 0.00000,
  `observaciones` TEXT DEFAULT NULL,
  `estado` ENUM('borrador','enviado','aprobado','rechazado') DEFAULT 'borrador',
  `fecha_envio` DATETIME DEFAULT NULL,
  `fecha_aprobacion` DATETIME DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(),
  `created_by` INT(11) DEFAULT NULL,
  `updated_by` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idregistro`),
  UNIQUE KEY `uk_empresa_periodo` (`idempresa`,`idperiodo`),
  KEY `idx_empresa` (`idempresa`),
  KEY `idx_periodo` (`idperiodo`),
  KEY `idx_responsable` (`idresponsable`),
  KEY `idx_estado` (`estado`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_registros_busqueda` (`idempresa`,`estado`,`created_at`),
  KEY `idx_registros_reportes` (`idperiodo`,`estado`,`total`),
  FULLTEXT KEY `ft_observaciones` (`observaciones`),
  CONSTRAINT `fk_control_registros_empresa` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`) ON DELETE CASCADE,
  CONSTRAINT `fk_control_registros_periodo` FOREIGN KEY (`idperiodo`) REFERENCES `control_periodos` (`idperiodo`) ON DELETE CASCADE,
  CONSTRAINT `fk_control_registros_responsable` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci COMMENT='Tabla principal de registros de control fiscal mensual';

DROP TABLE IF EXISTS `cp_cierre`;

CREATE TABLE `cp_cierre` (
  `id_cierre` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha_cierre` DATE DEFAULT NULL,
  `fecha_inicio` DATE DEFAULT NULL,
  `saldo` DECIMAL(18,5) DEFAULT NULL,
  `id_empresa` INT(11) DEFAULT NULL,
  `id_usuario` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `activo` INT(11) DEFAULT 1,
  `gestion` INT(11) DEFAULT NULL,
  `saldo_be_so` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_su_sa_pa` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_su_sa` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_ap_la_pa` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_ap_pa` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_ca_so` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_pre_agui` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_pre_be_so` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_apo_pa_pa` DECIMAL(18,5) DEFAULT 0.00000,
  `saldo_do_agui` DECIMAL(18,5) DEFAULT 0.00000,
  PRIMARY KEY (`id_cierre`),
  KEY `FK_cp_cierre_personal` (`id_usuario`),
  KEY `FK_cp_cierre_empresa` (`id_empresa`),
  CONSTRAINT `FK_cp_cierre_personal` FOREIGN KEY (`id_usuario`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_empresa_cp_cierre` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `cp_sueldos_salarios`;

CREATE TABLE `cp_sueldos_salarios` (
  `id_salario` INT(11) NOT NULL AUTO_INCREMENT,
  `mes` INT(11) DEFAULT NULL,
  `sueldo` DECIMAL(18,2) DEFAULT NULL,
  `cns` DECIMAL(18,2) DEFAULT NULL,
  `afp` DECIMAL(18,2) DEFAULT NULL,
  `aguinaldo` DECIMAL(18,2) DEFAULT NULL,
  `indeminizacion` DECIMAL(18,2) DEFAULT NULL,
  `haberbasico` DECIMAL(18,2) DEFAULT NULL,
  `afp_patronal` DECIMAL(18,2) DEFAULT NULL,
  `fecha_dev` DATE DEFAULT NULL,
  `fecha_pago` DATE DEFAULT NULL,
  `id_empresa` INT(11) DEFAULT NULL,
  `id_usuario` INT(11) DEFAULT NULL,
  `fecha_mod` DATE DEFAULT NULL,
  `anio` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `num` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id_salario`),
  KEY `FK_cp_sueldos_salarios_empresa` (`id_empresa`),
  KEY `FK_cp_sueldos_salarios_persona` (`id_usuario`),
  CONSTRAINT `FK_cp_sueldos_salarios_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `FK_cp_sueldos_salarios_persona` FOREIGN KEY (`id_usuario`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `cp_texto_comprobantes`;

CREATE TABLE `cp_texto_comprobantes` (
  `id_texto` INT(11) NOT NULL AUTO_INCREMENT,
  `texto` VARCHAR(250) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  PRIMARY KEY (`id_texto`)
) ENGINE=INNODB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci; 
DROP TABLE IF EXISTS `cp_valores`;

CREATE TABLE `cp_valores` (
  `id_valorsalarios` INT(11) NOT NULL AUTO_INCREMENT,
  `cns` DECIMAL(18,5) DEFAULT 10.00000,
  `afp` DECIMAL(18,5) DEFAULT 12.21000,
  `aguinaldo` DECIMAL(18,5) DEFAULT 8.33000,
  `indeminizacion` DECIMAL(18,5) DEFAULT 8.33000,
  `afp_patronal` DECIMAL(18,5) DEFAULT 3.71000,
  `id_empresa` INT(11) DEFAULT NULL,
  `id_usuario` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  PRIMARY KEY (`id_valorsalarios`),
  KEY `FK_cp_valores_empresa` (`id_empresa`),
  KEY `FK_cp_valores_persona` (`id_usuario`),
  CONSTRAINT `FK_cp_valores_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `FK_cp_valores_persona` FOREIGN KEY (`id_usuario`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `cruge_authassignment`;

CREATE TABLE `cruge_authassignment` (
  `userid` INT(11) NOT NULL,
  `bizrule` TEXT DEFAULT NULL,
  `data` TEXT DEFAULT NULL,
  `itemname` VARCHAR(64) NOT NULL,
  PRIMARY KEY (`userid`,`itemname`),
  KEY `fk_cruge_authassignment_cruge_authitem1` (`itemname`),
  KEY `fk_cruge_authassignment_user` (`userid`),
  CONSTRAINT `fk_cruge_authassignment_cruge_authitem1` FOREIGN KEY (`itemname`) REFERENCES `cruge_authitem` (`name`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_cruge_authassignment_user` FOREIGN KEY (`userid`) REFERENCES `cruge_user` (`iduser`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `cruge_authitem`;

CREATE TABLE `cruge_authitem` (
  `name` VARCHAR(64) NOT NULL,
  `type` INT(11) NOT NULL,
  `description` TEXT DEFAULT NULL,
  `bizrule` TEXT DEFAULT NULL,
  `data` TEXT DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `cruge_authitemchild`;

CREATE TABLE `cruge_authitemchild` (
  `parent` VARCHAR(64) NOT NULL,
  `child` VARCHAR(64) NOT NULL,
  PRIMARY KEY (`parent`,`child`),
  KEY `child` (`child`),
  CONSTRAINT `crugeauthitemchild_ibfk_1` FOREIGN KEY (`parent`) REFERENCES `cruge_authitem` (`name`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `crugeauthitemchild_ibfk_2` FOREIGN KEY (`child`) REFERENCES `cruge_authitem` (`name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `cruge_field`;

CREATE TABLE `cruge_field` (
  `idfield` INT(11) NOT NULL AUTO_INCREMENT,
  `fieldname` VARCHAR(20) NOT NULL,
  `longname` VARCHAR(50) DEFAULT NULL,
  `position` INT(11) DEFAULT 0,
  `required` INT(11) DEFAULT 0,
  `fieldtype` INT(11) DEFAULT 0,
  `fieldsize` INT(11) DEFAULT 20,
  `maxlength` INT(11) DEFAULT 45,
  `showinreports` INT(11) DEFAULT 0,
  `useregexp` VARCHAR(512) DEFAULT NULL,
  `useregexpmsg` VARCHAR(512) DEFAULT NULL,
  `predetvalue` MEDIUMBLOB DEFAULT NULL,
  PRIMARY KEY (`idfield`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `cruge_fieldvalue`;

CREATE TABLE `cruge_fieldvalue` (
  `idfieldvalue` INT(11) NOT NULL AUTO_INCREMENT,
  `iduser` INT(11) NOT NULL,
  `idfield` INT(11) NOT NULL,
  `value` BLOB DEFAULT NULL,
  PRIMARY KEY (`idfieldvalue`),
  KEY `fk_cruge_fieldvalue_cruge_user1` (`iduser`),
  KEY `fk_cruge_fieldvalue_cruge_field1` (`idfield`),
  CONSTRAINT `fk_cruge_fieldvalue_cruge_field1` FOREIGN KEY (`idfield`) REFERENCES `cruge_field` (`idfield`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_cruge_fieldvalue_cruge_user1` FOREIGN KEY (`iduser`) REFERENCES `cruge_user` (`iduser`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `cruge_session`;

CREATE TABLE `cruge_session` (
  `idsession` INT(11) NOT NULL AUTO_INCREMENT,
  `iduser` INT(11) NOT NULL,
  `created` BIGINT(30) DEFAULT NULL,
  `expire` BIGINT(30) DEFAULT NULL,
  `status` INT(11) DEFAULT 0,
  `ipaddress` VARCHAR(45) DEFAULT NULL,
  `usagecount` INT(11) DEFAULT 0,
  `lastusage` BIGINT(30) DEFAULT NULL,
  `logoutdate` BIGINT(30) DEFAULT NULL,
  `ipaddressout` VARCHAR(45) DEFAULT NULL,
  PRIMARY KEY (`idsession`),
  KEY `crugesession_iduser` (`iduser`)
) ENGINE=INNODB AUTO_INCREMENT=3414 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `cruge_system`;

CREATE TABLE `cruge_system` (
  `idsystem` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) DEFAULT NULL,
  `largename` VARCHAR(45) DEFAULT NULL,
  `sessionmaxdurationmins` INT(11) DEFAULT 30,
  `sessionmaxsameipconnections` INT(11) DEFAULT 10,
  `sessionreusesessions` INT(11) DEFAULT 1 COMMENT '1yes 0no',
  `sessionmaxsessionsperday` INT(11) DEFAULT -1,
  `sessionmaxsessionsperuser` INT(11) DEFAULT -1,
  `systemnonewsessions` INT(11) DEFAULT 0 COMMENT '1yes 0no',
  `systemdown` INT(11) DEFAULT 0,
  `registerusingcaptcha` INT(11) DEFAULT 0,
  `registerusingterms` INT(11) DEFAULT 0,
  `terms` BLOB DEFAULT NULL,
  `registerusingactivation` INT(11) DEFAULT 1,
  `defaultroleforregistration` VARCHAR(64) DEFAULT NULL,
  `registerusingtermslabel` VARCHAR(100) DEFAULT NULL,
  `registrationonlogin` INT(11) DEFAULT 1,
  PRIMARY KEY (`idsystem`)
) ENGINE=INNODB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `cruge_user`;

CREATE TABLE `cruge_user` (
  `iduser` INT(11) NOT NULL AUTO_INCREMENT,
  `regdate` BIGINT(30) DEFAULT NULL,
  `actdate` BIGINT(30) DEFAULT NULL,
  `logondate` BIGINT(30) DEFAULT NULL,
  `username` VARCHAR(64) DEFAULT NULL,
  `email` VARCHAR(45) DEFAULT NULL,
  `password` VARCHAR(64) DEFAULT NULL COMMENT 'Hashed password',
  `authkey` VARCHAR(100) DEFAULT NULL COMMENT 'llave de autentificacion',
  `state` INT(11) DEFAULT 0,
  `totalsessioncounter` INT(11) DEFAULT 0,
  `currentsessioncounter` INT(11) DEFAULT 0,
  PRIMARY KEY (`iduser`)
) ENGINE=INNODB AUTO_INCREMENT=106 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `cuenta`;

CREATE TABLE `cuenta` (
  `idcuenta` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(60) DEFAULT NULL,
  `cod` VARCHAR(30) DEFAULT NULL,
  `pertenece` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `nivel` INT(11) DEFAULT NULL,
  `tipo` VARCHAR(2) DEFAULT NULL,
  PRIMARY KEY (`idcuenta`)
) ENGINE=INNODB AUTO_INCREMENT=158 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `datosfactura`;

CREATE TABLE `datosfactura` (
  `idpersona` INT(11) DEFAULT NULL,
  `nitci` VARCHAR(30) NOT NULL,
  `razonsocial` VARCHAR(200) DEFAULT NULL,
  PRIMARY KEY (`nitci`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `detalledocumento`;

CREATE TABLE `detalledocumento` (
  `iddet` INT(11) NOT NULL AUTO_INCREMENT,
  `iddocumento` INT(11) DEFAULT NULL,
  `idbitacora` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `fechaaceptar` DATE DEFAULT NULL,
  PRIMARY KEY (`iddet`),
  KEY `FK_detalledocumento` (`iddocumento`),
  KEY `FK_detalledocumento_bi` (`idbitacora`),
  CONSTRAINT `FK_detalledocumento` FOREIGN KEY (`iddocumento`) REFERENCES `documento` (`iddocumento`),
  CONSTRAINT `FK_detalledocumento_bi` FOREIGN KEY (`idbitacora`) REFERENCES `bitacora` (`idbitacora`)
) ENGINE=INNODB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `deudas`;

CREATE TABLE `deudas` (
  `iddeudas` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha` DATE NOT NULL,
  `monto` DECIMAL(18,2) NOT NULL,
  `estado` INT(11) NOT NULL,
  `idempresa` INT(11) NOT NULL,
  `idusuario` INT(11) NOT NULL,
  PRIMARY KEY (`iddeudas`),
  KEY `fk_empresa_deudas` (`idempresa`),
  KEY `fk_deudas_persona` (`idusuario`),
  CONSTRAINT `fk_deudas_persona` FOREIGN KEY (`idusuario`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_empresa_deudas` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=525 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `distamb`;

CREATE TABLE `distamb` (
  `intdistAmb` INT(11) NOT NULL AUTO_INCREMENT,
  `idarea` INT(11) NOT NULL,
  `descripcion` TEXT NOT NULL,
  PRIMARY KEY (`intdistAmb`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `documento`;

CREATE TABLE `documento` (
  `iddocumento` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` TEXT DEFAULT NULL,
  `idbitacora` INT(11) NOT NULL,
  `tipo` VARCHAR(45) DEFAULT NULL,
  `ruta` VARCHAR(100) NOT NULL,
  `formato` CHAR(1) DEFAULT 'd',
  `estado` INT(11) DEFAULT 1,
  PRIMARY KEY (`iddocumento`),
  KEY `idempresa` (`idempresa`),
  KEY `FK_documento_bit_` (`idbitacora`),
  KEY `FK_documento_persona` (`idresponsable`),
  CONSTRAINT `FK_documento_persona` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `documento_ibfk_1` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `dosificacion`;

CREATE TABLE `dosificacion` (
  `iddosificar` INT(11) NOT NULL AUTO_INCREMENT,
  `fechatramite` DATE DEFAULT NULL,
  `numfact` BIGINT(20) DEFAULT NULL,
  `numAut` BIGINT(20) DEFAULT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `llave` VARCHAR(300) DEFAULT NULL,
  `fechalimite` DATE DEFAULT NULL,
  `numTramite` INT(11) DEFAULT NULL,
  `idpuntoventa` INT(11) DEFAULT NULL,
  `cant` INT(11) DEFAULT NULL,
  `tipo` INT(11) DEFAULT NULL,
  PRIMARY KEY (`iddosificar`),
  KEY `FK_dosificacion_puntoventa` (`idpuntoventa`),
  KEY `dosificacion_persona` (`responsable`),
  KEY `tipo` (`tipo`),
  CONSTRAINT `FK_dosificacion_puntoventa` FOREIGN KEY (`idpuntoventa`) REFERENCES `puntoventa` (`idPuntoVenta`),
  CONSTRAINT `dosificacion_ibfk_1` FOREIGN KEY (`tipo`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `dosificacion_persona` FOREIGN KEY (`responsable`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `empresa`;

CREATE TABLE `empresa` (
  `idempresa` INT(11) NOT NULL AUTO_INCREMENT,
  `razonSocial` VARCHAR(200) NOT NULL,
  `nit` BIGINT(20) NOT NULL,
  `num_empresa` BIGINT(20) NOT NULL,
  `ter_cliente` INT(11) NOT NULL,
  `mesCierre` VARCHAR(45) NOT NULL,
  `direccionFiscal` VARCHAR(45) NOT NULL,
  `telefonoFiscal` BIGINT(20) NOT NULL,
  `idResponsable` INT(11) NOT NULL,
  `actividad` VARCHAR(500) DEFAULT NULL,
  `usuario_OfV` VARCHAR(45) DEFAULT NULL,
  `pass_OfV` VARCHAR(45) DEFAULT NULL,
  `tarjeta_galileo` VARCHAR(45) DEFAULT NULL,
  `pin_galileo` VARCHAR(45) DEFAULT NULL,
  `database` VARCHAR(100) DEFAULT NULL,
  `comision` DECIMAL(18,3) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `obs` VARCHAR(200) DEFAULT NULL,
  `correoAsignado` VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (`idempresa`),
  KEY `idResponsable` (`idResponsable`),
  CONSTRAINT `empresa_ibfk_1` FOREIGN KEY (`idResponsable`) REFERENCES `responsable` (`idresponsable`)
) ENGINE=INNODB AUTO_INCREMENT=2591 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `empresaactividad`;

CREATE TABLE `empresaactividad` (
  `idea` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) DEFAULT NULL,
  `idactividad` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idea`),
  KEY `idempresa` (`idempresa`),
  KEY `idactividad` (`idactividad`),
  CONSTRAINT `empresaactividad_ibfk_1` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `empresaactividad_ibfk_2` FOREIGN KEY (`idactividad`) REFERENCES `actividad` (`idActividad`)
) ENGINE=INNODB AUTO_INCREMENT=1061 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `empresatemp`;

CREATE TABLE `empresatemp` (
  `idempresa` INT(11) NOT NULL AUTO_INCREMENT,
  `numfact` BIGINT(20) DEFAULT NULL,
  `numaut` VARCHAR(64) DEFAULT NULL,
  PRIMARY KEY (`idempresa`),
  CONSTRAINT `FK_empresatemp_empresa` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=2591 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `hotelera_actividad`;

CREATE TABLE `hotelera_actividad` (
  `id` BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nit` BIGINT(20) DEFAULT NULL,
  `casamatriz` VARCHAR(200) DEFAULT NULL,
  `razonsocial` VARCHAR(200) DEFAULT NULL,
  `nombrecomercial` VARCHAR(200) DEFAULT NULL,
  `direccion` VARCHAR(250) DEFAULT NULL,
  `tipoestablecimiento` INT(11) DEFAULT NULL,
  `descripciontipoestablecimiento` VARCHAR(50) DEFAULT NULL,
  `categoria` INT(11) DEFAULT NULL,
  `nthabitaciones` INT(11) DEFAULT NULL,
  `nhabitacionessim` INT(11) DEFAULT NULL,
  `nhabitacionesdob` INT(11) DEFAULT NULL,
  `nhabitacionestri` INT(11) DEFAULT NULL,
  `nhabitacionescua` INT(11) DEFAULT NULL,
  `nhabitacionesmat` INT(11) DEFAULT NULL,
  `nsuites` INT(11) DEFAULT NULL,
  `ndepartamentos` INT(11) DEFAULT NULL,
  `ncabanas` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `idusuario` INT(11) DEFAULT NULL,
  `created_at` DATETIME DEFAULT NULL,
  `updated_at` DATETIME DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `kardex_registro`;

CREATE TABLE `kardex_registro` (
  `idkardex` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `gestion` INT(11) NOT NULL,
  `mes` INT(11) NOT NULL,
  `compras` FLOAT NOT NULL DEFAULT 0,
  `ventas` FLOAT NOT NULL DEFAULT 0,
  `it` FLOAT NOT NULL DEFAULT 0,
  `ivas` FLOAT NOT NULL DEFAULT 0,
  `saldo_mes_anterior` FLOAT NOT NULL DEFAULT 0,
  `saldo_it` FLOAT NOT NULL DEFAULT 0,
  `comision` FLOAT NOT NULL DEFAULT 0,
  `observaciones` TEXT DEFAULT NULL,
  `notas_celdas` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (JSON_VALID(`notas_celdas`)),
  `constancia_it` VARCHAR(255) DEFAULT NULL,
  `constancia_ivas` VARCHAR(255) DEFAULT NULL,
  `idusuario_creador` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idkardex`)
) ENGINE=INNODB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;
DROP TABLE IF EXISTS `kardex_sumas`;

CREATE TABLE `kardex_sumas` (
  `idsuma` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) NOT NULL,
  `mes` INT(11) NOT NULL,
  `anio` INT(11) NOT NULL,
  `total_ventas` DECIMAL(14,5) DEFAULT 0.00000,
  `compras_total1` DECIMAL(14,5) DEFAULT 0.00000,
  `compras_no_sujeto` DECIMAL(14,5) DEFAULT 0.00000,
  `compras_subtotal` DECIMAL(14,5) DEFAULT 0.00000,
  `compras_descuentos` DECIMAL(14,5) DEFAULT 0.00000,
  `otros_gastos` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci DEFAULT 0,
  `iva_anterior` DECIMAL(14,5) DEFAULT 0.00000,
  `iue` DECIMAL(14,5) DEFAULT 0.00000,
  `comision` DECIMAL(14,5) DEFAULT 0.00000,
  `nota_debito` DECIMAL(14,5) DEFAULT NULL,
  `idusuario_creador` INT(11) DEFAULT 0,
  `fecha` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP(),
  `permitir_edicion` TINYINT(4) DEFAULT 0,
  `tipo_calculo` VARCHAR(50) DEFAULT 'con_iva',
  `observaciones_ventas` VARCHAR(255) DEFAULT NULL,
  `observaciones_sucursales` TEXT DEFAULT NULL,
  `observaciones_compras` VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`idsuma`)
) ENGINE=INNODB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DROP TABLE IF EXISTS `kardex_sumas_compras`;

CREATE TABLE `kardex_sumas_compras` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `idsuma` INT(11) NOT NULL,
  `fila_index` INT(11) NOT NULL,
  `numFactura` VARCHAR(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci DEFAULT NULL,
  `importe100` DECIMAL(14,5) DEFAULT 0.00000,
  `importeGasolina` DECIMAL(14,5) DEFAULT 0.00000,
  `importeIce100` DECIMAL(14,5) DEFAULT 0.00000,
  `importeIceCredito` DECIMAL(14,5) DEFAULT 0.00000,
  `descuento` DECIMAL(14,5) DEFAULT 0.00000,
  PRIMARY KEY (`id`),
  KEY `idsuma` (`idsuma`),
  CONSTRAINT `kardex_sumas_compras_ibfk_1` FOREIGN KEY (`idsuma`) REFERENCES `kardex_sumas` (`idsuma`) ON DELETE CASCADE
) ENGINE=INNODB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DROP TABLE IF EXISTS `kardex_sumas_pagos`;

CREATE TABLE `kardex_sumas_pagos` (
  `idpago` INT(11) NOT NULL AUTO_INCREMENT,
  `idsuma` INT(11) NOT NULL,
  `monto` DECIMAL(14,2) NOT NULL,
  `fecha_pago` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP(),
  `observaciones` VARCHAR(255) DEFAULT NULL,
  `idusuario_creador` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idpago`),
  KEY `idsuma` (`idsuma`),
  CONSTRAINT `kardex_sumas_pagos_ibfk_1` FOREIGN KEY (`idsuma`) REFERENCES `kardex_sumas` (`idsuma`) ON DELETE CASCADE
) ENGINE=INNODB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

DROP TABLE IF EXISTS `kardex_sumas_ventas`;

CREATE TABLE `kardex_sumas_ventas` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `idsuma` INT(11) NOT NULL,
  `idpuntoVenta` INT(11) NOT NULL,
  `fila_index` INT(11) NOT NULL,
  `numFactura` VARCHAR(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci DEFAULT NULL,
  `importe` DECIMAL(14,5) DEFAULT 0.00000,
  `importe_digital` DECIMAL(14,5) DEFAULT 0.00000,
  `descuento_digital` DECIMAL(14,5) DEFAULT 0.00000,
  `ice_digital` DECIMAL(14,5) DEFAULT 0.00000,
  PRIMARY KEY (`id`),
  KEY `idsuma` (`idsuma`),
  CONSTRAINT `kardex_sumas_ventas_ibfk_1` FOREIGN KEY (`idsuma`) REFERENCES `kardex_sumas` (`idsuma`) ON DELETE CASCADE
) ENGINE=INNODB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `kardex_ventas_detalle`;

CREATE TABLE `kardex_ventas_detalle` (
  `iddetalle` INT(11) NOT NULL AUTO_INCREMENT,
  `idkardex` INT(11) NOT NULL,
  `idpuntoventa` INT(11) NOT NULL,
  `manuales` FLOAT DEFAULT 0,
  `digitales` FLOAT DEFAULT 0,
  PRIMARY KEY (`iddetalle`),
  KEY `idkardex` (`idkardex`),
  KEY `idpuntoventa` (`idpuntoventa`),
  CONSTRAINT `kardex_ventas_detalle_ibfk_1` FOREIGN KEY (`idkardex`) REFERENCES `kardex_registro` (`idkardex`) ON DELETE CASCADE,
  CONSTRAINT `kardex_ventas_detalle_ibfk_2` FOREIGN KEY (`idpuntoventa`) REFERENCES `puntoventa` (`idPuntoVenta`) ON DELETE CASCADE
) ENGINE=INNODB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `mese`;

CREATE TABLE `mese` (
  `idmes` INT(11) NOT NULL AUTO_INCREMENT,
  `mesl` VARCHAR(50) DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idmes`)
) ENGINE=INNODB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `message`;

CREATE TABLE `message` (
  `id` VARCHAR(50) NOT NULL,
  `remoteId` VARCHAR(200) DEFAULT NULL,
  `from` VARCHAR(50) DEFAULT NULL,
  `to` VARCHAR(50) DEFAULT NULL,
  `body` TEXT DEFAULT NULL,
  `fromMe` TINYINT(1) DEFAULT 0,
  `createdAt` DATETIME DEFAULT NULL,
  `seen` TINYINT(1) DEFAULT 0,
  `chatId` VARCHAR(50) DEFAULT NULL,
  `priority` ENUM('low','normal','high') NOT NULL DEFAULT 'normal',
  PRIMARY KEY (`id`),
  KEY `idx_message_priority_created` (`priority`,`createdAt`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish2_ci;

DROP TABLE IF EXISTS `mycuentaempresa`;

CREATE TABLE `mycuentaempresa` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `folio` INT(11) DEFAULT NULL,
  `parcial` VARCHAR(50) DEFAULT NULL,
  `debe` DECIMAL(18,5) DEFAULT 0.00000,
  `haber` DECIMAL(18,5) DEFAULT 0.00000,
  `gestion` INT(11) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_mycuentaempresa` (`idempresa`),
  KEY `FK_mycuentaempresa_cuenta` (`idcuenta`),
  CONSTRAINT `FK_mycuentaempresa` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `FK_mycuentaempresa_cuenta` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `myingresosegresos`;

CREATE TABLE `myingresosegresos` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) DEFAULT NULL,
  `gestion` INT(11) DEFAULT NULL,
  `ingresobruto` DECIMAL(18,5) DEFAULT NULL,
  `egreso` DECIMAL(18,5) DEFAULT NULL,
  `pagodebito` DECIMAL(18,5) DEFAULT NULL,
  `gastosbrutos` DECIMAL(18,5) DEFAULT NULL,
  `comprascfiva` DECIMAL(18,5) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  `fechames` DATE DEFAULT NULL,
  `fechaimpuestos` DATE DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_myingresosegresos` (`idempresa`),
  CONSTRAINT `FK_myingresosegresos` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `nit`;

CREATE TABLE `nit` (
  `nit` VARCHAR(20) DEFAULT NULL,
  `razonsocial` TEXT DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `ci` VARCHAR(20) DEFAULT NULL,
  `idpersona` INT(11) DEFAULT NULL,
  `numaut` VARCHAR(64) DEFAULT NULL,
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `nit_created_at_index` (`nit`),
  FULLTEXT KEY `nitRazon` (`razonsocial`)
) ENGINE=INNODB AUTO_INCREMENT=812563 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `nit_temp`;

CREATE TABLE `nit_temp` (
  `nit` VARCHAR(20) DEFAULT NULL,
  `razonsocial` VARCHAR(200) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `ci` VARCHAR(20) DEFAULT NULL,
  `idpersona` INT(11) DEFAULT NULL,
  `numaut` VARCHAR(64) DEFAULT NULL,
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=580105 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;


DROP TABLE IF EXISTS `origen`;

CREATE TABLE `origen` (
  `idorigen` INT(11) NOT NULL AUTO_INCREMENT,
  `tipo` VARCHAR(50) DEFAULT NULL,
  `idpersona` INT(11) NOT NULL,
  PRIMARY KEY (`idorigen`),
  UNIQUE KEY `idpersona` (`idpersona`),
  CONSTRAINT `origen_ibfk_1` FOREIGN KEY (`idpersona`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `otrosservicios`;

CREATE TABLE `otrosservicios` (
  `idotro` INT(11) NOT NULL AUTO_INCREMENT,
  `idservicio` INT(11) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  `precio` DECIMAL(18,3) DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `ano` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idotro`),
  KEY `FK_otrosServicios_servicios` (`idservicio`),
  KEY `FK_otroservi_empre` (`idempresa`),
  CONSTRAINT `FK_otrosServicios_servicios` FOREIGN KEY (`idservicio`) REFERENCES `servicios` (`idservicio`),
  CONSTRAINT `FK_otroservi_empre` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `pagos`;

CREATE TABLE `pagos` (
  `idpago` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha` DATE DEFAULT NULL,
  `monto` DECIMAL(18,3) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `observacion` VARCHAR(200) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `saldo` DECIMAL(18,3) DEFAULT 0.000,
  `deuda` DECIMAL(18,3) DEFAULT 0.000,
  PRIMARY KEY (`idpago`),
  KEY `Fk_empresa_pagos` (`idempresa`),
  KEY `fk_pagos_res` (`idresponsable`),
  CONSTRAINT `Fk_empresa_pagos` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `fk_pagos_res` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `persona`;

CREATE TABLE `persona` (
  `idpersona` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `paterno` VARCHAR(45) NOT NULL,
  `materno` VARCHAR(45) DEFAULT NULL,
  `ci` VARCHAR(45) NOT NULL,
  `direccion` VARCHAR(45) DEFAULT NULL,
  `telefono` VARCHAR(45) DEFAULT NULL,
  `fullname` VARCHAR(200) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `user` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idpersona`),
  UNIQUE KEY `unicos_persona` (`ci`),
  KEY `FK_persona` (`user`),
  CONSTRAINT `FK_persona` FOREIGN KEY (`user`) REFERENCES `cruge_user` (`iduser`)
) ENGINE=INNODB AUTO_INCREMENT=4754 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC;

DROP TABLE IF EXISTS `proceso`;

CREATE TABLE `proceso` (
  `idproceso` INT(11) NOT NULL AUTO_INCREMENT,
  `nombreProceso` VARCHAR(45) DEFAULT NULL,
  `descripcion` VARCHAR(45) DEFAULT NULL,
  PRIMARY KEY (`idproceso`)
) ENGINE=INNODB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `ps_pagos`;

CREATE TABLE `ps_pagos` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `mes` INT(11) DEFAULT NULL,
  `gestion` INT(11) DEFAULT NULL,
  `sueldo` DECIMAL(18,5) DEFAULT NULL,
  `cns` DECIMAL(18,5) DEFAULT NULL,
  `afp` DECIMAL(18,5) DEFAULT NULL,
  `aguinaldo` DECIMAL(18,5) DEFAULT NULL,
  `indeminizacion` DECIMAL(18,5) DEFAULT NULL,
  `haberbasico` DECIMAL(18,5) DEFAULT NULL,
  `afppatronal` DECIMAL(18,5) DEFAULT NULL,
  `fechadev` DATE DEFAULT NULL,
  `fechapago` DATE DEFAULT NULL,
  `concepto` VARCHAR(200) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `iduse` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `puntoventa`;

CREATE TABLE `puntoventa` (
  `idPuntoVenta` INT(11) NOT NULL AUTO_INCREMENT,
  `idEmpresa` INT(11) NOT NULL,
  `num_sucursall` INT(11) NOT NULL,
  `direccion_suc` VARCHAR(45) DEFAULT NULL,
  `nombre` VARCHAR(55) DEFAULT NULL,
  PRIMARY KEY (`idPuntoVenta`),
  KEY `idEmpresa` (`idEmpresa`),
  CONSTRAINT `puntoventa_ibfk_1` FOREIGN KEY (`idEmpresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=2928 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `responsable`;

CREATE TABLE `responsable` (
  `idresponsable` INT(11) NOT NULL AUTO_INCREMENT,
  `tipoResponsable` VARCHAR(45) NOT NULL,
  `idPersona` INT(11) NOT NULL,
  PRIMARY KEY (`idresponsable`),
  KEY `FK_responsable` (`idPersona`),
  CONSTRAINT `FK_responsable` FOREIGN KEY (`idPersona`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB AUTO_INCREMENT=2539 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci CHECKSUM=1 DELAY_KEY_WRITE=1 ROW_FORMAT=DYNAMIC;
DROP TABLE IF EXISTS `resumenbalance`;

CREATE TABLE `resumenbalance` (
  `idbalance` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) DEFAULT NULL,
  `balanceiue` DECIMAL(18,3) DEFAULT NULL,
  `total` DECIMAL(18,3) DEFAULT NULL,
  `cierre` INT(11) DEFAULT NULL,
  `idusuario` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idbalance`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `seguimiento`;

CREATE TABLE `seguimiento` (
  `idsgto` INT(11) NOT NULL AUTO_INCREMENT,
  `idempresa` INT(11) DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  `ventas` DECIMAL(18,2) DEFAULT NULL,
  `compras` DECIMAL(18,2) DEFAULT NULL,
  `iva` DECIMAL(18,2) DEFAULT NULL,
  `it` DECIMAL(18,2) DEFAULT NULL,
  `saldoiva` DECIMAL(18,2) DEFAULT NULL,
  `saldoiue` DECIMAL(18,2) DEFAULT NULL,
  `comision` DECIMAL(18,2) DEFAULT NULL,
  `total` DECIMAL(18,2) DEFAULT NULL,
  `observacion` VARCHAR(500) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `pago` DECIMAL(18,2) DEFAULT NULL,
  `cancelado` TINYINT(1) DEFAULT 0,
  `ano` INT(11) DEFAULT NULL,
  `otro` DECIMAL(18,2) DEFAULT 0.00,
  `combustiblescompra` DECIMAL(18,2) DEFAULT 0.00,
  `ley111770` DECIMAL(18,2) DEFAULT NULL,
  `comprasreales` DECIMAL(18,2) DEFAULT NULL,
  `ntalonarios` INT(11) DEFAULT NULL,
  `exento` DECIMAL(18,2) DEFAULT NULL,
  `saldoiva_ant` DECIMAL(18,2) DEFAULT NULL,
  `saldoiue_ant` DECIMAL(18,2) DEFAULT NULL,
  PRIMARY KEY (`idsgto`),
  UNIQUE KEY `mes` (`mes`,`ano`,`idempresa`),
  KEY `FK_seguimiento_emp` (`idempresa`),
  CONSTRAINT `FK_seguimiento_emp` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`)
) ENGINE=INNODB AUTO_INCREMENT=1050 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `servicios`;

CREATE TABLE `servicios` (
  `idservicio` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(200) DEFAULT NULL,
  `precio` DECIMAL(18,3) DEFAULT NULL,
  `descripcion` VARCHAR(500) DEFAULT NULL,
  PRIMARY KEY (`idservicio`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `suma`;

CREATE TABLE `suma` (
  `idsuma` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha` DATE DEFAULT NULL,
  `it` DECIMAL(18,2) DEFAULT NULL,
  `iva` DECIMAL(18,2) DEFAULT NULL,
  `saldoiva` DECIMAL(18,2) DEFAULT NULL,
  `saldoit` DECIMAL(18,2) DEFAULT NULL,
  `totalventas` DECIMAL(18,2) DEFAULT NULL,
  `totalcompras` DECIMAL(18,2) DEFAULT NULL,
  `combustiblescompra` DECIMAL(18,2) DEFAULT NULL,
  `ley111770` DECIMAL(18,2) DEFAULT NULL,
  `mes` INT(11) DEFAULT NULL,
  `anio` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  PRIMARY KEY (`idsuma`),
  KEY `FK_suma_empresa` (`idempresa`),
  KEY `FK_suma_persona` (`idresponsable`),
  CONSTRAINT `FK_suma_empresa` FOREIGN KEY (`idempresa`) REFERENCES `empresa` (`idempresa`),
  CONSTRAINT `FK_suma_persona` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

CREATE TABLE `sumacomprasdetalle` (
  `iddetallesuma` INT(11) NOT NULL AUTO_INCREMENT,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `obs` VARCHAR(50) DEFAULT NULL,
  `idsgto` INT(11) DEFAULT NULL,
  `tipo` INT(11) DEFAULT NULL,
  `talonario` INT(11) DEFAULT NULL,
  PRIMARY KEY (`iddetallesuma`),
  KEY `tipo` (`tipo`),
  KEY `idsgto` (`idsgto`),
  CONSTRAINT `sumacomprasdetalle_ibfk_1` FOREIGN KEY (`tipo`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `sumacomprasdetalle_ibfk_2` FOREIGN KEY (`idsgto`) REFERENCES `seguimiento` (`idsgto`)
) ENGINE=INNODB AUTO_INCREMENT=80642 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `sumadetalle`;

CREATE TABLE `sumadetalle` (
  `iddetallesuma` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoventa` INT(20) DEFAULT NULL,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `obs` VARCHAR(50) DEFAULT NULL,
  `idsgto` INT(11) DEFAULT NULL,
  `talonario` INT(11) DEFAULT NULL,
  `electronicas` DECIMAL(18,2) DEFAULT NULL,
  PRIMARY KEY (`iddetallesuma`),
  KEY `FK_sumadetalle_tipofactura` (`talonario`),
  KEY `FK_sumadetalle_seguimiento` (`idsgto`),
  KEY `idpuntoventa` (`idpuntoventa`),
  CONSTRAINT `sumadetalle_ibfk_1` FOREIGN KEY (`idpuntoventa`) REFERENCES `puntoventa` (`idPuntoVenta`),
  CONSTRAINT `sumadetalle_ibfk_2` FOREIGN KEY (`idsgto`) REFERENCES `seguimiento` (`idsgto`)
) ENGINE=INNODB AUTO_INCREMENT=3588 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `sumatalonarios`;

CREATE TABLE `sumatalonarios` (
  `idtalonarios` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `factini` INT(11) DEFAULT NULL,
  `factfin` INT(11) DEFAULT NULL,
  `talonario` INT(11) DEFAULT NULL,
  `numAut` VARCHAR(20) DEFAULT NULL,
  `idsumadetalle` INT(11) DEFAULT NULL,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `tipo` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idtalonarios`),
  KEY `FK_sumatalonarios_sumadetalle` (`idsumadetalle`),
  CONSTRAINT `FK_sumatalonarios_sumadetalle` FOREIGN KEY (`idsumadetalle`) REFERENCES `sumadetalle` (`iddetallesuma`) ON DELETE CASCADE
) ENGINE=INNODB AUTO_INCREMENT=9962 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `sumaventassdetalle`;

CREATE TABLE `sumaventassdetalle` (
  `iddetallesuma` BIGINT(11) NOT NULL AUTO_INCREMENT,
  `nfact` BIGINT(20) DEFAULT NULL,
  `monto` DECIMAL(18,2) DEFAULT NULL,
  `obs` VARCHAR(50) DEFAULT NULL,
  `idtalonario` BIGINT(11) DEFAULT NULL,
  `tipo` INT(11) DEFAULT NULL,
  PRIMARY KEY (`iddetallesuma`),
  KEY `tipo` (`tipo`),
  KEY `idsumadetallesuma` (`idtalonario`),
  CONSTRAINT `FK_sumaventassdetalle_talonarios` FOREIGN KEY (`idtalonario`) REFERENCES `sumatalonarios` (`idtalonarios`) ON DELETE CASCADE,
  CONSTRAINT `sumaventassdetalle_ibfk_1` FOREIGN KEY (`tipo`) REFERENCES `tipofactura` (`idtipo`)
) ENGINE=INNODB AUTO_INCREMENT=292452 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `talonario`;

CREATE TABLE `talonario` (
  `idtalonario` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha` DATE DEFAULT NULL,
  `cantidad` INT(11) DEFAULT NULL,
  `ini` INT(11) DEFAULT NULL,
  `fin` INT(11) DEFAULT NULL,
  `iddosificacion` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idtalonario`),
  KEY `dosificaion_talonario` (`iddosificacion`),
  CONSTRAINT `dosificaion_talonario` FOREIGN KEY (`iddosificacion`) REFERENCES `dosificacion` (`iddosificar`)
) ENGINE=INNODB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `tbaux`;

CREATE TABLE `tbaux` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `idusu` INT(11) DEFAULT NULL,
  `empresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `tipofactura`;

CREATE TABLE `tipofactura` (
  `idtipo` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) DEFAULT NULL,
  `abr` VARCHAR(3) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `cat` INT(11) DEFAULT 1,
  `valor` VARCHAR(3) DEFAULT NULL,
  PRIMARY KEY (`idtipo`)
) ENGINE=INNODB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `trabajo`;

CREATE TABLE `trabajo` (
  `idtrabajo` INT(11) NOT NULL AUTO_INCREMENT,
  `idservicio` INT(11) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  `descripcion` VARCHAR(200) DEFAULT NULL,
  PRIMARY KEY (`idtrabajo`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `trans_construccion`;

CREATE TABLE `trans_construccion` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `nit` BIGINT(20) DEFAULT NULL,
  `sociedadaccidentada` INT(11) DEFAULT NULL,
  `numtestimonio` VARCHAR(20) DEFAULT NULL,
  `fechasuscripcion` DATE DEFAULT NULL,
  `razonsocial` VARCHAR(100) DEFAULT NULL,
  `nitsocios` BIGINT(20) DEFAULT NULL,
  `nidentificacion` INT(11) DEFAULT NULL,
  `ncontrato` VARCHAR(20) DEFAULT NULL,
  `fechacontrato` DATE DEFAULT NULL,
  `importetotal` DECIMAL(14,2) DEFAULT NULL,
  `ncontratomod` VARCHAR(20) DEFAULT NULL,
  `fechacontratomod` DATE DEFAULT NULL,
  `importetotalmod` DECIMAL(14,2) DEFAULT NULL,
  `tipoconstruccion` INT(11) DEFAULT NULL,
  `destino` INT(11) DEFAULT NULL,
  `tiempo` INT(11) DEFAULT NULL,
  `periodoplanilla` INT(11) DEFAULT NULL,
  `descripcionperiodo` VARCHAR(15) DEFAULT NULL,
  `financiamiento` INT(11) DEFAULT NULL,
  `nombreentidad` VARCHAR(100) DEFAULT NULL,
  `nombrepropietario` VARCHAR(100) DEFAULT NULL,
  `nitpro` VARCHAR(14) DEFAULT NULL,
  `nombreinmueble` VARCHAR(100) DEFAULT NULL,
  `departmento` VARCHAR(50) DEFAULT NULL,
  `municipio` VARCHAR(50) DEFAULT NULL,
  `ciudad` VARCHAR(50) DEFAULT NULL,
  `direccion` VARCHAR(100) DEFAULT NULL,
  `permiso` VARCHAR(50) DEFAULT NULL,
  `fechaaprobacion` DATE DEFAULT NULL,
  `totalmetros2` VARCHAR(50) DEFAULT NULL,
  `costou` DECIMAL(14,2) DEFAULT NULL,
  `costototalmate` DECIMAL(14,2) DEFAULT NULL,
  `costototalmano` DECIMAL(14,2) DEFAULT NULL,
  `costototalgasto` DECIMAL(14,2) DEFAULT NULL,
  `costototalbien` DECIMAL(14,2) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `user` INT(11) DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  `created_at` DATE DEFAULT NULL,
  `updated_at` DATE DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tipoconstruccion` (`tipoconstruccion`),
  KEY `destino` (`destino`),
  KEY `financiamiento` (`financiamiento`),
  KEY `periodoplanilla` (`periodoplanilla`),
  KEY `sociedadaccidentada` (`sociedadaccidentada`),
  CONSTRAINT `trans_construccion_ibfk_1` FOREIGN KEY (`tipoconstruccion`) REFERENCES `trans_tipo` (`id`),
  CONSTRAINT `trans_construccion_ibfk_3` FOREIGN KEY (`destino`) REFERENCES `trans_tipo` (`id`),
  CONSTRAINT `trans_construccion_ibfk_4` FOREIGN KEY (`financiamiento`) REFERENCES `trans_tipo` (`id`),
  CONSTRAINT `trans_construccion_ibfk_5` FOREIGN KEY (`periodoplanilla`) REFERENCES `trans_tipo` (`id`),
  CONSTRAINT `trans_construccion_ibfk_6` FOREIGN KEY (`sociedadaccidentada`) REFERENCES `trans_tipo` (`id`)
) ENGINE=INNODB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `trans_inmueble`;

CREATE TABLE `trans_inmueble` (
  `id` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nidentificacion` INT(11) DEFAULT NULL,
  `nit` BIGINT(20) DEFAULT NULL,
  `nombre` VARCHAR(100) DEFAULT NULL,
  `periodoplanillaIni` DATE DEFAULT NULL,
  `periodoplanillafin` DATE DEFAULT NULL,
  `nplanilla` VARCHAR(50) DEFAULT NULL,
  `descripcion` VARCHAR(50) DEFAULT NULL,
  `unidad` VARCHAR(10) DEFAULT NULL,
  `cantacu` DECIMAL(10,2) DEFAULT NULL,
  `cantconsp` DECIMAL(10,2) DEFAULT NULL,
  `cantconsa` DECIMAL(10,2) DEFAULT NULL,
  `costomatacuant` DECIMAL(10,2) DEFAULT NULL,
  `costomatper` DECIMAL(10,2) DEFAULT NULL,
  `costomatacu` DECIMAL(10,2) DEFAULT NULL,
  `costomanoper` DECIMAL(10,2) DEFAULT NULL,
  `costomanoactper` DECIMAL(10,2) DEFAULT NULL,
  `costomanoacuact` DECIMAL(10,2) DEFAULT NULL,
  `gastoindirectoperant` DECIMAL(10,2) DEFAULT NULL,
  `gastoindirectoperact` DECIMAL(10,2) DEFAULT NULL,
  `gastoindirectoacu_h_peract` DECIMAL(10,2) DEFAULT NULL,
  `costototal` DECIMAL(10,2) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `user` INT(11) DEFAULT NULL,
  `created_at` DATE DEFAULT NULL,
  `updated_at` DATE DEFAULT NULL,
  `idempresa` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
DROP TABLE IF EXISTS `trans_tipo`;

CREATE TABLE `trans_tipo` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(60) DEFAULT NULL,
  `cod` TINYINT(4) DEFAULT NULL,
  `estado` INT(11) DEFAULT 1,
  `grupo` INT(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

DROP TABLE IF EXISTS `valor`;

CREATE TABLE `valor` (
  `idpocentaje` INT(11) DEFAULT NULL,
  `nombre` VARCHAR(60) NOT NULL,
  `valor` VARCHAR(30) DEFAULT NULL,
  `fecha` DATE DEFAULT NULL,
  `responsable` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  PRIMARY KEY (`nombre`),
  KEY `FK_porcentaje_porcentaje` (`responsable`),
  CONSTRAINT `FK_porcentaje_porcentaje` FOREIGN KEY (`responsable`) REFERENCES `persona` (`idpersona`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `venta`;

CREATE TABLE `venta` (
  `idventa` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `nitCliente` BIGINT(20) NOT NULL,
  `razonSocial` VARCHAR(500) NOT NULL,
  `numFact` BIGINT(20) NOT NULL,
  `numAut` DECIMAL(18,0) NOT NULL,
  `fechaCliente` DATE NOT NULL,
  `totalFact` DECIMAL(18,3) NOT NULL,
  `importeIce` DECIMAL(18,3) NOT NULL,
  `importeExento` DECIMAL(18,3) NOT NULL,
  `importeNeto` DECIMAL(18,3) NOT NULL,
  `debitoFiscal` DECIMAL(18,3) NOT NULL,
  `codigoControl` VARCHAR(45) NOT NULL,
  `mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `idrubro` INT(11) NOT NULL,
  `tipo` INT(11) DEFAULT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta` (`tipo`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_nit` (`nitCliente`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  CONSTRAINT `FK_venta_cuenta` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `FK_venta_tipo_` FOREIGN KEY (`tipo`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB AUTO_INCREMENT=97735 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `ventaagrupadas`;

CREATE TABLE `ventaagrupadas` (
  `idventa` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechaCliente` DATE NOT NULL,
  `numFactini` BIGINT(20) NOT NULL,
  `numFactfin` BIGINT(20) NOT NULL,
  `numAut` VARCHAR(70) NOT NULL,
  `tipoestado` INT(11) DEFAULT NULL,
  `importeTotal` DECIMAL(18,5) NOT NULL,
  `importeice` DECIMAL(18,5) NOT NULL,
  `importetotalexentas` DECIMAL(18,5) NOT NULL,
  `importetotalgravadas` DECIMAL(18,5) NOT NULL,
  `importedebito` DECIMAL(18,5) NOT NULL,
  `debitofiscal` DECIMAL(18,5) NOT NULL,
  `mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `fechaClientefin` DATE DEFAULT NULL,
  `cantidad` INT(11) DEFAULT 0,
  `derechoFiscal` VARCHAR(10) DEFAULT 'SI',
  `estadoConsolidado` VARCHAR(20) DEFAULT 'CONSOLIDADO',
  `detalle` VARCHAR(500) DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  UNIQUE KEY `duplicados_fact` (`numFactini`,`numFactfin`,`numAut`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta` (`tipoestado`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  CONSTRAINT `FK_venta_cuenta_a` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_a` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona_a` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `FK_venta_tipo_a` FOREIGN KEY (`tipoestado`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `fk_venta_puntoventa_a` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB AUTO_INCREMENT=53109 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;
DROP TABLE IF EXISTS `ventacreditodebito`;

CREATE TABLE `ventacreditodebito` (
  `idventa` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechanota` DATE NOT NULL,
  `numnota` BIGINT(20) NOT NULL,
  `numAutnota` DECIMAL(18,0) NOT NULL,
  `nitCliente` BIGINT(13) NOT NULL,
  `razonSocial` VARCHAR(500) NOT NULL,
  `importeTotaldevolucion` DECIMAL(18,2) NOT NULL,
  `debitofiscal` DECIMAL(18,2) NOT NULL,
  `codigoControl` VARCHAR(17) NOT NULL,
  `fechafactura` DATE NOT NULL,
  `numFact` BIGINT(20) NOT NULL,
  `numAut` VARCHAR(64) NOT NULL,
  `importeTotalfact` DECIMAL(18,2) NOT NULL,
  `mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idventa`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  CONSTRAINT `FK_venta_cuenta_dc` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_dc` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona_dc` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_venta_puntoventa_dc` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `ventaestaciones`;

CREATE TABLE `ventaestaciones` (
  `idventa` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechaCliente` DATE NOT NULL,
  `numFact` BIGINT(20) NOT NULL,
  `numAut` VARCHAR(64) NOT NULL,
  `tipoestado` INT(11) DEFAULT NULL,
  `nitCliente` VARCHAR(20) NOT NULL,
  `razonSocial` VARCHAR(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `importeTotal` DECIMAL(18,5) NOT NULL,
  `descuento` DECIMAL(18,5) NOT NULL,
  `importedebito` DECIMAL(18,5) NOT NULL,
  `debitofiscal` DECIMAL(18,5) NOT NULL,
  `codigoControl` VARCHAR(17) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `placa` VARCHAR(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `pais` VARCHAR(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `tipoenvase` VARCHAR(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `tipoproducto` VARCHAR(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci DEFAULT NULL,
  `autorizacion` VARCHAR(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci DEFAULT '0',
  `mes` VARCHAR(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `ano` INT(11) NOT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idventa`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta` (`tipoestado`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  CONSTRAINT `FK_venta_cuenta_e` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_e` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona_e` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `FK_venta_tipo_e` FOREIGN KEY (`tipoestado`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `fk_venta_puntoventa_e` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB AUTO_INCREMENT=1604483 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `ventaestandar`;

CREATE TABLE `ventaestandar` (
  `idventa` BIGINT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechaCliente` DATE NOT NULL,
  `numFact` BIGINT(20) NOT NULL,
  `numAut` VARCHAR(64) NOT NULL,
  `tipoestado` INT(11) DEFAULT NULL,
  `nitCliente` VARCHAR(20) NOT NULL,
  `razonSocial` VARCHAR(255) NOT NULL,
  `importeTotal` DECIMAL(18,5) NOT NULL,
  `importeICETasa` DECIMAL(18,5) NOT NULL,
  `exportacionexentos` DECIMAL(18,5) NOT NULL,
  `ventastasa` DECIMAL(18,5) NOT NULL,
  `subtotal` DECIMAL(18,5) NOT NULL,
  `descuento` DECIMAL(18,5) NOT NULL,
  `importedebito` DECIMAL(18,5) NOT NULL,
  `debitofiscal` DECIMAL(18,5) NOT NULL,
  `codigoControl` VARCHAR(17) NOT NULL,
  `mes` INT(11) NOT NULL,
  `ano` INT(11) NOT NULL,
  `estado` INT(11) DEFAULT 1,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  `complemento` VARCHAR(2) DEFAULT NULL,
  `importecard` DECIMAL(18,5) DEFAULT 0.00000,
  `importeIEHD` DECIMAL(18,5) DEFAULT 0.00000,
  `importeIPJ` DECIMAL(18,5) DEFAULT 0.00000,
  `tasas` DECIMAL(18,5) DEFAULT 0.00000,
  `noiva` DECIMAL(18,5) DEFAULT 0.00000,
  `tipoventa` TINYINT(4) DEFAULT 0,
  `derecho` VARCHAR(4) DEFAULT NULL,
  `consolidado` VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta` (`tipoestado`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  KEY `num_aut_fac_` (`numAut`),
  KEY `fechas` (`fechaCliente`),
  KEY `nit` (`nitCliente`),
  KEY `num_fact` (`numFact`),
  KEY `razon` (`razonSocial`),
  KEY `mes` (`mes`),
  KEY `anio` (`ano`),
  CONSTRAINT `FK_venta_cuenta_n` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_n` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona_n` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `FK_venta_tipo_n` FOREIGN KEY (`tipoestado`) REFERENCES `tipofactura` (`idtipo`),
  CONSTRAINT `fk_venta_puntoventa_n` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB AUTO_INCREMENT=4455576 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

DROP TABLE IF EXISTS `ventareintegros`;

CREATE TABLE `ventareintegros` (
  `idventa` INT(11) NOT NULL AUTO_INCREMENT,
  `idpuntoVenta` INT(11) NOT NULL,
  `especificacion` INT(11) DEFAULT NULL,
  `num` BIGINT(20) NOT NULL,
  `fechaCliente` DATE NOT NULL,
  `importeTotal` DECIMAL(18,2) NOT NULL,
  `debitofiscal` DECIMAL(18,2) NOT NULL,
  `mes` VARCHAR(45) NOT NULL,
  `ano` INT(11) NOT NULL,
  `estado` INT(11) DEFAULT NULL,
  `idresponsable` INT(11) DEFAULT NULL,
  `idcuenta` INT(11) DEFAULT NULL,
  `idrazonsocial` INT(11) DEFAULT NULL,
  `fecha` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`idventa`),
  KEY `idpuntoVenta` (`idpuntoVenta`),
  KEY `FK_venta_persona` (`idresponsable`),
  KEY `FK_venta_cuenta` (`idcuenta`),
  KEY `FK_venta_nit_` (`idrazonsocial`),
  CONSTRAINT `FK_venta_cuenta_r` FOREIGN KEY (`idcuenta`) REFERENCES `cuenta` (`idcuenta`),
  CONSTRAINT `FK_venta_nit_r` FOREIGN KEY (`idrazonsocial`) REFERENCES `nit` (`id`),
  CONSTRAINT `FK_venta_persona_r` FOREIGN KEY (`idresponsable`) REFERENCES `persona` (`idpersona`),
  CONSTRAINT `fk_venta_puntoventa_r` FOREIGN KEY (`idpuntoVenta`) REFERENCES `puntoventa` (`idPuntoVenta`)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci;

/*Data for the table `ventareintegros` */

/* Trigger structure for table `control_registros` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_control_registros_calcular_total` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'daniel'@'%' */ /*!50003 TRIGGER `trg_control_registros_calcular_total` BEFORE INSERT ON `control_registros` FOR EACH ROW BEGIN
    SET NEW.total = NEW.iva + NEW.it + NEW.comision;
END */$$


DELIMITER ;

/* Trigger structure for table `control_registros` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `trg_control_registros_update_total` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'daniel'@'%' */ /*!50003 TRIGGER `trg_control_registros_update_total` BEFORE UPDATE ON `control_registros` FOR EACH ROW BEGIN
    SET NEW.total = NEW.iva + NEW.it + NEW.comision;
END */$$


DELIMITER ;

/* Trigger structure for table `empresa` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_empresa` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_empresa` AFTER INSERT ON `empresa` FOR EACH ROW BEGIN
	insert into empresatemp set idempresa=NEW.idempresa,
		numfact=0,numaut=0;
	insert into puntoventa(idEmpresa, num_sucursall,direccion_suc,nombre) 
		values(NEW.idempresa,'0',NEW.direccionFiscal,'Matriz');
    END */$$


DELIMITER ;

/* Trigger structure for table `empresa` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_empresa_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_empresa_update` AFTER UPDATE ON `empresa` FOR EACH ROW BEGIN
	update puntoventa set direccion_suc=NEW.direccionFiscal
		where idEmpresa=NEW.idempresa;
    END */$$


DELIMITER ;

/* Trigger structure for table `otrosservicios` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_otroservicios_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_otroservicios_insert` BEFORE INSERT ON `otrosservicios` FOR EACH ROW BEGIN
	
	declare idse_ integer;
	declare comi_ decimal(18,2);
	declare totalOtros_ decimal(18,2);
	set idse_=(select idsgto from seguimiento where idempresa=new.idempresa and mes=new.mes and ano=new.ano limit 1);
	set comi_=(select comision from empresa where idempresa=new.idempresa);
	set totalOtros_=NEW.precio;
	
	
	
	if(new.estado>0)then
		if(idse_<=>null)then
			insert into seguimiento(idempresa,mes,ventas,compras,iva,it,saldoiva,saldoiue,comision,total,observacion,fecha,idresponsable,pago,cancelado,ano,otro)
			values(new.idempresa,new.mes,0,0, 0 ,0,0,0,comi_,totalOtros_,'',now(),NEW.idresponsable,0,0,new.ano,totalOtros_);
		else
			
			update seguimiento set total=total+(NEW.precio),otro=otro+NEW.precio
			where idsgto=idse_;
		end if;
	end if;
    END */$$


DELIMITER ;

/* Trigger structure for table `otrosservicios` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_otroservicios_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_otroservicios_update` BEFORE UPDATE ON `otrosservicios` FOR EACH ROW BEGIN
	
	declare idse_ integer;
	declare comi_ decimal(18,2);
	declare totalOtros_ decimal(18,2);
	set idse_=(select idsgto from seguimiento where idempresa=new.idempresa and mes=new.mes and ano=new.ano limit 1);
	set comi_=(select comision from empresa where idempresa=new.idempresa);
	set totalOtros_=NEW.precio;
	
	
	
	if(new.estado>0)then
		if(idse_<=>null)then
			insert into seguimiento(idempresa,mes,ventas,compras,iva,it,saldoiva,saldoiue,comision,total,observacion,fecha,idresponsable,pago,cancelado,ano,otro)
			values(new.idempresa,new.mes,0,0, 0 ,0,0,0,comi_,totalOtros_,'',now(),NEW.idresponsable,0,0,new.ano,totalOtros_);
		else
			update seguimiento set total=total-(old.precio-NEW.precio),otro=otro-(old.precio-NEW.precio)
			where idsgto=idse_;
		end if;
	end if;
    END */$$


DELIMITER ;

/* Trigger structure for table `otrosservicios` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_otroservicios_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_otroservicios_delete` BEFORE DELETE ON `otrosservicios` FOR EACH ROW BEGIN
	
	declare idse_ integer;
	declare comi_ decimal(18,2);
	declare totalOtros_ decimal(18,2);
	set idse_=(select idsgto from seguimiento where idempresa=old.idempresa and mes=old.mes and ano=old.ano limit 1);
	set comi_=(select comision from empresa where idempresa=old.idempresa);
	set totalOtros_=old.precio;
	
	
	update seguimiento set total=total-(old.precio),otro=otro-(old.precio)
	where idsgto=idse_;
    END */$$


DELIMITER ;

/* Trigger structure for table `pagos` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_actu_deuda_pago` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_actu_deuda_pago` BEFORE INSERT ON `pagos` FOR EACH ROW BEGIN
	declare deuda_ decimal(18,2);
	set deuda_=(select monto from deudas where idempresa=new.idempresa);
	set NEW.saldo=deuda_-new.monto;
	set NEW.deuda=deuda_;
	update deudas set monto=monto-new.monto where idempresa=new.idempresa;
   END */$$


DELIMITER ;

/* Trigger structure for table `persona` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_fullname_i` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_fullname_i` BEFORE INSERT ON `persona` FOR EACH ROW BEGIN
		set new.fullname=concat(new.paterno,' ',new.materno,' ',new.nombre);
    END */$$


DELIMITER ;

/* Trigger structure for table `persona` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_fullname_u` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_fullname_u` BEFORE UPDATE ON `persona` FOR EACH ROW BEGIN
		set new.fullname=concat(new.paterno,' ',new.materno,' ',new.nombre);
    END */$$


DELIMITER ;

/* Trigger structure for table `seguimiento` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_seguimiento_deuda` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_seguimiento_deuda` BEFORE INSERT ON `seguimiento` FOR EACH ROW BEGIN
	declare deuda_ integer;
	set deuda_=(select iddeudas from deudas where idempresa=NEW.idempresa limit 1);
	if(deuda_<=>null)then
		insert into deudas(fecha,monto,estado,idempresa,idusuario)
			values(now(),NEW.total,1,NEW.idempresa,NEW.idresponsable);
	else
		update deudas set monto=monto+NEW.total
		where iddeudas=deuda_;
	end if;
    END */$$


DELIMITER ;

/* Trigger structure for table `seguimiento` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_seguimiento_deuda_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_seguimiento_deuda_update` BEFORE UPDATE ON `seguimiento` FOR EACH ROW BEGIN
	declare deuda_ integer;
	set deuda_=(select iddeudas from deudas where idempresa=NEW.idempresa limit 1);
	if(deuda_<=>null)then
		insert into deudas(fecha,monto,estado,idempresa,idusuario)
			values(now(),NEW.total,1,NEW.idempresa,NEW.idresponsable);
	else
		update deudas set monto=monto-(OLD.total-NEW.total)
		where iddeudas=deuda_;
	end if;
    END */$$


DELIMITER ;

/* Trigger structure for table `seguimiento` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tg_seguimiento_deuda_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tg_seguimiento_deuda_delete` BEFORE DELETE ON `seguimiento` FOR EACH ROW BEGIN
	declare deuda_ integer;
	set deuda_=(select iddeudas from deudas where idempresa=old.idempresa limit 1);
	
		update deudas set monto=monto-(OLD.total)
		where iddeudas=deuda_;
	
    END */$$


DELIMITER ;

/*Table structure for table `vw_control_resumen` */

DROP TABLE IF EXISTS `vw_control_resumen`;

/*!50001 DROP VIEW IF EXISTS `vw_control_resumen` */;
/*!50001 DROP TABLE IF EXISTS `vw_control_resumen` */;

/*!50001 CREATE TABLE  `vw_control_resumen`(
 `idregistro` bigint(20) ,
 `razonSocial` varchar(200) ,
 `nit` bigint(20) ,
 `gestion` int(11) ,
 `nombre_mes` varchar(20) ,
 `ventas` decimal(18,5) ,
 `compras` decimal(18,5) ,
 `iva` decimal(18,5) ,
 `it` decimal(18,5) ,
 `saldo_iva` decimal(18,5) ,
 `saldo_iue` decimal(18,5) ,
 `comision` decimal(18,5) ,
 `total` decimal(18,5) ,
 `estado` enum('borrador','enviado','aprobado','rechazado') ,
 `responsable` varchar(91) ,
 `created_at` timestamp 
)*/;

/*Table structure for table `vw_control_pendientes` */

DROP TABLE IF EXISTS `vw_control_pendientes`;

/*!50001 DROP VIEW IF EXISTS `vw_control_pendientes` */;
/*!50001 DROP TABLE IF EXISTS `vw_control_pendientes` */;

/*!50001 CREATE TABLE  `vw_control_pendientes`(
 `idregistro` bigint(20) ,
 `razonSocial` varchar(200) ,
 `nombre_mes` varchar(20) ,
 `gestion` int(11) ,
 `total` decimal(18,5) ,
 `estado` enum('borrador','enviado','aprobado','rechazado') ,
 `fecha_envio` datetime ,
 `dias_pendiente` int(8) 
)*/;

/*View structure for view vw_control_resumen */

/*!50001 DROP TABLE IF EXISTS `vw_control_resumen` */;
/*!50001 DROP VIEW IF EXISTS `vw_control_resumen` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`daniel`@`%` SQL SECURITY DEFINER VIEW `vw_control_resumen` AS select `r`.`idregistro` AS `idregistro`,`e`.`razonSocial` AS `razonSocial`,`e`.`nit` AS `nit`,`p`.`gestion` AS `gestion`,`p`.`nombre_mes` AS `nombre_mes`,`r`.`ventas` AS `ventas`,`r`.`compras` AS `compras`,`r`.`iva` AS `iva`,`r`.`it` AS `it`,`r`.`saldo_iva` AS `saldo_iva`,`r`.`saldo_iue` AS `saldo_iue`,`r`.`comision` AS `comision`,`r`.`total` AS `total`,`r`.`estado` AS `estado`,concat(`per`.`nombre`,' ',`per`.`paterno`) AS `responsable`,`r`.`created_at` AS `created_at` from (((`control_registros` `r` join `empresa` `e` on(`r`.`idempresa` = `e`.`idempresa`)) join `control_periodos` `p` on(`r`.`idperiodo` = `p`.`idperiodo`)) join `persona` `per` on(`r`.`idresponsable` = `per`.`idpersona`)) */;

/*View structure for view vw_control_pendientes */

/*!50001 DROP TABLE IF EXISTS `vw_control_pendientes` */;
/*!50001 DROP VIEW IF EXISTS `vw_control_pendientes` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`daniel`@`%` SQL SECURITY DEFINER VIEW `vw_control_pendientes` AS select `r`.`idregistro` AS `idregistro`,`e`.`razonSocial` AS `razonSocial`,`p`.`nombre_mes` AS `nombre_mes`,`p`.`gestion` AS `gestion`,`r`.`total` AS `total`,`r`.`estado` AS `estado`,`r`.`fecha_envio` AS `fecha_envio`,to_days(current_timestamp()) - to_days(`r`.`fecha_envio`) AS `dias_pendiente` from ((`control_registros` `r` join `empresa` `e` on(`r`.`idempresa` = `e`.`idempresa`)) join `control_periodos` `p` on(`r`.`idperiodo` = `p`.`idperiodo`)) where `r`.`estado` = 'enviado' order by `r`.`fecha_envio` */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

