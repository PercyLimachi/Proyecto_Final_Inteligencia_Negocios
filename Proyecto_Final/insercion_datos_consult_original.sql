USE `dyjdb`;
 
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

INSERT INTO `cruge_user` (`iduser`,`regdate`,`actdate`,`logondate`,`username`,`email`,`password`,`authkey`,`state`,`totalsessioncounter`,`currentsessioncounter`) VALUES
(9001,1750000001,1750000001,1750100001,'jperez','jperez@dyj.com','$2y$hash_demo_9001','authkey9001',1,5,1),
(9002,1750000002,1750000002,1750100002,'mrodriguez','mrodriguez@dyj.com','$2y$hash_demo_9002','authkey9002',1,3,0),
(9003,1750000003,1750000003,1750100003,'lgutierrez','lgutierrez@dyj.com','$2y$hash_demo_9003','authkey9003',1,7,1),
(9004,1750000004,1750000004,1750100004,'acondori','acondori@dyj.com','$2y$hash_demo_9004','authkey9004',1,2,0),
(9005,1750000005,1750000005,1750100005,'rquispe','rquispe@dyj.com','$2y$hash_demo_9005','authkey9005',1,4,1),
(9006,1750000006,1750000006,1750100006,'vflores','vflores@dyj.com','$2y$hash_demo_9006','authkey9006',1,1,0),
(9007,1750000007,1750000007,1750100007,'ecopa','ecopa@dyj.com','$2y$hash_demo_9007','authkey9007',1,6,1),
(9008,1750000008,1750000008,1750100008,'dmamani','dmamani@dyj.com','$2y$hash_demo_9008','authkey9008',1,0,0),
(9009,1750000009,1750000009,1750100009,'ssoto','ssoto@dyj.com','$2y$hash_demo_9009','authkey9009',1,2,1),
(9010,1750000010,1750000010,1750100010,'ftorrez','ftorrez@dyj.com','$2y$hash_demo_9010','authkey9010',1,3,0);
 
INSERT INTO `persona` (`idpersona`,`nombre`,`paterno`,`materno`,`ci`,`direccion`,`telefono`,`estado`,`user`) VALUES
(9001,'Juan','Perez','Lopez','9001001','Av. Arce 100','70009001',1,9001),
(9002,'Maria','Rodriguez','Vargas','9001002','Calle Comercio 200','70009002',1,9002),
(9003,'Luis','Gutierrez','Mamani','9001003','Av. 6 de Agosto 300','70009003',1,9003),
(9004,'Ana','Condori','Quispe','9001004','Calle Bolivar 400','70009004',1,9004),
(9005,'Roberto','Quispe','Choque','9001005','Av. Camacho 500','70009005',1,9005),
(9006,'Veronica','Flores','Sarmiento','9001006','Calle Sucre 600','70009006',1,9006),
(9007,'Edgar','Copa','Huanca','9001007','Av. Ballivian 700','70009007',1,9007),
(9008,'Daniela','Mamani','Rojas','9001008','Calle Ayacucho 800','70009008',1,9008),
(9009,'Sergio','Soto','Vaca','9001009','Av. Heroinas 900','70009009',1,9009),
(9010,'Fabiola','Torrez','Delgado','9001010','Calle Junin 1000','70009010',1,9010);
 
INSERT INTO `responsable` (`idresponsable`,`tipoResponsable`,`idPersona`) VALUES
(9001,'CONTADOR',9001),
(9002,'GERENTE',9002),
(9003,'CONTADOR',9003),
(9004,'AUXILIAR',9004),
(9005,'GERENTE',9005),
(9006,'CONTADOR',9006),
(9007,'AUXILIAR',9007),
(9008,'GERENTE',9008),
(9009,'CONTADOR',9009),
(9010,'AUXILIAR',9010);

INSERT INTO `empresa` (`idempresa`,`razonSocial`,`nit`,`num_empresa`,`ter_cliente`,`mesCierre`,`direccionFiscal`,`telefonoFiscal`,`idResponsable`,`actividad`,`usuario_OfV`,`pass_OfV`,`tarjeta_galileo`,`pin_galileo`,`database`,`comision`,`estado`,`obs`,`correoAsignado`) VALUES
(9001,'Comercial Andina SRL',10000001,1,1,'Diciembre','Av. Arce 100, La Paz',22000001,9001,'Comercio al por mayor','ofv9001','pass9001','TG9001','1111','dyjdb',150.000,1,'Cliente activo','contab9001@dyj.com'),
(9002,'Distribuidora El Sol SA',10000002,2,1,'Diciembre','Calle Comercio 200, El Alto',22000002,9002,'Distribucion','ofv9002','pass9002','TG9002','1112','dyjdb',200.000,1,'Cliente activo','contab9002@dyj.com'),
(9003,'Constructora Illimani Ltda',10000003,3,2,'Diciembre','Av. 6 de Agosto 300, La Paz',22000003,9003,'Construccion','ofv9003','pass9003','TG9003','1113','dyjdb',300.000,1,'Cliente activo','contab9003@dyj.com'),
(9004,'Transportes Bolivia SRL',10000004,4,1,'Diciembre','Calle Bolivar 400, Oruro',22000004,9004,'Transporte de carga','ofv9004','pass9004','TG9004','1114','dyjdb',180.000,1,'Cliente activo','contab9004@dyj.com'),
(9005,'Hotel Potosi SA',10000005,5,2,'Diciembre','Av. Camacho 500, Potosi',22000005,9005,'Hoteleria','ofv9005','pass9005','TG9005','1115','dyjdb',220.000,1,'Cliente activo','contab9005@dyj.com'),
(9006,'Ferreteria Central SRL',10000006,6,1,'Diciembre','Calle Sucre 600, Cochabamba',22000006,9006,'Venta de ferreteria','ofv9006','pass9006','TG9006','1116','dyjdb',160.000,1,'Cliente activo','contab9006@dyj.com'),
(9007,'Agropecuaria del Valle SA',10000007,7,2,'Diciembre','Av. Ballivian 700, Tarija',22000007,9007,'Agropecuaria','ofv9007','pass9007','TG9007','1117','dyjdb',190.000,1,'Cliente activo','contab9007@dyj.com'),
(9008,'Textiles Andinos SRL',10000008,8,1,'Diciembre','Calle Ayacucho 800, La Paz',22000008,9008,'Textiles','ofv9008','pass9008','TG9008','1118','dyjdb',170.000,1,'Cliente activo','contab9008@dyj.com'),
(9009,'Servicios Integrales SA',10000009,9,2,'Diciembre','Av. Heroinas 900, Cochabamba',22000009,9009,'Servicios generales','ofv9009','pass9009','TG9009','1119','dyjdb',210.000,1,'Cliente activo','contab9009@dyj.com'),
(9010,'Farmacia San Jose SRL',10000010,10,1,'Diciembre','Calle Junin 1000, Santa Cruz',22000010,9010,'Farmacia','ofv9010','pass9010','TG9010','1120','dyjdb',140.000,1,'Cliente activo','contab9010@dyj.com');
 
INSERT INTO `af_area` (`idarea`,`codigo`,`descripcion`,`direccion`,`idempresa`,`estado`) VALUES
(9001,'AR-01','Administracion','Oficina Central',9001,1),
(9002,'AR-02','Contabilidad','Oficina Central',9002,1),
(9003,'AR-03','Ventas','Sucursal Norte',9003,1),
(9004,'AR-04','Almacen','Deposito Sur',9004,1),
(9005,'AR-05','Recursos Humanos','Oficina Central',9005,1),
(9006,'AR-06','Sistemas','Oficina Central',9006,1),
(9007,'AR-07','Logistica','Sucursal Este',9007,1),
(9008,'AR-08','Produccion','Planta 1',9008,1),
(9009,'AR-09','Marketing','Oficina Central',9009,1),
(9010,'AR-10','Legal','Oficina Central',9010,1);
 
INSERT INTO `af_categoria` (`idcategoria`,`descripcion`,`estado`,`idempresa`) VALUES
(9001,'Ejecutivo',1,9001),(9002,'Profesional',1,9002),(9003,'Tecnico',1,9003),
(9004,'Administrativo',1,9004),(9005,'Operativo',1,9005),(9006,'Directivo',1,9006),
(9007,'Auxiliar',1,9007),(9008,'Supervisor',1,9008),(9009,'Especialista',1,9009),
(9010,'Practicante',1,9010);
 
INSERT INTO `af_laboral` (`idlaboral`,`laboral`,`estado`,`idempresa`) VALUES
(9001,'Planta',1,9001),(9002,'Contrato',1,9002),(9003,'Eventual',1,9003),
(9004,'Planta',1,9004),(9005,'Consultoria',1,9005),(9006,'Planta',1,9006),
(9007,'Contrato',1,9007),(9008,'Eventual',1,9008),(9009,'Planta',1,9009),
(9010,'Consultoria',1,9010);
 
INSERT INTO `af_nacionalidades` (`idnac`,`pais`,`padre`,`estado`,`idempresa`) VALUES
(9001,'Boliviana',NULL,1,9001),(9002,'Peruana',NULL,1,9002),(9003,'Argentina',NULL,1,9003),
(9004,'Chilena',NULL,1,9004),(9005,'Brasilera',NULL,1,9005),(9006,'Boliviana',NULL,1,9006),
(9007,'Colombiana',NULL,1,9007),(9008,'Boliviana',NULL,1,9008),(9009,'Paraguaya',NULL,1,9009),
(9010,'Boliviana',NULL,1,9010);
 
INSERT INTO `af_tipopago` (`idtipopago`,`descripcion`,`estado`,`idempresa`) VALUES
(9001,'Mensual',1,9001),(9002,'Quincenal',1,9002),(9003,'Semanal',1,9003),
(9004,'Mensual',1,9004),(9005,'Quincenal',1,9005),(9006,'Mensual',1,9006),
(9007,'Semanal',1,9007),(9008,'Mensual',1,9008),(9009,'Quincenal',1,9009),
(9010,'Mensual',1,9010);
 
INSERT INTO `af_unidad` (`idunidad`,`descripcion`,`estado`,`idempresa`) VALUES
(9001,'Unidad Central',1,9001),(9002,'Sucursal Norte',1,9002),(9003,'Sucursal Sur',1,9003),
(9004,'Deposito',1,9004),(9005,'Planta',1,9005),(9006,'Oficina Tecnica',1,9006),
(9007,'Sucursal Este',1,9007),(9008,'Sucursal Oeste',1,9008),(9009,'Central',1,9009),
(9010,'Sucursal Valle',1,9010);
 
INSERT INTO `af_estadofis` (`idestadofis`,`descripcion`,`estado`) VALUES
(9001,'Bueno',1),(9002,'Regular',1),(9003,'Malo',1),(9004,'Nuevo',1),
(9005,'De baja',1),(9006,'En reparacion',1),(9007,'Excelente',1),
(9008,'Obsoleto',1),(9009,'Perdido',1),(9010,'Prestado',1);
 
INSERT INTO `af_cuentas` (`idcuenta`,`codigo`,`decripcion`,`vidautil`,`pdep`,`estado`,`idempresa`) VALUES
(9001,'AC-01','Muebles y enseres',10,10,1,9001),
(9002,'AC-02','Equipo de computacion',4,25,1,9002),
(9003,'AC-03','Vehiculos',5,20,1,9003),
(9004,'AC-04','Maquinaria',8,12.5,1,9004),
(9005,'AC-05','Edificaciones',40,2.5,1,9005),
(9006,'AC-06','Herramientas',5,20,1,9006),
(9007,'AC-07','Equipo de oficina',10,10,1,9007),
(9008,'AC-08','Instalaciones',20,5,1,9008),
(9009,'AC-09','Equipo medico',8,12.5,1,9009),
(9010,'AC-10','Otros activos',10,10,1,9010);

INSERT INTO `af_cargo` (`idcargo`,`descripcion`,`nivel`,`catergoria`,`tipopago`,`monto`,`dependencia`,`estado`,`idempresa`) VALUES
(9001,'Gerente General',1,9001,9001,15000.00,NULL,1,9001),
(9002,'Contador',2,9002,9002,8000.00,9001,1,9002),
(9003,'Auxiliar Contable',3,9003,9003,4500.00,9002,1,9003),
(9004,'Jefe de Ventas',2,9004,9004,7500.00,9001,1,9004),
(9005,'Vendedor',3,9005,9005,3500.00,9004,1,9005),
(9006,'Jefe de Almacen',2,9006,9006,7000.00,9001,1,9006),
(9007,'Encargado de Almacen',3,9007,9007,4000.00,9006,1,9007),
(9008,'Jefe de RRHH',2,9008,9008,7200.00,9001,1,9008),
(9009,'Analista de Sistemas',3,9009,9009,6000.00,9001,1,9009),
(9010,'Practicante',4,9010,9010,1500.00,9003,1,9010);
 
INSERT INTO `af_personal` (`idpersonal`,`sexo`,`fechanac`,`nacionalidad`,`cargo`,`fechaingreso`,`area`,`relacionlab`,`estado`,`idempresa`) VALUES
(9001,1,'1985-03-10',9001,9001,'2015-01-05',9001,9001,1,9001),
(9002,0,'1990-07-22',9002,9002,'2017-04-10',9002,9002,1,9002),
(9003,1,'1995-11-02',9003,9003,'2019-06-01',9003,9003,1,9003),
(9004,1,'1988-02-14',9004,9004,'2016-09-15',9004,9004,1,9004),
(9005,0,'1992-05-30',9005,9005,'2020-01-20',9005,9005,1,9005),
(9006,1,'1983-12-01',9006,9006,'2014-03-11',9006,9006,1,9006),
(9007,0,'1996-08-18',9007,9007,'2021-02-08',9007,9007,1,9007),
(9008,1,'1987-06-25',9008,9008,'2018-05-19',9008,9008,1,9008),
(9009,1,'1993-09-09',9009,9009,'2019-11-03',9009,9009,1,9009),
(9010,0,'1999-01-27',9010,9010,'2023-07-01',9010,9010,1,9010);
 
INSERT INTO `af_ambientes` (`idarea`,`idpadre`,`codigo`,`ambiente`,`idempresa`,`estado`) VALUES
(9001,NULL,'AM-01','Gerencia',9001,1),
(9002,9001,'AM-02','Contabilidad',9002,1),
(9003,9001,'AM-03','Sala de Ventas',9003,1),
(9004,NULL,'AM-04','Almacen Principal',9004,1),
(9005,9004,'AM-05','Deposito Secundario',9005,1),
(9006,NULL,'AM-06','Recepcion',9006,1),
(9007,NULL,'AM-07','Sala de Sistemas',9007,1),
(9008,9006,'AM-08','Sala de Reuniones',9008,1),
(9009,NULL,'AM-09','Planta Produccion',9009,1),
(9010,9009,'AM-10','Control de Calidad',9010,1);
 
INSERT INTO `af_equipo` (`idequipo`,`codigo`,`descripcion`,`unidad`,`cantidad`,`fechaing`,`costoUni`,`estadofis`,`numserie`,`marca`,`modelo`,`idcuenta`,`estado`,`idempresa`) VALUES
(9001,'EQ-01','Laptop Dell',9001,1,'2022-01-10',6500.00,9001,'SN9001','Dell','Latitude 5420',9002,1,9001),
(9002,'EQ-02','Impresora HP',9002,1,'2021-06-15',1800.00,9002,'SN9002','HP','LaserJet Pro',9002,1,9002),
(9003,'EQ-03','Escritorio de oficina',9003,3,'2020-03-01',900.00,9001,'SN9003','Local','Estandar',9001,1,9003),
(9004,'EQ-04','Vehiculo Toyota Hilux',9004,1,'2019-09-01',180000.00,9001,'SN9004','Toyota','Hilux 2019',9003,1,9004),
(9005,'EQ-05','Silla ergonomica',9005,5,'2022-05-20',700.00,9004,'SN9005','Local','Confort',9001,1,9005),
(9006,'EQ-06','Servidor Dell PowerEdge',9006,1,'2021-11-11',35000.00,9007,'SN9006','Dell','PowerEdge R440',9002,1,9006),
(9007,'EQ-07','Montacargas',9007,1,'2018-04-04',95000.00,9002,'SN9007','Toyota','8FG25',9004,1,9007),
(9008,'EQ-08','Aire acondicionado',9008,2,'2020-08-08',4500.00,9001,'SN9008','LG','Split Inverter',9008,1,9008),
(9009,'EQ-09','Camara de seguridad',9009,4,'2023-02-02',1200.00,9004,'SN9009','Hikvision','DS-2CE',9010,1,9009),
(9010,'EQ-10','Proyector',9010,1,'2022-09-09',3200.00,9001,'SN9010','Epson','PowerLite',9007,1,9010);

INSERT INTO `af_activofijo` (`idaf`,`idpersonal`,`idequipo`,`cant`,`fechaAsig`,`idunidad`,`estado`,`baja`,`idempresa`) VALUES
(9001,9001,9001,1,'2022-01-12',9001,1,0,9001),
(9002,9002,9002,1,'2021-06-18',9002,1,0,9002),
(9003,9003,9003,1,'2020-03-05',9003,1,0,9003),
(9004,9004,9004,1,'2019-09-05',9004,1,0,9004),
(9005,9005,9005,1,'2022-05-22',9005,1,0,9005),
(9006,9006,9006,1,'2021-11-15',9006,1,0,9006),
(9007,9007,9007,1,'2018-04-06',9007,1,0,9007),
(9008,9008,9008,1,'2020-08-10',9008,1,0,9008),
(9009,9009,9009,1,'2023-02-04',9009,1,0,9009),
(9010,9010,9010,1,'2022-09-11',9010,1,0,9010);
 
INSERT INTO `area` (`idarea`,`idempresa`,`cod`,`nombreArea`,`responsable`,`descripcion`) VALUES
(9001,9001,'A01','Administracion','Juan Perez','Area administrativa'),
(9002,9002,'A02','Ventas','Maria Rodriguez','Area comercial'),
(9003,9003,'A03','Obras','Luis Gutierrez','Area de construccion'),
(9004,9004,'A04','Flota','Ana Condori','Area de transporte'),
(9005,9005,'A05','Recepcion','Roberto Quispe','Area de hoteleria'),
(9006,9006,'A06','Almacen','Veronica Flores','Area de ferreteria'),
(9007,9007,'A07','Campo','Edgar Copa','Area agropecuaria'),
(9008,9008,'A08','Textil','Daniela Mamani','Area de produccion textil'),
(9009,9009,'A09','Servicios','Sergio Soto','Area de servicios'),
(9010,9010,'A10','Farmacia','Fabiola Torrez','Area de venta farmaceutica');
 
INSERT INTO `areaact` (`idareaAct`,`codArea`,`descripcion`) VALUES
(9001,'AA-01','Actividad comercial mayorista'),
(9002,'AA-02','Actividad de distribucion'),
(9003,'AA-03','Actividad de construccion'),
(9004,'AA-04','Actividad de transporte de carga'),
(9005,'AA-05','Actividad hotelera'),
(9006,'AA-06','Actividad de ferreteria'),
(9007,'AA-07','Actividad agropecuaria'),
(9008,'AA-08','Actividad textil'),
(9009,'AA-09','Actividad de servicios generales'),
(9010,'AA-10','Actividad farmaceutica');
 
INSERT INTO `areainter` (`idarea_inter`,`nombre`,`cod`,`iduser`) VALUES
(9001,'Recepcion de documentos','AI-01',9001),
(9002,'Contabilidad','AI-02',9002),
(9003,'Gerencia','AI-03',9003),
(9004,'Archivo','AI-04',9004),
(9005,'Impuestos Nacionales','AI-05',9005),
(9006,'Legal','AI-06',9006),
(9007,'Sistemas','AI-07',9007),
(9008,'RRHH','AI-08',9008),
(9009,'Auditoria','AI-09',9009),
(9010,'Ventanilla Unica','AI-10',9010);
 
INSERT INTO `proceso` (`idproceso`,`nombreProceso`,`descripcion`) VALUES
(9001,'Recepcion','Recepcion de documento'),
(9002,'Revision','Revision contable'),
(9003,'Aprobacion','Aprobacion gerencial'),
(9004,'Archivo','Archivo final'),
(9005,'Devolucion','Devolucion por observaciones'),
(9006,'Envio Impuestos','Envio a Impuestos Nacionales'),
(9007,'Rechazo','Rechazo de documento'),
(9008,'Reproceso','Reproceso de documento'),
(9009,'Cierre','Cierre de gestion'),
(9010,'Notificacion','Notificacion al responsable');
 
INSERT INTO `origen` (`idorigen`,`tipo`,`idpersona`) VALUES
(9002,'A',9001),(9003,'B',9002),(9004,'A',9003),(9005,'C',9004),
(9006,'B',9005),(9007,'A',9006),(9008,'C',9007),(9009,'B',9008),
(9010,'A',9009),(9011,'C',9010);
 
INSERT INTO `documento` (`iddocumento`,`idempresa`,`idresponsable`,`nombre`,`descripcion`,`idbitacora`,`tipo`,`ruta`,`formato`,`estado`) VALUES
(9001,9001,9001,'Factura de compra 001','Documento respaldo compra',9001,'Factura','/docs/9001.pdf','d',1),
(9002,9002,9002,'Nota fiscal 002','Documento respaldo venta',9002,'NotaFiscal','/docs/9002.pdf','d',1),
(9003,9003,9003,'Contrato de obra 003','Documento contractual',9003,'Contrato','/docs/9003.pdf','d',1),
(9004,9004,9004,'Poliza de seguro 004','Documento de seguro',9004,'Poliza','/docs/9004.pdf','d',1),
(9005,9005,9005,'Estado financiero 005','Documento contable',9005,'Estado','/docs/9005.pdf','d',1),
(9006,9006,9006,'Kardex de inventario 006','Documento de inventario',9006,'Kardex','/docs/9006.pdf','d',1),
(9007,9007,9007,'Planilla de sueldos 007','Documento de RRHH',9007,'Planilla','/docs/9007.pdf','d',1),
(9008,9008,9008,'Balance general 008','Documento financiero',9008,'Balance','/docs/9008.pdf','d',1),
(9009,9009,9009,'Acta de directorio 009','Documento legal',9009,'Acta','/docs/9009.pdf','d',1),
(9010,9010,9010,'Certificado tributario 010','Documento tributario',9010,'Certificado','/docs/9010.pdf','d',1);
 
INSERT INTO `bitacora` (`idbitacora`,`idresTemp`,`idresponsable`,`iddocumento`,`idarea`,`idresponsableAnterior`,`idproceso`,`fechaRecepcion`,`fechaAceptar`,`estado`,`confirmacion`,`idempresa`) VALUES
(9001,9002,9001,9001,9001,NULL,9001,'2026-01-05 08:00:00','2026-01-05 09:00:00',1,1,9001),
(9002,9003,9002,9002,9002,9001,9002,'2026-01-06 08:00:00','2026-01-06 09:00:00',1,1,9002),
(9003,9004,9003,9003,9003,9002,9003,'2026-01-07 08:00:00','2026-01-07 09:00:00',1,1,9003),
(9004,9005,9004,9004,9004,9003,9004,'2026-01-08 08:00:00',NULL,1,0,9004),
(9005,9006,9005,9005,9005,9004,9005,'2026-01-09 08:00:00',NULL,1,0,9005),
(9006,9007,9006,9006,9006,9005,9006,'2026-01-10 08:00:00','2026-01-10 10:00:00',1,1,9006),
(9007,9008,9007,9007,9007,9006,9007,'2026-01-11 08:00:00',NULL,1,0,9007),
(9008,9009,9008,9008,9008,9007,9008,'2026-01-12 08:00:00','2026-01-12 09:30:00',1,1,9008),
(9009,9010,9009,9009,9009,9008,9009,'2026-01-13 08:00:00','2026-01-13 09:30:00',1,1,9009),
(9010,9011,9010,9010,9010,9009,9010,'2026-01-14 08:00:00',NULL,1,0,9010);
 
INSERT INTO `detalledocumento` (`iddet`,`iddocumento`,`idbitacora`,`estado`,`fechaaceptar`) VALUES
(9001,9001,9001,1,'2026-01-05'),(9002,9002,9002,1,'2026-01-06'),
(9003,9003,9003,1,'2026-01-07'),(9004,9004,9004,1,NULL),
(9005,9005,9005,1,NULL),(9006,9006,9006,1,'2026-01-10'),
(9007,9007,9007,1,NULL),(9008,9008,9008,1,'2026-01-12'),
(9009,9009,9009,1,'2026-01-13'),(9010,9010,9010,1,NULL);
 
INSERT INTO `chat` (`id`,`name`,`idempresa`) VALUES
('chat9001','Soporte Comercial Andina',9001),
('chat9002','Soporte Distribuidora El Sol',9002),
('chat9003','Soporte Constructora Illimani',9003),
('chat9004','Soporte Transportes Bolivia',9004),
('chat9005','Soporte Hotel Potosi',9005),
('chat9006','Soporte Ferreteria Central',9006),
('chat9007','Soporte Agropecuaria del Valle',9007),
('chat9008','Soporte Textiles Andinos',9008),
('chat9009','Soporte Servicios Integrales',9009),
('chat9010','Soporte Farmacia San Jose',9010);

INSERT INTO `message` (`id`,`remoteId`,`from`,`to`,`body`,`fromMe`,`createdAt`,`seen`,`chatId`,`priority`) VALUES
('msg9001','r9001','59170000001','59170009001','Buenos dias, tengo una consulta sobre mi IVA',0,'2026-01-05 09:00:00',1,'chat9001','normal'),
('msg9002','r9002','59170009002','59170000002','Su tramite fue recibido',1,'2026-01-06 09:05:00',1,'chat9002','normal'),
('msg9003','r9003','59170000003','59170009003','Necesito el balance de este mes',0,'2026-01-07 10:00:00',0,'chat9003','high'),
('msg9004','r9004','59170000004','59170009004','Consulta sobre planilla de sueldos',0,'2026-01-08 11:00:00',0,'chat9004','normal'),
('msg9005','r9005','59170009005','59170000005','Documento enviado correctamente',1,'2026-01-09 12:00:00',1,'chat9005','low'),
('msg9006','r9006','59170000006','59170009006','Cuando cierra el periodo fiscal?',0,'2026-01-10 08:30:00',1,'chat9006','normal'),
('msg9007','r9007','59170009007','59170000007','Su pago fue registrado',1,'2026-01-11 08:45:00',1,'chat9007','normal'),
('msg9008','r9008','59170000008','59170009008','Requiero factura de venta',0,'2026-01-12 09:15:00',0,'chat9008','high'),
('msg9009','r9009','59170009009','59170000009','Adjunto acta de directorio',1,'2026-01-13 09:20:00',1,'chat9009','normal'),
('msg9010','r9010','59170000010','59170009010','Gracias por la informacion',0,'2026-01-14 10:00:00',1,'chat9010','low');
 
INSERT INTO `cobalance_estado` (`idregistro`,`idempresa`,`anio`,`estado`,`idresponsable`) VALUES
(9001,9001,2026,'PENDIENTE',9001),(9002,9002,2026,'EN PROCESO',9002),
(9003,9003,2026,'APROBADO',9003),(9004,9004,2026,'PENDIENTE',9004),
(9005,9005,2026,'APROBADO',9005),(9006,9006,2026,'RECHAZADO',9006),
(9007,9007,2026,'EN PROCESO',9007),(9008,9008,2026,'APROBADO',9008),
(9009,9009,2026,'PENDIENTE',9009),(9010,9010,2026,'APROBADO',9010);
 
INSERT INTO `cobalance_grupo` (`idgrupo`,`digito`,`anio`,`iduser_cabeza`) VALUES
(9001,1,2026,9001),(9002,2,2026,9002),(9003,3,2026,9003),(9004,4,2026,9004),
(9005,5,2026,9005),(9006,6,2026,9006),(9007,7,2026,9007),(9008,8,2026,9008),
(9009,9,2026,9009),(9010,0,2026,9010);
 
INSERT INTO `cuenta` (`idcuenta`,`nombre`,`cod`,`pertenece`,`estado`,`nivel`,`tipo`) VALUES
(9001,'Caja','1101',NULL,1,1,'A'),
(9002,'Bancos','1102',NULL,1,1,'A'),
(9003,'Cuentas por cobrar','1201',NULL,1,1,'A'),
(9004,'Inventarios','1301',NULL,1,1,'A'),
(9005,'Activo Fijo','1401',NULL,1,1,'A'),
(9006,'Cuentas por pagar','2101',NULL,1,1,'P'),
(9007,'Impuestos por pagar','2102',NULL,1,1,'P'),
(9008,'Capital','3101',NULL,1,1,'P'),
(9009,'Ventas','4101',NULL,1,1,'I'),
(9010,'Gastos operativos','5101',NULL,1,1,'G');

INSERT INTO `tipofactura` (`idtipo`,`nombre`,`abr`,`estado`,`cat`,`valor`) VALUES
(9001,'Factura','FAC',1,1,'1'),
(9002,'Nota de Credito-Debito','NCD',1,1,'2'),
(9003,'Factura Electronica','FEL',1,1,'3'),
(9004,'Recibo de Alquiler','RAL',1,2,'4'),
(9005,'Factura de Exportacion','FEX',1,1,'5'),
(9006,'Factura Comercial','FCO',1,1,'6'),
(9007,'Nota Fiscal','NFI',1,1,'7'),
(9008,'Factura Contingencia','FCG',1,1,'8'),
(9009,'Factura Compra Menor','FCM',1,3,'9'),
(9010,'Recibo Simple','RSI',1,3,'10');
 
INSERT INTO `puntoventa` (`idPuntoVenta`,`idEmpresa`,`num_sucursall`,`direccion_suc`,`nombre`) VALUES
(9001,9001,1,'Av. Arce 100','Sucursal 1'),
(9002,9002,1,'Calle Comercio 200','Sucursal 1'),
(9003,9003,1,'Av. 6 de Agosto 300','Sucursal 1'),
(9004,9004,1,'Calle Bolivar 400','Sucursal 1'),
(9005,9005,1,'Av. Camacho 500','Sucursal 1'),
(9006,9006,1,'Calle Sucre 600','Sucursal 1'),
(9007,9007,1,'Av. Ballivian 700','Sucursal 1'),
(9008,9008,1,'Calle Ayacucho 800','Sucursal 1'),
(9009,9009,1,'Av. Heroinas 900','Sucursal 1'),
(9010,9010,1,'Calle Junin 1000','Sucursal 1');
 
INSERT INTO `servicios` (`idservicio`,`nombre`,`precio`,`descripcion`) VALUES
(9001,'Elaboracion de balance',1500.000,'Balance de gestion anual'),
(9002,'Tramite RUAT',200.000,'Tramite de vehiculos'),
(9003,'Asesoria tributaria',800.000,'Consultoria mensual'),
(9004,'Dosificacion de facturas',150.000,'Tramite ante Impuestos'),
(9005,'Constitucion de empresa',3500.000,'Tramite legal'),
(9006,'Auditoria externa',5000.000,'Servicio anual'),
(9007,'Planilla de sueldos',600.000,'Elaboracion mensual'),
(9008,'Renovacion de matricula',350.000,'Tramite FUNDEMPRESA'),
(9009,'Certificacion NIT',100.000,'Tramite Impuestos Nacionales'),
(9010,'Cierre de gestion',2000.000,'Cierre contable anual');
 
INSERT INTO `otrosservicios` (`idotro`,`idservicio`,`fecha`,`precio`,`mes`,`idempresa`,`ano`,`estado`,`idresponsable`) VALUES
(9001,9001,'2026-01-15',1500.000,1,9001,2026,1,9001),
(9002,9002,'2026-02-15',200.000,2,9002,2026,1,9002),
(9003,9003,'2026-03-15',800.000,3,9003,2026,1,9003),
(9004,9004,'2026-04-15',150.000,4,9004,2026,1,9004),
(9005,9005,'2026-05-15',3500.000,5,9005,2026,1,9005),
(9006,9006,'2026-06-15',5000.000,6,9006,2026,1,9006),
(9007,9007,'2026-07-15',600.000,7,9007,2026,1,9007),
(9008,9008,'2026-08-15',350.000,8,9008,2026,1,9008),
(9009,9009,'2026-09-15',100.000,9,9009,2026,1,9009),
(9010,9010,'2026-10-15',2000.000,10,9010,2026,1,9010);
 
INSERT INTO `control_periodos` (`idperiodo`,`gestion`,`mes`,`nombre_mes`,`fecha_inicio`,`fecha_fin`,`estado`) VALUES
(9001,2026,1,'Enero','2026-01-01','2026-01-31','cerrado'),
(9002,2026,2,'Febrero','2026-02-01','2026-02-28','cerrado'),
(9003,2026,3,'Marzo','2026-03-01','2026-03-31','cerrado'),
(9004,2026,4,'Abril','2026-04-01','2026-04-30','cerrado'),
(9005,2026,5,'Mayo','2026-05-01','2026-05-31','cerrado'),
(9006,2026,6,'Junio','2026-06-01','2026-06-30','cerrado'),
(9007,2026,7,'Julio','2026-07-01','2026-07-31','proceso'),
(9008,2026,8,'Agosto','2026-08-01','2026-08-31','abierto'),
(9009,2026,9,'Septiembre','2026-09-01','2026-09-30','abierto'),
(9010,2026,10,'Octubre','2026-10-01','2026-10-31','abierto');
 
INSERT INTO `control_registros` (`idregistro`,`idempresa`,`idperiodo`,`idresponsable`,`ventas`,`compras`,`iva`,`it`,`saldo_iva`,`saldo_iue`,`comision`,`total`,`observaciones`,`estado`,`fecha_envio`,`fecha_aprobacion`,`created_by`,`updated_by`) VALUES
(9001,9001,9001,9001,50000.00000,30000.00000,2600.00000,1500.00000,500.00000,0.00000,150.00000,0,'Sin observaciones','aprobado','2026-02-01 10:00:00','2026-02-02 10:00:00',9001,9001),
(9002,9002,9002,9002,60000.00000,35000.00000,3250.00000,1800.00000,600.00000,0.00000,200.00000,0,'Sin observaciones','aprobado','2026-03-01 10:00:00','2026-03-02 10:00:00',9002,9002),
(9003,9003,9003,9003,80000.00000,45000.00000,4550.00000,2400.00000,0.00000,300.00000,300.00000,0,'Pendiente revision','enviado','2026-04-01 10:00:00',NULL,9003,9003),
(9004,9004,9004,9004,40000.00000,25000.00000,1950.00000,1200.00000,0.00000,0.00000,180.00000,0,'Sin observaciones','aprobado','2026-05-01 10:00:00','2026-05-02 10:00:00',9004,9004),
(9005,9005,9005,9005,70000.00000,40000.00000,3900.00000,2100.00000,200.00000,0.00000,220.00000,0,'Sin observaciones','borrador',NULL,NULL,9005,9005),
(9006,9006,9006,9006,55000.00000,32000.00000,2990.00000,1650.00000,0.00000,100.00000,160.00000,0,'Sin observaciones','enviado','2026-07-01 10:00:00',NULL,9006,9006),
(9007,9007,9007,9007,45000.00000,28000.00000,2210.00000,1350.00000,0.00000,0.00000,190.00000,0,'Sin observaciones','borrador',NULL,NULL,9007,9007),
(9008,9008,9008,9008,65000.00000,38000.00000,3510.00000,1950.00000,300.00000,0.00000,170.00000,0,'Sin observaciones','rechazado','2026-09-01 10:00:00',NULL,9008,9008),
(9009,9009,9009,9009,75000.00000,42000.00000,4290.00000,2250.00000,0.00000,150.00000,210.00000,0,'Sin observaciones','enviado','2026-10-01 10:00:00',NULL,9009,9009),
(9010,9010,9010,9010,35000.00000,20000.00000,1950.00000,1050.00000,0.00000,0.00000,140.00000,0,'Sin observaciones','borrador',NULL,NULL,9010,9010);
 
INSERT INTO `control_aprobaciones` (`idaprobacion`,`idregistro`,`idaprobador`,`accion`,`comentario`,`nivel_aprobacion`) VALUES
(9001,9001,9002,'enviado','Enviado a revision',1),
(9002,9001,9003,'aprobado','Todo correcto',2),
(9003,9002,9004,'enviado','Enviado a revision',1),
(9004,9002,9005,'aprobado','Aprobado sin observaciones',2),
(9005,9003,9006,'enviado','Enviado a revision',1),
(9006,9003,9007,'solicitado_cambio','Revisar saldo IUE',2),
(9007,9006,9008,'enviado','Enviado a revision',1),
(9008,9008,9009,'rechazado','Faltan respaldos',2),
(9009,9009,9010,'enviado','Enviado a revision',1),
(9010,9004,9001,'aprobado','Aprobado',2);
 
INSERT INTO `control_archivos` (`idarchivo`,`idregistro`,`nombre_archivo`,`ruta_archivo`,`tipo_mime`,`tamano_bytes`,`tipo_documento`,`descripcion`,`subido_por`) VALUES
(9001,9001,'factura_9001.pdf','/archivos/9001.pdf','application/pdf',204800,'factura','Factura de respaldo',9001),
(9002,9002,'comprobante_9002.pdf','/archivos/9002.pdf','application/pdf',150000,'comprobante','Comprobante de pago',9002),
(9003,9003,'reporte_9003.xlsx','/archivos/9003.xlsx','application/vnd.ms-excel',95000,'reporte','Reporte mensual',9003),
(9004,9004,'otro_9004.docx','/archivos/9004.docx','application/msword',80000,'otro','Documento anexo',9004),
(9005,9005,'factura_9005.pdf','/archivos/9005.pdf','application/pdf',210000,'factura','Factura de respaldo',9005),
(9006,9006,'comprobante_9006.pdf','/archivos/9006.pdf','application/pdf',160000,'comprobante','Comprobante de pago',9006),
(9007,9007,'reporte_9007.xlsx','/archivos/9007.xlsx','application/vnd.ms-excel',99000,'reporte','Reporte mensual',9007),
(9008,9008,'otro_9008.docx','/archivos/9008.docx','application/msword',85000,'otro','Documento anexo',9008),
(9009,9009,'factura_9009.pdf','/archivos/9009.pdf','application/pdf',220000,'factura','Factura de respaldo',9009),
(9010,9010,'comprobante_9010.pdf','/archivos/9010.pdf','application/pdf',175000,'comprobante','Comprobante de pago',9010);

INSERT INTO `control_auditoria` (`idauditoria`,`tabla`,`id_registro`,`accion`,`datos_anteriores`,`datos_nuevos`,`idusuario`,`ip_address`,`user_agent`) VALUES
(9001,'control_registros',9001,'create',NULL,'{"estado":"borrador"}',9001,'192.168.1.10','Mozilla/5.0'),
(9002,'control_registros',9001,'update','{"estado":"borrador"}','{"estado":"enviado"}',9001,'192.168.1.10','Mozilla/5.0'),
(9003,'control_registros',9002,'create',NULL,'{"estado":"borrador"}',9002,'192.168.1.11','Mozilla/5.0'),
(9004,'control_registros',9003,'update','{"estado":"borrador"}','{"estado":"enviado"}',9003,'192.168.1.12','Mozilla/5.0'),
(9005,'control_registros',9004,'create',NULL,'{"estado":"borrador"}',9004,'192.168.1.13','Mozilla/5.0'),
(9006,'control_registros',9006,'update','{"estado":"borrador"}','{"estado":"enviado"}',9006,'192.168.1.14','Mozilla/5.0'),
(9007,'control_registros',9008,'delete','{"estado":"enviado"}',NULL,9008,'192.168.1.15','Mozilla/5.0'),
(9008,'control_registros',9009,'create',NULL,'{"estado":"borrador"}',9009,'192.168.1.16','Mozilla/5.0'),
(9009,'control_registros',9010,'create',NULL,'{"estado":"borrador"}',9010,'192.168.1.17','Mozilla/5.0'),
(9010,'control_registros',9005,'update','{"estado":"borrador"}','{"estado":"borrador"}',9005,'192.168.1.18','Mozilla/5.0');

INSERT INTO `control_detalles` (`iddetalle`,`idregistro`,`concepto`,`categoria`,`monto`,`fecha_operacion`,`referencia`) VALUES
(9001,9001,'Venta al contado','venta',5000.00000,'2026-01-15','FAC-1001'),
(9002,9002,'Compra de mercaderia','compra',3200.00000,'2026-02-10','FAC-2002'),
(9003,9003,'Pago de IVA','impuesto',4550.00000,'2026-03-20','DEC-3003'),
(9004,9004,'Comision por servicio','comision',180.00000,'2026-04-05','COM-4004'),
(9005,9005,'Venta a credito','venta',7000.00000,'2026-05-12','FAC-5005'),
(9006,9006,'Compra de insumos','compra',2900.00000,'2026-06-18','FAC-6006'),
(9007,9007,'Pago de IT','impuesto',1350.00000,'2026-07-22','DEC-7007'),
(9008,9008,'Otro concepto','otro',500.00000,'2026-08-01','OTR-8008'),
(9009,9009,'Venta exportacion','venta',9000.00000,'2026-09-09','FAC-9009'),
(9010,9010,'Compra de activos','compra',6000.00000,'2026-10-03','FAC-1010');
 
INSERT INTO `control_notificaciones` (`idnotificacion`,`iddestinatario`,`tipo`,`titulo`,`mensaje`,`enlace`,`leido`,`idregistro`) VALUES
(9001,9001,'info','Registro enviado','Su registro de enero fue enviado','/registros/9001',1,9001),
(9002,9002,'success','Registro aprobado','Su registro fue aprobado','/registros/9001',1,9001),
(9003,9003,'warning','Revision pendiente','Su registro requiere revision','/registros/9003',0,9003),
(9004,9004,'info','Nuevo periodo','Se abrio el periodo de abril','/periodos/9004',1,9004),
(9005,9005,'error','Registro rechazado','Su registro fue rechazado','/registros/9008',0,9008),
(9006,9006,'info','Recordatorio','Recuerde enviar su registro','/registros/9006',0,9006),
(9007,9007,'success','Pago registrado','Se registro su pago','/pagos/9007',1,NULL),
(9008,9008,'warning','Faltan archivos','Adjunte los archivos faltantes','/registros/9008',0,9008),
(9009,9009,'info','Registro enviado','Su registro de septiembre fue enviado','/registros/9009',0,9009),
(9010,9010,'info','Bienvenida','Bienvenido al sistema de control fiscal',NULL,1,NULL);
 
INSERT INTO `bancarizacion_registro` (`idregistro`,`idempresa`,`mes`,`anio`,`tipo`,`nit`,`razon_social`,`num_factura`,`fecha`,`importe`,`acumulado`,`estado_bancarizacion`,`observaciones`) VALUES
(9001,9001,1,2026,'venta','20000001','Cliente A','1001','2026-01-10',5000.00,5000.00,'PENDIENTE',NULL),
(9002,9002,2,2026,'compra','20000002','Proveedor B','2002','2026-02-11',3200.00,3200.00,'BANCARIZADO',NULL),
(9003,9003,3,2026,'venta','20000003','Cliente C','1003','2026-03-12',4550.00,4550.00,'PENDIENTE',NULL),
(9004,9004,4,2026,'compra','20000004','Proveedor D','2004','2026-04-13',1950.00,1950.00,'BANCARIZADO',NULL),
(9005,9005,5,2026,'venta','20000005','Cliente E','1005','2026-05-14',3900.00,3900.00,'PENDIENTE',NULL),
(9006,9006,6,2026,'compra','20000006','Proveedor F','2006','2026-06-15',2990.00,2990.00,'BANCARIZADO',NULL),
(9007,9007,7,2026,'venta','20000007','Cliente G','1007','2026-07-16',2210.00,2210.00,'PENDIENTE',NULL),
(9008,9008,8,2026,'compra','20000008','Proveedor H','2008','2026-08-17',3510.00,3510.00,'BANCARIZADO',NULL),
(9009,9009,9,2026,'venta','20000009','Cliente I','1009','2026-09-18',4290.00,4290.00,'PENDIENTE',NULL),
(9010,9010,10,2026,'compra','20000010','Proveedor J','2010','2026-10-19',1950.00,1950.00,'BANCARIZADO',NULL);

INSERT INTO `nit` (`id`,`nit`,`razonsocial`,`estado`,`responsable`,`ci`,`idpersona`,`numaut`) VALUES
(900001,'30000001','Cliente Alfa SRL',1,9001,'9001001',9001,'AUT001'),
(900002,'30000002','Cliente Beta SA',1,9002,'9001002',9002,'AUT002'),
(900003,'30000003','Cliente Gama Ltda',1,9003,'9001003',9003,'AUT003'),
(900004,'30000004','Cliente Delta SRL',1,9004,'9001004',9004,'AUT004'),
(900005,'30000005','Cliente Epsilon SA',1,9005,'9001005',9005,'AUT005'),
(900006,'30000006','Cliente Zeta SRL',1,9006,'9001006',9006,'AUT006'),
(900007,'30000007','Cliente Eta SA',1,9007,'9001007',9007,'AUT007'),
(900008,'30000008','Cliente Theta SRL',1,9008,'9001008',9008,'AUT008'),
(900009,'30000009','Cliente Iota SA',1,9009,'9001009',9009,'AUT009'),
(900010,'30000010','Cliente Kappa SRL',1,9010,'9001010',9010,'AUT010');

INSERT INTO `nit_temp` (`id`,`nit`,`razonsocial`,`estado`,`responsable`,`ci`,`idpersona`,`numaut`) VALUES
(900001,'30000011','Cliente Temp A',1,9001,'9001011',9001,'AUTT01'),
(900002,'30000012','Cliente Temp B',1,9002,'9001012',9002,'AUTT02'),
(900003,'30000013','Cliente Temp C',1,9003,'9001013',9003,'AUTT03'),
(900004,'30000014','Cliente Temp D',1,9004,'9001014',9004,'AUTT04'),
(900005,'30000015','Cliente Temp E',1,9005,'9001015',9005,'AUTT05'),
(900006,'30000016','Cliente Temp F',1,9006,'9001016',9006,'AUTT06'),
(900007,'30000017','Cliente Temp G',1,9007,'9001017',9007,'AUTT07'),
(900008,'30000018','Cliente Temp H',1,9008,'9001018',9008,'AUTT08'),
(900009,'30000019','Cliente Temp I',1,9009,'9001019',9009,'AUTT09'),
(900010,'30000020','Cliente Temp J',1,9010,'9001020',9010,'AUTT10');

INSERT INTO `compra` (`idcompra`,`idPuntoVenta`,`nitProv`,`razonSocialProv`,`numfact`,`fechaProv`,`totalFact`,`totalIce`,`importexecto`,`importeNeto`,`creditoFiscal`,`codigoControl`,`Mes`,`ano`,`idrubro`,`tipo`,`responsable`,`estado`,`idcuenta`,`polizaImp`,`numAut`,`especificacion`,`num_dui`,`tipocompra`,`idnit`,`descuentos`) VALUES
(9001,9001,40000001,'Proveedor Uno SRL',1001,'2026-01-05',3200.00,0.00,0.00,3200.00,416.00,'AB12CD34EF','Enero',2026,1,9001,9001,1,9006,0,4000000001,1,'0',9001,900001,0.00),
(9002,9002,40000002,'Proveedor Dos SA',1002,'2026-02-06',2800.00,0.00,0.00,2800.00,364.00,'AB12CD35EF','Febrero',2026,1,9002,9002,1,9006,0,4000000002,1,'0',9002,900002,0.00),
(9003,9003,40000003,'Proveedor Tres Ltda',1003,'2026-03-07',4500.00,0.00,0.00,4500.00,585.00,'AB12CD36EF','Marzo',2026,1,9003,9003,1,9006,0,4000000003,1,'0',9003,900003,0.00),
(9004,9004,40000004,'Proveedor Cuatro SRL',1004,'2026-04-08',1900.00,0.00,0.00,1900.00,247.00,'AB12CD37EF','Abril',2026,1,9004,9004,1,9006,0,4000000004,1,'0',9004,900004,0.00),
(9005,9005,40000005,'Proveedor Cinco SA',1005,'2026-05-09',3900.00,0.00,0.00,3900.00,507.00,'AB12CD38EF','Mayo',2026,1,9005,9005,1,9006,0,4000000005,1,'0',9005,900005,0.00),
(9006,9006,40000006,'Proveedor Seis SRL',1006,'2026-06-10',2990.00,0.00,0.00,2990.00,388.70,'AB12CD39EF','Junio',2026,1,9006,9006,1,9006,0,4000000006,1,'0',9006,900006,0.00),
(9007,9007,40000007,'Proveedor Siete SA',1007,'2026-07-11',2210.00,0.00,0.00,2210.00,287.30,'AB12CD40EF','Julio',2026,1,9007,9007,1,9006,0,4000000007,1,'0',9007,900007,0.00),
(9008,9008,40000008,'Proveedor Ocho SRL',1008,'2026-08-12',3510.00,0.00,0.00,3510.00,456.30,'AB12CD41EF','Agosto',2026,1,9008,9008,1,9006,0,4000000008,1,'0',9008,900008,0.00),
(9009,9009,40000009,'Proveedor Nueve SA',1009,'2026-09-13',4290.00,0.00,0.00,4290.00,557.70,'AB12CD42EF','Septiembre',2026,1,9009,9009,1,9006,0,4000000009,1,'0',9009,900009,0.00),
(9010,9010,40000010,'Proveedor Diez SRL',1010,'2026-10-14',1950.00,0.00,0.00,1950.00,253.50,'AB12CD43EF','Octubre',2026,1,9010,9010,1,9006,0,4000000010,1,'0',9010,900010,0.00);
 
INSERT INTO `compradebito` (`idcompra`,`idPuntoVenta`,`especificacion`,`num`,`fechadebito`,`numdebito`,`numAutdebito`,`estadotipo`,`nitProv`,`razonSocialProv`,`importetotaldebito`,`creditoFiscal`,`codigoControl`,`fechafact`,`numfact`,`numAutfact`,`importetotalfact`,`Mes`,`ano`,`responsable`,`estado`,`idcuenta`) VALUES
(9001,9001,1,1,'2026-01-20',5001,4000000101,1,40000001,'Proveedor Uno SRL',500.00,65.00,'DB12CD34EF','2026-01-05',1001,'4000000001',3200.00,'Enero',2026,9001,1,9006),
(9002,9002,1,2,'2026-02-20',5002,4000000102,1,40000002,'Proveedor Dos SA',400.00,52.00,'DB12CD35EF','2026-02-06',1002,'4000000002',2800.00,'Febrero',2026,9002,1,9006),
(9003,9003,1,3,'2026-03-20',5003,4000000103,1,40000003,'Proveedor Tres Ltda',600.00,78.00,'DB12CD36EF','2026-03-07',1003,'4000000003',4500.00,'Marzo',2026,9003,1,9006),
(9004,9004,1,4,'2026-04-20',5004,4000000104,1,40000004,'Proveedor Cuatro SRL',300.00,39.00,'DB12CD37EF','2026-04-08',1004,'4000000004',1900.00,'Abril',2026,9004,1,9006),
(9005,9005,1,5,'2026-05-20',5005,4000000105,1,40000005,'Proveedor Cinco SA',450.00,58.50,'DB12CD38EF','2026-05-09',1005,'4000000005',3900.00,'Mayo',2026,9005,1,9006),
(9006,9006,1,6,'2026-06-20',5006,4000000106,1,40000006,'Proveedor Seis SRL',350.00,45.50,'DB12CD39EF','2026-06-10',1006,'4000000006',2990.00,'Junio',2026,9006,1,9006),
(9007,9007,1,7,'2026-07-20',5007,4000000107,1,40000007,'Proveedor Siete SA',250.00,32.50,'DB12CD40EF','2026-07-11',1007,'4000000007',2210.00,'Julio',2026,9007,1,9006),
(9008,9008,1,8,'2026-08-20',5008,4000000108,1,40000008,'Proveedor Ocho SRL',400.00,52.00,'DB12CD41EF','2026-08-12',1008,'4000000008',3510.00,'Agosto',2026,9008,1,9006),
(9009,9009,1,9,'2026-09-20',5009,4000000109,1,40000009,'Proveedor Nueve SA',500.00,65.00,'DB12CD42EF','2026-09-13',1009,'4000000009',4290.00,'Septiembre',2026,9009,1,9006),
(9010,9010,1,10,'2026-10-20',5010,4000000110,1,40000010,'Proveedor Diez SRL',250.00,32.50,'DB12CD43EF','2026-10-14',1010,'4000000010',1950.00,'Octubre',2026,9010,1,9006);
 
INSERT INTO `compraestandar` (`idcompra`,`idPuntoVenta`,`especificacion`,`num`,`fechaProv`,`nitProv`,`razonSocialProv`,`numfact`,`num_dui`,`numAut`,`importetotal`,`importenocredito`,`subtotal`,`descuentos`,`importecredito`,`creditoFiscal`,`codigoControl`,`tipo`,`Mes`,`ano`,`responsable`,`estado`,`idcuenta`) VALUES
(9001,9001,1,1,'2026-01-05',40000001,'Proveedor Uno SRL',2001,'0','4000000201',3200.00000,0.00000,3200.00000,0.00000,3200.00000,416.00000,'EF12GH34IJ',9001,1,2026,9001,1,9006),
(9002,9002,1,2,'2026-02-06',40000002,'Proveedor Dos SA',2002,'0','4000000202',2800.00000,0.00000,2800.00000,0.00000,2800.00000,364.00000,'EF12GH35IJ',9002,2,2026,9002,1,9006),
(9003,9003,1,3,'2026-03-07',40000003,'Proveedor Tres Ltda',2003,'0','4000000203',4500.00000,0.00000,4500.00000,0.00000,4500.00000,585.00000,'EF12GH36IJ',9003,3,2026,9003,1,9006),
(9004,9004,1,4,'2026-04-08',40000004,'Proveedor Cuatro SRL',2004,'0','4000000204',1900.00000,0.00000,1900.00000,0.00000,1900.00000,247.00000,'EF12GH37IJ',9004,4,2026,9004,1,9006),
(9005,9005,1,5,'2026-05-09',40000005,'Proveedor Cinco SA',2005,'0','4000000205',3900.00000,0.00000,3900.00000,0.00000,3900.00000,507.00000,'EF12GH38IJ',9005,5,2026,9005,1,9006),
(9006,9006,1,6,'2026-06-10',40000006,'Proveedor Seis SRL',2006,'0','4000000206',2990.00000,0.00000,2990.00000,0.00000,2990.00000,388.70000,'EF12GH39IJ',9006,6,2026,9006,1,9006),
(9007,9007,1,7,'2026-07-11',40000007,'Proveedor Siete SA',2007,'0','4000000207',2210.00000,0.00000,2210.00000,0.00000,2210.00000,287.30000,'EF12GH40IJ',9007,7,2026,9007,1,9006),
(9008,9008,1,8,'2026-08-12',40000008,'Proveedor Ocho SRL',2008,'0','4000000208',3510.00000,0.00000,3510.00000,0.00000,3510.00000,456.30000,'EF12GH41IJ',9008,8,2026,9008,1,9006),
(9009,9009,1,9,'2026-09-13',40000009,'Proveedor Nueve SA',2009,'0','4000000209',4290.00000,0.00000,4290.00000,0.00000,4290.00000,557.70000,'EF12GH42IJ',9009,9,2026,9009,1,9006),
(9010,9010,1,10,'2026-10-14',40000010,'Proveedor Diez SRL',2010,'0','4000000210',1950.00000,0.00000,1950.00000,0.00000,1950.00000,253.50000,'EF12GH43IJ',9010,10,2026,9010,1,9006);
 
INSERT INTO `contratos` (`idcontrato`,`fecha`,`inicio`,`fin`,`HB`,`HT`,`idcargo`,`profesion`,`idpersona`,`idusuario`) VALUES
(9001,'2015-01-05','2015-01-05','2026-12-31',15000,15000,9001,'Administrador de Empresas',9001,9001),
(9002,'2017-04-10','2017-04-10','2026-12-31',8000,8000,9002,'Contador Publico',9002,9002),
(9003,'2019-06-01','2019-06-01','2026-12-31',4500,4500,9003,'Tecnico Contable',9003,9003),
(9004,'2016-09-15','2016-09-15','2026-12-31',7500,7500,9004,'Ingeniero Comercial',9004,9004),
(9005,'2020-01-20','2020-01-20','2026-12-31',3500,3500,9005,'Tecnico en Ventas',9005,9005),
(9006,'2014-03-11','2014-03-11','2026-12-31',7000,7000,9006,'Ingeniero Industrial',9006,9006),
(9007,'2021-02-08','2021-02-08','2026-12-31',4000,4000,9007,'Tecnico en Almacenes',9007,9007),
(9008,'2018-05-19','2018-05-19','2026-12-31',7200,7200,9008,'Psicologo Laboral',9008,9008),
(9009,'2019-11-03','2019-11-03','2026-12-31',6000,6000,9009,'Ingeniero de Sistemas',9009,9009),
(9010,'2023-07-01','2023-07-01','2026-12-31',1500,1500,9010,'Estudiante',9010,9010);
 
INSERT INTO `seguimiento` (`idsgto`,`idempresa`,`mes`,`ventas`,`compras`,`iva`,`it`,`saldoiva`,`saldoiue`,`comision`,`total`,`observacion`,`fecha`,`idresponsable`,`pago`,`cancelado`,`ano`,`otro`,`combustiblescompra`,`ley111770`,`comprasreales`,`ntalonarios`,`exento`,`saldoiva_ant`,`saldoiue_ant`) VALUES
(9001,9001,1,50000.00,30000.00,2600.00,1500.00,500.00,0.00,150.00,4750.00,'Seguimiento enero','2026-02-01',9001,0.00,0,2026,0.00,0.00,0.00,30000.00,2,0.00,0.00,0.00),
(9002,9002,2,60000.00,35000.00,3250.00,1800.00,600.00,0.00,200.00,5850.00,'Seguimiento febrero','2026-03-01',9002,0.00,0,2026,0.00,0.00,0.00,35000.00,2,0.00,0.00,0.00),
(9003,9003,3,80000.00,45000.00,4550.00,2400.00,0.00,300.00,300.00,7550.00,'Seguimiento marzo','2026-04-01',9003,0.00,0,2026,0.00,0.00,0.00,45000.00,3,0.00,0.00,0.00),
(9004,9004,4,40000.00,25000.00,1950.00,1200.00,0.00,0.00,180.00,3330.00,'Seguimiento abril','2026-05-01',9004,0.00,0,2026,0.00,0.00,0.00,25000.00,1,0.00,0.00,0.00),
(9005,9005,5,70000.00,40000.00,3900.00,2100.00,200.00,0.00,220.00,6440.00,'Seguimiento mayo','2026-06-01',9005,0.00,0,2026,0.00,0.00,0.00,40000.00,2,0.00,0.00,0.00),
(9006,9006,6,55000.00,32000.00,2990.00,1650.00,0.00,100.00,160.00,4900.00,'Seguimiento junio','2026-07-01',9006,0.00,0,2026,0.00,0.00,0.00,32000.00,2,0.00,0.00,0.00),
(9007,9007,7,45000.00,28000.00,2210.00,1350.00,0.00,0.00,190.00,3940.00,'Seguimiento julio','2026-08-01',9007,0.00,0,2026,0.00,0.00,0.00,28000.00,1,0.00,0.00,0.00),
(9008,9008,8,65000.00,38000.00,3510.00,1950.00,300.00,0.00,170.00,5960.00,'Seguimiento agosto','2026-09-01',9008,0.00,0,2026,0.00,0.00,0.00,38000.00,2,0.00,0.00,0.00),
(9009,9009,9,75000.00,42000.00,4290.00,2250.00,0.00,150.00,210.00,7050.00,'Seguimiento septiembre','2026-10-01',9009,0.00,0,2026,0.00,0.00,0.00,42000.00,2,0.00,0.00,0.00),
(9010,9010,10,35000.00,20000.00,1950.00,1050.00,0.00,0.00,140.00,3220.00,'Seguimiento octubre','2026-11-01',9010,0.00,0,2026,0.00,0.00,0.00,20000.00,1,0.00,0.00,0.00);
 
INSERT INTO `pagos` (`idpago`,`fecha`,`monto`,`idresponsable`,`observacion`,`idempresa`,`estado`) VALUES
(9001,'2026-02-05',2000.000,9001,'Pago parcial enero',9001,1),
(9002,'2026-03-05',2500.000,9002,'Pago parcial febrero',9002,1),
(9003,'2026-04-05',3000.000,9003,'Pago parcial marzo',9003,1),
(9004,'2026-05-05',1500.000,9004,'Pago parcial abril',9004,1),
(9005,'2026-06-05',2800.000,9005,'Pago parcial mayo',9005,1),
(9006,'2026-07-05',2000.000,9006,'Pago parcial junio',9006,1),
(9007,'2026-08-05',1700.000,9007,'Pago parcial julio',9007,1),
(9008,'2026-09-05',2500.000,9008,'Pago parcial agosto',9008,1),
(9009,'2026-10-05',3000.000,9009,'Pago parcial septiembre',9009,1),
(9010,'2026-11-05',1400.000,9010,'Pago parcial octubre',9010,1);
 
INSERT INTO `deudas` (`iddeudas`,`fecha`,`monto`,`estado`,`idempresa`,`idusuario`) VALUES
(90001,'2026-01-01',1000.00,1,9001,9001),
(90002,'2026-02-01',1200.00,1,9002,9002),
(90003,'2026-03-01',900.00,1,9003,9003),
(90004,'2026-04-01',1500.00,1,9004,9004),
(90005,'2026-05-01',800.00,1,9005,9005),
(90006,'2026-06-01',1100.00,1,9006,9006),
(90007,'2026-07-01',700.00,1,9007,9007),
(90008,'2026-08-01',1300.00,1,9008,9008),
(90009,'2026-09-01',950.00,1,9009,9009),
(90010,'2026-10-01',600.00,1,9010,9010);

INSERT INTO `ps_pagos` (`id`,`mes`,`gestion`,`sueldo`,`cns`,`afp`,`aguinaldo`,`indeminizacion`,`haberbasico`,`afppatronal`,`fechadev`,`fechapago`,`concepto`,`idempresa`,`iduse`,`estado`) VALUES
(9001,1,2026,15000.00000,1500.00000,1831.50000,1250.00000,1250.00000,15000.00000,556.50000,'2026-01-31','2026-02-05','Sueldo enero',9001,9001,1),
(9002,2,2026,8000.00000,800.00000,976.80000,666.40000,666.40000,8000.00000,296.80000,'2026-02-28','2026-03-05','Sueldo febrero',9002,9002,1),
(9003,3,2026,4500.00000,450.00000,549.45000,374.85000,374.85000,4500.00000,166.95000,'2026-03-31','2026-04-05','Sueldo marzo',9003,9003,1),
(9004,4,2026,7500.00000,750.00000,915.75000,624.75000,624.75000,7500.00000,278.25000,'2026-04-30','2026-05-05','Sueldo abril',9004,9004,1),
(9005,5,2026,3500.00000,350.00000,427.35000,291.55000,291.55000,3500.00000,129.85000,'2026-05-31','2026-06-05','Sueldo mayo',9005,9005,1),
(9006,6,2026,7000.00000,700.00000,854.70000,583.10000,583.10000,7000.00000,259.70000,'2026-06-30','2026-07-05','Sueldo junio',9006,9006,1),
(9007,7,2026,4000.00000,400.00000,488.40000,333.20000,333.20000,4000.00000,148.40000,'2026-07-31','2026-08-05','Sueldo julio',9007,9007,1),
(9008,8,2026,7200.00000,720.00000,879.12000,599.76000,599.76000,7200.00000,267.12000,'2026-08-31','2026-09-05','Sueldo agosto',9008,9008,1),
(9009,9,2026,6000.00000,600.00000,732.60000,499.80000,499.80000,6000.00000,222.60000,'2026-09-30','2026-10-05','Sueldo septiembre',9009,9009,1),
(9010,10,2026,1500.00000,150.00000,183.15000,124.95000,124.95000,1500.00000,55.65000,'2026-10-31','2026-11-05','Sueldo octubre',9010,9010,1);
 
INSERT INTO `suma` (`idsuma`,`fecha`,`it`,`iva`,`saldoiva`,`saldoit`,`totalventas`,`totalcompras`,`combustiblescompra`,`ley111770`,`mes`,`anio`,`idempresa`,`idresponsable`,`estado`) VALUES
(9001,'2026-01-31',1500.00,2600.00,500.00,0.00,50000.00,30000.00,0.00,0.00,1,2026,9001,9001,1),
(9002,'2026-02-28',1800.00,3250.00,600.00,0.00,60000.00,35000.00,0.00,0.00,2,2026,9002,9002,1),
(9003,'2026-03-31',2400.00,4550.00,0.00,300.00,80000.00,45000.00,0.00,0.00,3,2026,9003,9003,1),
(9004,'2026-04-30',1200.00,1950.00,0.00,0.00,40000.00,25000.00,0.00,0.00,4,2026,9004,9004,1),
(9005,'2026-05-31',2100.00,3900.00,200.00,0.00,70000.00,40000.00,0.00,0.00,5,2026,9005,9005,1),
(9006,'2026-06-30',1650.00,2990.00,0.00,100.00,55000.00,32000.00,0.00,0.00,6,2026,9006,9006,1),
(9007,'2026-07-31',1350.00,2210.00,0.00,0.00,45000.00,28000.00,0.00,0.00,7,2026,9007,9007,1),
(9008,'2026-08-31',1950.00,3510.00,300.00,0.00,65000.00,38000.00,0.00,0.00,8,2026,9008,9008,1),
(9009,'2026-09-30',2250.00,4290.00,0.00,150.00,75000.00,42000.00,0.00,0.00,9,2026,9009,9009,1),
(9010,'2026-10-31',1050.00,1950.00,0.00,0.00,35000.00,20000.00,0.00,0.00,10,2026,9010,9010,1);
 
INSERT INTO `sumacomprasdetalle` (`iddetallesuma`,`monto`,`obs`,`idsgto`,`tipo`,`talonario`) VALUES
(9001,3200.00,'Compra enero',9001,9001,1),
(9002,2800.00,'Compra febrero',9002,9001,1),
(9003,4500.00,'Compra marzo',9003,9001,1),
(9004,1900.00,'Compra abril',9004,9001,1),
(9005,3900.00,'Compra mayo',9005,9001,1),
(9006,2990.00,'Compra junio',9006,9001,1),
(9007,2210.00,'Compra julio',9007,9001,1),
(9008,3510.00,'Compra agosto',9008,9001,1),
(9009,4290.00,'Compra septiembre',9009,9001,1),
(9010,1950.00,'Compra octubre',9010,9001,1);
 
INSERT INTO `sumatalonarios` (`idtalonarios`,`factini`,`factfin`,`talonario`,`numAut`,`idsumadetalle`,`monto`,`tipo`) VALUES
(9001,1,50,1,'AUTTAL01',9001,3200.00,9001),
(9002,1,50,1,'AUTTAL02',9002,2800.00,9001),
(9003,1,50,1,'AUTTAL03',9003,4500.00,9001),
(9004,1,50,1,'AUTTAL04',9004,1900.00,9001),
(9005,1,50,1,'AUTTAL05',9005,3900.00,9001),
(9006,1,50,1,'AUTTAL06',9006,2990.00,9001),
(9007,1,50,1,'AUTTAL07',9007,2210.00,9001),
(9008,1,50,1,'AUTTAL08',9008,3510.00,9001),
(9009,1,50,1,'AUTTAL09',9009,4290.00,9001),
(9010,1,50,1,'AUTTAL10',9010,1950.00,9001);
 
INSERT INTO `sumaventassdetalle` (`iddetallesuma`,`nfact`,`monto`,`obs`,`idtalonario`,`tipo`) VALUES
(9001,1001,5000.00,'Venta enero',9001,9001),
(9002,1002,6000.00,'Venta febrero',9002,9001),
(9003,1003,8000.00,'Venta marzo',9003,9001),
(9004,1004,4000.00,'Venta abril',9004,9001),
(9005,1005,7000.00,'Venta mayo',9005,9001),
(9006,1006,5500.00,'Venta junio',9006,9001),
(9007,1007,4500.00,'Venta julio',9007,9001),
(9008,1008,6500.00,'Venta agosto',9008,9001),
(9009,1009,7500.00,'Venta septiembre',9009,9001),
(9010,1010,3500.00,'Venta octubre',9010,9001);
 
INSERT INTO `dosificacion` (`iddosificar`,`fechatramite`,`numfact`,`numAut`,`responsable`,`estado`,`llave`,`fechalimite`,`numTramite`,`idpuntoventa`,`cant`,`tipo`) VALUES
(9001,'2026-01-01',1000,4000000001,9001,1,'LLAVE9001','2026-12-31',5001,9001,100,9001),
(9002,'2026-01-02',1000,4000000002,9002,1,'LLAVE9002','2026-12-31',5002,9002,100,9001),
(9003,'2026-01-03',1000,4000000003,9003,1,'LLAVE9003','2026-12-31',5003,9003,100,9001),
(9004,'2026-01-04',1000,4000000004,9004,1,'LLAVE9004','2026-12-31',5004,9004,100,9001),
(9005,'2026-01-05',1000,4000000005,9005,1,'LLAVE9005','2026-12-31',5005,9005,100,9001),
(9006,'2026-01-06',1000,4000000006,9006,1,'LLAVE9006','2026-12-31',5006,9006,100,9001),
(9007,'2026-01-07',1000,4000000007,9007,1,'LLAVE9007','2026-12-31',5007,9007,100,9001),
(9008,'2026-01-08',1000,4000000008,9008,1,'LLAVE9008','2026-12-31',5008,9008,100,9001),
(9009,'2026-01-09',1000,4000000009,9009,1,'LLAVE9009','2026-12-31',5009,9009,100,9001),
(9010,'2026-01-10',1000,4000000010,9010,1,'LLAVE9010','2026-12-31',5010,9010,100,9001);
 
INSERT INTO `talonario` (`idtalonario`,`fecha`,`cantidad`,`ini`,`fin`,`iddosificacion`) VALUES
(9001,'2026-01-01',100,1,100,9001),
(9002,'2026-01-02',100,1,100,9002),
(9003,'2026-01-03',100,1,100,9003),
(9004,'2026-01-04',100,1,100,9004),
(9005,'2026-01-05',100,1,100,9005),
(9006,'2026-01-06',100,1,100,9006),
(9007,'2026-01-07',100,1,100,9007),
(9008,'2026-01-08',100,1,100,9008),
(9009,'2026-01-09',100,1,100,9009),
(9010,'2026-01-10',100,1,100,9010);

INSERT INTO `venta` (`idventa`,`idpuntoVenta`,`nitCliente`,`razonSocial`,`numFact`,`numAut`,`fechaCliente`,`totalFact`,`importeIce`,`importeExento`,`importeNeto`,`debitoFiscal`,`codigoControl`,`mes`,`ano`,`idrubro`,`tipo`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`) VALUES
(9001,9001,30000001,'Cliente Alfa SRL',1001,4000000201,'2026-01-10',5000.000,0.000,0.000,5000.000,650.000,'VT12CD34EF','Enero',2026,1,9001,1,9001,9009,900001),
(9002,9002,30000002,'Cliente Beta SA',1002,4000000202,'2026-02-11',6000.000,0.000,0.000,6000.000,780.000,'VT12CD35EF','Febrero',2026,1,9002,1,9002,9009,900002),
(9003,9003,30000003,'Cliente Gama Ltda',1003,4000000203,'2026-03-12',8000.000,0.000,0.000,8000.000,1040.000,'VT12CD36EF','Marzo',2026,1,9003,1,9003,9009,900003),
(9004,9004,30000004,'Cliente Delta SRL',1004,4000000204,'2026-04-13',4000.000,0.000,0.000,4000.000,520.000,'VT12CD37EF','Abril',2026,1,9004,1,9004,9009,900004),
(9005,9005,30000005,'Cliente Epsilon SA',1005,4000000205,'2026-05-14',7000.000,0.000,0.000,7000.000,910.000,'VT12CD38EF','Mayo',2026,1,9005,1,9005,9009,900005),
(9006,9006,30000006,'Cliente Zeta SRL',1006,4000000206,'2026-06-15',5500.000,0.000,0.000,5500.000,715.000,'VT12CD39EF','Junio',2026,1,9006,1,9006,9009,900006),
(9007,9007,30000007,'Cliente Eta SA',1007,4000000207,'2026-07-16',4500.000,0.000,0.000,4500.000,585.000,'VT12CD40EF','Julio',2026,1,9007,1,9007,9009,900007),
(9008,9008,30000008,'Cliente Theta SRL',1008,4000000208,'2026-08-17',6500.000,0.000,0.000,6500.000,845.000,'VT12CD41EF','Agosto',2026,1,9008,1,9008,9009,900008),
(9009,9009,30000009,'Cliente Iota SA',1009,4000000209,'2026-09-18',7500.000,0.000,0.000,7500.000,975.000,'VT12CD42EF','Septiembre',2026,1,9009,1,9009,9009,900009),
(9010,9010,30000010,'Cliente Kappa SRL',1010,4000000210,'2026-10-19',3500.000,0.000,0.000,3500.000,455.000,'VT12CD43EF','Octubre',2026,1,9010,1,9010,9009,900010);
 
INSERT INTO `ventaagrupadas` (`idventa`,`idpuntoVenta`,`especificacion`,`num`,`fechaCliente`,`numFactini`,`numFactfin`,`numAut`,`tipoestado`,`importeTotal`,`importeice`,`importetotalexentas`,`importetotalgravadas`,`importedebito`,`debitofiscal`,`mes`,`ano`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`,`cantidad`) VALUES
(9001,9001,1,1,'2026-01-31',1,50,'AGR001',9001,50000.00000,0.00000,0.00000,50000.00000,50000.00000,6500.00000,'Enero',2026,1,9001,9009,900001,50),
(9002,9002,1,2,'2026-02-28',1,50,'AGR002',9001,60000.00000,0.00000,0.00000,60000.00000,60000.00000,7800.00000,'Febrero',2026,1,9002,9009,900002,50),
(9003,9003,1,3,'2026-03-31',1,50,'AGR003',9001,80000.00000,0.00000,0.00000,80000.00000,80000.00000,10400.00000,'Marzo',2026,1,9003,9009,900003,50),
(9004,9004,1,4,'2026-04-30',1,50,'AGR004',9001,40000.00000,0.00000,0.00000,40000.00000,40000.00000,5200.00000,'Abril',2026,1,9004,9009,900004,50),
(9005,9005,1,5,'2026-05-31',1,50,'AGR005',9001,70000.00000,0.00000,0.00000,70000.00000,70000.00000,9100.00000,'Mayo',2026,1,9005,9009,900005,50),
(9006,9006,1,6,'2026-06-30',1,50,'AGR006',9001,55000.00000,0.00000,0.00000,55000.00000,55000.00000,7150.00000,'Junio',2026,1,9006,9009,900006,50),
(9007,9007,1,7,'2026-07-31',1,50,'AGR007',9001,45000.00000,0.00000,0.00000,45000.00000,45000.00000,5850.00000,'Julio',2026,1,9007,9009,900007,50),
(9008,9008,1,8,'2026-08-31',1,50,'AGR008',9001,65000.00000,0.00000,0.00000,65000.00000,65000.00000,8450.00000,'Agosto',2026,1,9008,9009,900008,50),
(9009,9009,1,9,'2026-09-30',1,50,'AGR009',9001,75000.00000,0.00000,0.00000,75000.00000,75000.00000,9750.00000,'Septiembre',2026,1,9009,9009,900009,50),
(9010,9010,1,10,'2026-10-31',1,50,'AGR010',9001,35000.00000,0.00000,0.00000,35000.00000,35000.00000,4550.00000,'Octubre',2026,1,9010,9009,900010,50);

INSERT INTO `ventacreditodebito` (`idventa`,`idpuntoVenta`,`especificacion`,`num`,`fechanota`,`numnota`,`numAutnota`,`nitCliente`,`razonSocial`,`importeTotaldevolucion`,`debitofiscal`,`codigoControl`,`fechafactura`,`numFact`,`numAut`,`importeTotalfact`,`mes`,`ano`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`) VALUES
(9001,9001,1,1,'2026-01-20',2001,4000000301,30000001,'Cliente Alfa SRL',500.00,65.00,'NC12CD34EF','2026-01-10',1001,'4000000201',5000.00,'Enero',2026,1,9001,9009,900001),
(9002,9002,1,2,'2026-02-20',2002,4000000302,30000002,'Cliente Beta SA',600.00,78.00,'NC12CD35EF','2026-02-11',1002,'4000000202',6000.00,'Febrero',2026,1,9002,9009,900002),
(9003,9003,1,3,'2026-03-20',2003,4000000303,30000003,'Cliente Gama Ltda',800.00,104.00,'NC12CD36EF','2026-03-12',1003,'4000000203',8000.00,'Marzo',2026,1,9003,9009,900003),
(9004,9004,1,4,'2026-04-20',2004,4000000304,30000004,'Cliente Delta SRL',400.00,52.00,'NC12CD37EF','2026-04-13',1004,'4000000204',4000.00,'Abril',2026,1,9004,9009,900004),
(9005,9005,1,5,'2026-05-20',2005,4000000305,30000005,'Cliente Epsilon SA',700.00,91.00,'NC12CD38EF','2026-05-14',1005,'4000000205',7000.00,'Mayo',2026,1,9005,9009,900005),
(9006,9006,1,6,'2026-06-20',2006,4000000306,30000006,'Cliente Zeta SRL',550.00,71.50,'NC12CD39EF','2026-06-15',1006,'4000000206',5500.00,'Junio',2026,1,9006,9009,900006),
(9007,9007,1,7,'2026-07-20',2007,4000000307,30000007,'Cliente Eta SA',450.00,58.50,'NC12CD40EF','2026-07-16',1007,'4000000207',4500.00,'Julio',2026,1,9007,9009,900007),
(9008,9008,1,8,'2026-08-20',2008,4000000308,30000008,'Cliente Theta SRL',650.00,84.50,'NC12CD41EF','2026-08-17',1008,'4000000208',6500.00,'Agosto',2026,1,9008,9009,900008),
(9009,9009,1,9,'2026-09-20',2009,4000000309,30000009,'Cliente Iota SA',750.00,97.50,'NC12CD42EF','2026-09-18',1009,'4000000209',7500.00,'Septiembre',2026,1,9009,9009,900009),
(9010,9010,1,10,'2026-10-20',2010,4000000310,30000010,'Cliente Kappa SRL',350.00,45.50,'NC12CD43EF','2026-10-19',1010,'4000000210',3500.00,'Octubre',2026,1,9010,9009,900010);

INSERT INTO `ventaestaciones` (`idventa`,`idpuntoVenta`,`especificacion`,`num`,`fechaCliente`,`numFact`,`numAut`,`tipoestado`,`nitCliente`,`razonSocial`,`importeTotal`,`descuento`,`importedebito`,`debitofiscal`,`codigoControl`,`placa`,`pais`,`tipoenvase`,`tipoproducto`,`autorizacion`,`mes`,`ano`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`) VALUES
(9001,9001,1,1,'2026-01-10','1001','4000000201',9001,'30000001','Cliente Alfa SRL',300.00000,0.00000,300.00000,39.00000,'ES12CD34EF','1234ABC','Bolivia','01','01','0','Enero',2026,1,9001,9009,900001),
(9002,9002,1,2,'2026-02-11','1002','4000000202',9001,'30000002','Cliente Beta SA',350.00000,0.00000,350.00000,45.50000,'ES12CD35EF','1235ABC','Bolivia','01','01','0','Febrero',2026,1,9002,9009,900002),
(9003,9003,1,3,'2026-03-12','1003','4000000203',9001,'30000003','Cliente Gama Ltda',400.00000,0.00000,400.00000,52.00000,'ES12CD36EF','1236ABC','Bolivia','01','01','0','Marzo',2026,1,9003,9009,900003),
(9004,9004,1,4,'2026-04-13','1004','4000000204',9001,'30000004','Cliente Delta SRL',280.00000,0.00000,280.00000,36.40000,'ES12CD37EF','1237ABC','Bolivia','01','01','0','Abril',2026,1,9004,9009,900004),
(9005,9005,1,5,'2026-05-14','1005','4000000205',9001,'30000005','Cliente Epsilon SA',320.00000,0.00000,320.00000,41.60000,'ES12CD38EF','1238ABC','Bolivia','01','01','0','Mayo',2026,1,9005,9009,900005),
(9006,9006,1,6,'2026-06-15','1006','4000000206',9001,'30000006','Cliente Zeta SRL',360.00000,0.00000,360.00000,46.80000,'ES12CD39EF','1239ABC','Bolivia','01','01','0','Junio',2026,1,9006,9009,900006),
(9007,9007,1,7,'2026-07-16','1007','4000000207',9001,'30000007','Cliente Eta SA',310.00000,0.00000,310.00000,40.30000,'ES12CD40EF','1240ABC','Bolivia','01','01','0','Julio',2026,1,9007,9009,900007),
(9008,9008,1,8,'2026-08-17','1008','4000000208',9001,'30000008','Cliente Theta SRL',330.00000,0.00000,330.00000,42.90000,'ES12CD41EF','1241ABC','Bolivia','01','01','0','Agosto',2026,1,9008,9009,900008),
(9009,9009,1,9,'2026-09-18','1009','4000000209',9001,'30000009','Cliente Iota SA',340.00000,0.00000,340.00000,44.20000,'ES12CD42EF','1242ABC','Bolivia','01','01','0','Septiembre',2026,1,9009,9009,900009),
(9010,9010,1,10,'2026-10-19','1010','4000000210',9001,'30000010','Cliente Kappa SRL',290.00000,0.00000,290.00000,37.70000,'ES12CD43EF','1243ABC','Bolivia','01','01','0','Octubre',2026,1,9010,9009,900010);

INSERT INTO `ventaestandar` (`idventa`,`idpuntoVenta`,`especificacion`,`num`,`fechaCliente`,`numFact`,`numAut`,`tipoestado`,`nitCliente`,`razonSocial`,`importeTotal`,`importeICETasa`,`exportacionexentos`,`ventastasa`,`subtotal`,`descuento`,`importedebito`,`debitofiscal`,`codigoControl`,`mes`,`ano`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`) VALUES
(9001,9001,1,1,'2026-01-10','1001','4000000201',9001,'30000001','Cliente Alfa SRL',5000.00000,0.00000,0.00000,5000.00000,5000.00000,0.00000,5000.00000,650.00000,'VE12CD34EF',1,2026,1,9001,9009,900001),
(9002,9002,1,2,'2026-02-11','1002','4000000202',9001,'30000002','Cliente Beta SA',6000.00000,0.00000,0.00000,6000.00000,6000.00000,0.00000,6000.00000,780.00000,'VE12CD35EF',2,2026,1,9002,9009,900002),
(9003,9003,1,3,'2026-03-12','1003','4000000203',9001,'30000003','Cliente Gama Ltda',8000.00000,0.00000,0.00000,8000.00000,8000.00000,0.00000,8000.00000,1040.00000,'VE12CD36EF',3,2026,1,9003,9009,900003),
(9004,9004,1,4,'2026-04-13','1004','4000000204',9001,'30000004','Cliente Delta SRL',4000.00000,0.00000,0.00000,4000.00000,4000.00000,0.00000,4000.00000,520.00000,'VE12CD37EF',4,2026,1,9004,9009,900004),
(9005,9005,1,5,'2026-05-14','1005','4000000205',9001,'30000005','Cliente Epsilon SA',7000.00000,0.00000,0.00000,7000.00000,7000.00000,0.00000,7000.00000,910.00000,'VE12CD38EF',5,2026,1,9005,9009,900005),
(9006,9006,1,6,'2026-06-15','1006','4000000206',9001,'30000006','Cliente Zeta SRL',5500.00000,0.00000,0.00000,5500.00000,5500.00000,0.00000,5500.00000,715.00000,'VE12CD39EF',6,2026,1,9006,9009,900006),
(9007,9007,1,7,'2026-07-16','1007','4000000207',9001,'30000007','Cliente Eta SA',4500.00000,0.00000,0.00000,4500.00000,4500.00000,0.00000,4500.00000,585.00000,'VE12CD40EF',7,2026,1,9007,9009,900007),
(9008,9008,1,8,'2026-08-17','1008','4000000208',9001,'30000008','Cliente Theta SRL',6500.00000,0.00000,0.00000,6500.00000,6500.00000,0.00000,6500.00000,845.00000,'VE12CD41EF',8,2026,1,9008,9009,900008),
(9009,9009,1,9,'2026-09-18','1009','4000000209',9001,'30000009','Cliente Iota SA',7500.00000,0.00000,0.00000,7500.00000,7500.00000,0.00000,7500.00000,975.00000,'VE12CD42EF',9,2026,1,9009,9009,900009),
(9010,9010,1,10,'2026-10-19','1010','4000000210',9001,'30000010','Cliente Kappa SRL',3500.00000,0.00000,0.00000,3500.00000,3500.00000,0.00000,3500.00000,455.00000,'VE12CD43EF',10,2026,1,9010,9009,900010);

INSERT INTO `ventareintegros` (`idventa`,`idpuntoVenta`,`especificacion`,`num`,`fechaCliente`,`importeTotal`,`debitofiscal`,`mes`,`ano`,`estado`,`idresponsable`,`idcuenta`,`idrazonsocial`) VALUES
(9001,9001,1,1,'2026-01-10',200.00,26.00,'Enero',2026,1,9001,9009,900001),
(9002,9002,1,2,'2026-02-11',250.00,32.50,'Febrero',2026,1,9002,9009,900002),
(9003,9003,1,3,'2026-03-12',300.00,39.00,'Marzo',2026,1,9003,9009,900003),
(9004,9004,1,4,'2026-04-13',150.00,19.50,'Abril',2026,1,9004,9009,900004),
(9005,9005,1,5,'2026-05-14',220.00,28.60,'Mayo',2026,1,9005,9009,900005),
(9006,9006,1,6,'2026-06-15',180.00,23.40,'Junio',2026,1,9006,9009,900006),
(9007,9007,1,7,'2026-07-16',160.00,20.80,'Julio',2026,1,9007,9009,900007),
(9008,9008,1,8,'2026-08-17',210.00,27.30,'Agosto',2026,1,9008,9009,900008),
(9009,9009,1,9,'2026-09-18',230.00,29.90,'Septiembre',2026,1,9009,9009,900009),
(9010,9010,1,10,'2026-10-19',140.00,18.20,'Octubre',2026,1,9010,9009,900010);
 
INSERT INTO `kardex_registro` (`idkardex`,`idempresa`,`gestion`,`mes`,`compras`,`ventas`,`it`,`ivas`,`saldo_mes_anterior`,`saldo_it`,`comision`,`observaciones`,`notas_celdas`,`constancia_it`,`constancia_ivas`,`idusuario_creador`) VALUES
(9001,9001,2026,1,30000,50000,1500,2600,0,0,150,'Kardex enero','{}','const_it_9001.pdf','const_iva_9001.pdf',9001),
(9002,9002,2026,2,35000,60000,1800,3250,0,0,200,'Kardex febrero','{}','const_it_9002.pdf','const_iva_9002.pdf',9002),
(9003,9003,2026,3,45000,80000,2400,4550,0,300,300,'Kardex marzo','{}','const_it_9003.pdf','const_iva_9003.pdf',9003),
(9004,9004,2026,4,25000,40000,1200,1950,0,0,180,'Kardex abril','{}','const_it_9004.pdf','const_iva_9004.pdf',9004),
(9005,9005,2026,5,40000,70000,2100,3900,200,0,220,'Kardex mayo','{}','const_it_9005.pdf','const_iva_9005.pdf',9005),
(9006,9006,2026,6,32000,55000,1650,2990,0,100,160,'Kardex junio','{}','const_it_9006.pdf','const_iva_9006.pdf',9006),
(9007,9007,2026,7,28000,45000,1350,2210,0,0,190,'Kardex julio','{}','const_it_9007.pdf','const_iva_9007.pdf',9007),
(9008,9008,2026,8,38000,65000,1950,3510,300,0,170,'Kardex agosto','{}','const_it_9008.pdf','const_iva_9008.pdf',9008),
(9009,9009,2026,9,42000,75000,2250,4290,0,150,210,'Kardex septiembre','{}','const_it_9009.pdf','const_iva_9009.pdf',9009),
(9010,9010,2026,10,20000,35000,1050,1950,0,0,140,'Kardex octubre','{}','const_it_9010.pdf','const_iva_9010.pdf',9010);

INSERT INTO `kardex_sumas` (`idsuma`,`idempresa`,`mes`,`anio`,`total_ventas`,`compras_total1`,`compras_no_sujeto`,`compras_subtotal`,`compras_descuentos`,`otros_gastos`,`iva_anterior`,`iue`,`comision`,`nota_debito`,`idusuario_creador`,`permitir_edicion`,`tipo_calculo`,`observaciones_ventas`,`observaciones_compras`) VALUES
(9001,9001,1,2026,50000.00000,30000.00000,0.00000,30000.00000,0.00000,'0',0.00000,0.00000,150.00000,NULL,9001,0,'con_iva','Ventas enero','Compras enero'),
(9002,9002,2,2026,60000.00000,35000.00000,0.00000,35000.00000,0.00000,'0',0.00000,0.00000,200.00000,NULL,9002,0,'con_iva','Ventas febrero','Compras febrero'),
(9003,9003,3,2026,80000.00000,45000.00000,0.00000,45000.00000,0.00000,'0',0.00000,0.00000,300.00000,NULL,9003,0,'con_iva','Ventas marzo','Compras marzo'),
(9004,9004,4,2026,40000.00000,25000.00000,0.00000,25000.00000,0.00000,'0',0.00000,0.00000,180.00000,NULL,9004,0,'con_iva','Ventas abril','Compras abril'),
(9005,9005,5,2026,70000.00000,40000.00000,0.00000,40000.00000,0.00000,'0',0.00000,0.00000,220.00000,NULL,9005,0,'con_iva','Ventas mayo','Compras mayo'),
(9006,9006,6,2026,55000.00000,32000.00000,0.00000,32000.00000,0.00000,'0',0.00000,0.00000,160.00000,NULL,9006,0,'con_iva','Ventas junio','Compras junio'),
(9007,9007,7,2026,45000.00000,28000.00000,0.00000,28000.00000,0.00000,'0',0.00000,0.00000,190.00000,NULL,9007,0,'con_iva','Ventas julio','Compras julio'),
(9008,9008,8,2026,65000.00000,38000.00000,0.00000,38000.00000,0.00000,'0',0.00000,0.00000,170.00000,NULL,9008,0,'con_iva','Ventas agosto','Compras agosto'),
(9009,9009,9,2026,75000.00000,42000.00000,0.00000,42000.00000,0.00000,'0',0.00000,0.00000,210.00000,NULL,9009,0,'con_iva','Ventas septiembre','Compras septiembre'),
(9010,9010,10,2026,35000.00000,20000.00000,0.00000,20000.00000,0.00000,'0',0.00000,0.00000,140.00000,NULL,9010,0,'con_iva','Ventas octubre','Compras octubre');
 
INSERT INTO `kardex_sumas_compras` (`id`,`idsuma`,`fila_index`,`numFactura`,`importe100`,`importeGasolina`,`importeIce100`,`importeIceCredito`,`descuento`) VALUES
(9001,9001,1,'1001',3200.00000,0.00000,0.00000,0.00000,0.00000),
(9002,9002,1,'1002',2800.00000,0.00000,0.00000,0.00000,0.00000),
(9003,9003,1,'1003',4500.00000,0.00000,0.00000,0.00000,0.00000),
(9004,9004,1,'1004',1900.00000,0.00000,0.00000,0.00000,0.00000),
(9005,9005,1,'1005',3900.00000,0.00000,0.00000,0.00000,0.00000),
(9006,9006,1,'1006',2990.00000,0.00000,0.00000,0.00000,0.00000),
(9007,9007,1,'1007',2210.00000,0.00000,0.00000,0.00000,0.00000),
(9008,9008,1,'1008',3510.00000,0.00000,0.00000,0.00000,0.00000),
(9009,9009,1,'1009',4290.00000,0.00000,0.00000,0.00000,0.00000),
(9010,9010,1,'1010',1950.00000,0.00000,0.00000,0.00000,0.00000);

INSERT INTO `kardex_sumas_pagos` (`idpago`,`idsuma`,`monto`,`observaciones`,`idusuario_creador`) VALUES
(9001,9001,2000.00,'Pago enero',9001),(9002,9002,2500.00,'Pago febrero',9002),
(9003,9003,3000.00,'Pago marzo',9003),(9004,9004,1500.00,'Pago abril',9004),
(9005,9005,2800.00,'Pago mayo',9005),(9006,9006,2000.00,'Pago junio',9006),
(9007,9007,1700.00,'Pago julio',9007),(9008,9008,2500.00,'Pago agosto',9008),
(9009,9009,3000.00,'Pago septiembre',9009),(9010,9010,1400.00,'Pago octubre',9010);

INSERT INTO `kardex_sumas_ventas` (`id`,`idsuma`,`idpuntoVenta`,`fila_index`,`numFactura`,`importe`,`importe_digital`,`descuento_digital`,`ice_digital`) VALUES
(9001,9001,9001,1,'1001',5000.00000,0.00000,0.00000,0.00000),
(9002,9002,9002,1,'1002',6000.00000,0.00000,0.00000,0.00000),
(9003,9003,9003,1,'1003',8000.00000,0.00000,0.00000,0.00000),
(9004,9004,9004,1,'1004',4000.00000,0.00000,0.00000,0.00000),
(9005,9005,9005,1,'1005',7000.00000,0.00000,0.00000,0.00000),
(9006,9006,9006,1,'1006',5500.00000,0.00000,0.00000,0.00000),
(9007,9007,9007,1,'1007',4500.00000,0.00000,0.00000,0.00000),
(9008,9008,9008,1,'1008',6500.00000,0.00000,0.00000,0.00000),
(9009,9009,9009,1,'1009',7500.00000,0.00000,0.00000,0.00000),
(9010,9010,9010,1,'1010',3500.00000,0.00000,0.00000,0.00000);

INSERT INTO `kardex_ventas_detalle` (`iddetalle`,`idkardex`,`idpuntoventa`,`manuales`,`digitales`) VALUES
(9001,9001,9001,10,40),(9002,9002,9002,12,48),(9003,9003,9003,15,65),
(9004,9004,9004,8,32),(9005,9005,9005,14,56),(9006,9006,9006,11,44),
(9007,9007,9007,9,36),(9008,9008,9008,13,52),(9009,9009,9009,15,60),
(9010,9010,9010,7,28);

INSERT INTO `mese` (`idmes`,`mesl`,`mes`) VALUES
(9001,'Enero',1),(9002,'Febrero',2),(9003,'Marzo',3),(9004,'Abril',4),
(9005,'Mayo',5),(9006,'Junio',6),(9007,'Julio',7),(9008,'Agosto',8),
(9009,'Septiembre',9),(9010,'Octubre',10);
 
INSERT INTO `mycuentaempresa` (`id`,`idempresa`,`idcuenta`,`folio`,`parcial`,`debe`,`haber`,`gestion`,`fecha`) VALUES
(9001,9001,9001,1,'P1',5000.00000,0.00000,2026,'2026-01-31'),
(9002,9002,9002,1,'P1',0.00000,6000.00000,2026,'2026-02-28'),
(9003,9003,9003,1,'P1',8000.00000,0.00000,2026,'2026-03-31'),
(9004,9004,9004,1,'P1',0.00000,4000.00000,2026,'2026-04-30'),
(9005,9005,9005,1,'P1',7000.00000,0.00000,2026,'2026-05-31'),
(9006,9006,9006,1,'P1',0.00000,5500.00000,2026,'2026-06-30'),
(9007,9007,9007,1,'P1',4500.00000,0.00000,2026,'2026-07-31'),
(9008,9008,9008,1,'P1',0.00000,6500.00000,2026,'2026-08-31'),
(9009,9009,9009,1,'P1',7500.00000,0.00000,2026,'2026-09-30'),
(9010,9010,9010,1,'P1',0.00000,3500.00000,2026,'2026-10-31');

INSERT INTO `myingresosegresos` (`id`,`idempresa`,`gestion`,`ingresobruto`,`egreso`,`pagodebito`,`gastosbrutos`,`comprascfiva`,`fecha`,`mes`,`fechames`,`fechaimpuestos`) VALUES
(9001,9001,2026,50000.00000,30000.00000,5000.00000,2000.00000,30000.00000,'2026-01-31',1,'2026-01-31','2026-02-15'),
(9002,9002,2026,60000.00000,35000.00000,6000.00000,2200.00000,35000.00000,'2026-02-28',2,'2026-02-28','2026-03-15'),
(9003,9003,2026,80000.00000,45000.00000,8000.00000,3000.00000,45000.00000,'2026-03-31',3,'2026-03-31','2026-04-15'),
(9004,9004,2026,40000.00000,25000.00000,4000.00000,1500.00000,25000.00000,'2026-04-30',4,'2026-04-30','2026-05-15'),
(9005,9005,2026,70000.00000,40000.00000,7000.00000,2500.00000,40000.00000,'2026-05-31',5,'2026-05-31','2026-06-15'),
(9006,9006,2026,55000.00000,32000.00000,5500.00000,1900.00000,32000.00000,'2026-06-30',6,'2026-06-30','2026-07-15'),
(9007,9007,2026,45000.00000,28000.00000,4500.00000,1600.00000,28000.00000,'2026-07-31',7,'2026-07-31','2026-08-15'),
(9008,9008,2026,65000.00000,38000.00000,6500.00000,2100.00000,38000.00000,'2026-08-31',8,'2026-08-31','2026-09-15'),
(9009,9009,2026,75000.00000,42000.00000,7500.00000,2700.00000,42000.00000,'2026-09-30',9,'2026-09-30','2026-10-15'),
(9010,9010,2026,35000.00000,20000.00000,3500.00000,1300.00000,20000.00000,'2026-10-31',10,'2026-10-31','2026-11-15');

INSERT INTO `resumenbalance` (`idbalance`,`idempresa`,`balanceiue`,`total`,`cierre`,`idusuario`) VALUES
(9001,9001,1500.000,50000.000,2026,9001),(9002,9002,1800.000,60000.000,2026,9002),
(9003,9003,2400.000,80000.000,2026,9003),(9004,9004,1200.000,40000.000,2026,9004),
(9005,9005,2100.000,70000.000,2026,9005),(9006,9006,1650.000,55000.000,2026,9006),
(9007,9007,1350.000,45000.000,2026,9007),(9008,9008,1950.000,65000.000,2026,9008),
(9009,9009,2250.000,75000.000,2026,9009),(9010,9010,1050.000,35000.000,2026,9010);
 
INSERT INTO `actividad` (`idActividad`,`nombre`,`descripcion`,`padre`,`mescierre`,`dia`) VALUES
(9001,'Cierre mensual','Cierre contable mensual',NULL,12,20),
(9002,'Envio de IVA','Envio de formulario 200',9001,12,15),
(9003,'Envio de IT','Envio de formulario 400',9001,12,15),
(9004,'Presentacion de planillas','Presentacion planillas de sueldos',9001,12,25),
(9005,'Cierre de gestion','Cierre de gestion anual',NULL,12,31),
(9006,'Auditoria interna','Revision de procesos internos',9005,12,10),
(9007,'Pago de aguinaldo','Pago de aguinaldo de fin de gestion',9004,12,20),
(9008,'Renovacion de contratos','Renovacion de contratos laborales',9004,1,5),
(9009,'Declaracion RC-IVA','Declaracion de RC-IVA de dependientes',9002,12,15),
(9010,'Actualizacion de matricula','Actualizacion matricula de comercio',9005,3,31);

INSERT INTO `activos` (`idactivos`,`idempresa`,`idclaActivos`,`iddistamb`,`idarea`,`clase`,`codigo`,`descripcion`,`unidad`,`cantidad`,`responsable`,`fechaCompra`,`ufv`,`costoTotal`,`costoNeto`,`tipoRegistro`,`estado`,`garantia`,`bienDepresiable`,`numeroComponentes`,`datosAdicionales`) VALUES
(9001,9001,1,9001,9001,'Muebles','ACT-001','Escritorio ejecutivo','Pieza',1,'Juan Perez','2022-01-10',2.35000,900.000,900.000,'Compra','Activo','NO','SI',1,'Sin datos adicionales'),
(9002,9002,1,9002,9002,'Equipo','ACT-002','Laptop Dell','Pieza',1,'Maria Rodriguez','2022-01-10',2.35000,6500.000,6500.000,'Compra','Activo','SI','SI',1,'Sin datos adicionales'),
(9003,9003,1,9003,9003,'Vehiculo','ACT-003','Camioneta Toyota','Pieza',1,'Luis Gutierrez','2019-09-01',2.30000,180000.000,180000.000,'Compra','Activo','NO','SI',1,'Sin datos adicionales'),
(9004,9004,1,9004,9004,'Maquinaria','ACT-004','Montacargas','Pieza',1,'Ana Condori','2018-04-04',2.28000,95000.000,95000.000,'Compra','Activo','NO','SI',1,'Sin datos adicionales'),
(9005,9005,1,9005,9005,'Edificacion','ACT-005','Ampliacion de hotel','Global',1,'Roberto Quispe','2020-06-15',2.29000,250000.000,250000.000,'Construccion','Activo','NO','SI',1,'Sin datos adicionales'),
(9006,9006,1,9006,9006,'Herramientas','ACT-006','Juego de herramientas','Set',1,'Veronica Flores','2021-03-03',2.32000,3500.000,3500.000,'Compra','Activo','SI','SI',1,'Sin datos adicionales'),
(9007,9007,1,9007,9007,'Equipo','ACT-007','Tractor agricola','Pieza',1,'Edgar Copa','2020-10-10',2.31000,120000.000,120000.000,'Compra','Activo','SI','SI',1,'Sin datos adicionales'),
(9008,9008,1,9008,9008,'Maquinaria','ACT-008','Maquina de coser industrial','Pieza',3,'Daniela Mamani','2021-07-07',2.33000,4500.000,13500.000,'Compra','Activo','SI','SI',1,'Sin datos adicionales'),
(9009,9009,1,9009,9009,'Equipo','ACT-009','Equipo de limpieza','Set',2,'Sergio Soto','2022-02-02',2.35000,1200.000,2400.000,'Compra','Activo','NO','SI',1,'Sin datos adicionales'),
(9010,9010,1,9010,9010,'Equipo','ACT-010','Refrigerador farmaceutico','Pieza',1,'Fabiola Torrez','2023-01-15',2.36000,8000.000,8000.000,'Compra','Activo','SI','SI',1,'Sin datos adicionales');
 
INSERT INTO `distamb` (`intdistAmb`,`idarea`,`descripcion`) VALUES
(9001,9001,'Distribucion ambiente administracion'),
(9002,9002,'Distribucion ambiente contabilidad'),
(9003,9003,'Distribucion ambiente ventas'),
(9004,9004,'Distribucion ambiente almacen'),
(9005,9005,'Distribucion ambiente RRHH'),
(9006,9006,'Distribucion ambiente sistemas'),
(9007,9007,'Distribucion ambiente logistica'),
(9008,9008,'Distribucion ambiente produccion'),
(9009,9009,'Distribucion ambiente marketing'),
(9010,9010,'Distribucion ambiente legal');

INSERT INTO `datosfactura` (`idpersona`,`nitci`,`razonsocial`) VALUES
(9001,'9001001','Juan Perez Lopez'),(9002,'9001002','Maria Rodriguez Vargas'),
(9003,'9001003','Luis Gutierrez Mamani'),(9004,'9001004','Ana Condori Quispe'),
(9005,'9001005','Roberto Quispe Choque'),(9006,'9001006','Veronica Flores Sarmiento'),
(9007,'9001007','Edgar Copa Huanca'),(9008,'9001008','Daniela Mamani Rojas'),
(9009,'9001009','Sergio Soto Vaca'),(9010,'9001010','Fabiola Torrez Delgado');
 
INSERT INTO `valor` (`idpocentaje`,`nombre`,`valor`,`fecha`,`responsable`,`estado`) VALUES
(9001,'IVA','13','2026-01-01',9001,1),
(9002,'IT','3','2026-01-01',9002,1),
(9003,'RC-IVA','13','2026-01-01',9003,1),
(9004,'IUE','25','2026-01-01',9004,1),
(9005,'ICE','10','2026-01-01',9005,1),
(9006,'IEHD','5','2026-01-01',9006,1),
(9007,'IPJ','2','2026-01-01',9007,1),
(9008,'Comision Base','150','2026-01-01',9008,1),
(9009,'UFV Referencial','2.35000','2026-01-01',9009,1),
(9010,'Tasa Cambio','6.96','2026-01-01',9010,1);

INSERT INTO `trans_tipo` (`id`,`descripcion`,`cod`,`estado`,`grupo`) VALUES
(9001,'Vivienda',1,1,1),(9002,'Comercial',2,1,1),(9003,'Industrial',3,1,1),
(9004,'Recursos propios',1,1,2),(9005,'Credito bancario',2,1,2),(9006,'Sociedad simple',1,1,3),
(9007,'Sociedad accidental',2,1,3),(9008,'Mensual',1,1,4),(9009,'Quincenal',2,1,4),
(9010,'Anual',3,1,4);

INSERT INTO `trans_construccion` (`id`,`nit`,`sociedadaccidentada`,`numtestimonio`,`fechasuscripcion`,`razonsocial`,`nitsocios`,`nidentificacion`,`ncontrato`,`fechacontrato`,`importetotal`,`tipoconstruccion`,`destino`,`tiempo`,`periodoplanilla`,`descripcionperiodo`,`financiamiento`,`nombreentidad`,`nombrepropietario`,`nitpro`,`nombreinmueble`,`departmento`,`municipio`,`ciudad`,`direccion`,`permiso`,`fechaaprobacion`,`totalmetros2`,`costou`,`estado`,`user`,`idempresa`,`created_at`,`updated_at`) VALUES
(9001,10000003,9006,'T-9001','2022-01-10','Constructora Illimani Ltda',10000003,1,'C-9001','2022-01-15',500000.00,9002,9001,12,9008,'Mensual',9004,NULL,'Propietario 1','9001001','Edificio Central','La Paz','La Paz','La Paz','Calle 1 #100','P-9001','2022-02-01','500',1000.00,1,9003,9003,'2022-01-15','2022-01-15'),
(9002,10000003,9006,'T-9002','2022-03-10','Constructora Illimani Ltda',10000003,2,'C-9002','2022-03-15',300000.00,9001,9001,8,9009,'Quincenal',9005,'Banco Union','Propietario 2','9001002','Casa Familiar','La Paz','El Alto','El Alto','Calle 2 #200','P-9002','2022-04-01','300',950.00,1,9003,9003,'2022-03-15','2022-03-15'),
(9003,10000003,9007,'T-9003','2022-05-10','Constructora Illimani Ltda',10000003,3,'C-9003','2022-05-15',700000.00,9003,9002,18,9010,'Anual',9004,NULL,'Propietario 3','9001003','Planta Industrial','Cochabamba','Cercado','Cochabamba','Av. 3 #300','P-9003','2022-06-01','700',1100.00,1,9003,9003,'2022-05-15','2022-05-15'),
(9004,10000003,9006,'T-9004','2022-07-10','Constructora Illimani Ltda',10000003,4,'C-9004','2022-07-15',450000.00,9002,9001,10,9008,'Mensual',9005,'Banco Mercantil','Propietario 4','9001004','Edificio Norte','Santa Cruz','Santa Cruz','Santa Cruz','Av. 4 #400','P-9004','2022-08-01','450',980.00,1,9003,9003,'2022-07-15','2022-07-15'),
(9005,10000003,9007,'T-9005','2022-09-10','Constructora Illimani Ltda',10000003,5,'C-9005','2022-09-15',600000.00,9001,9001,14,9009,'Quincenal',9004,NULL,'Propietario 5','9001005','Casa de Campo','Tarija','Tarija','Tarija','Calle 5 #500','P-9005','2022-10-01','600',1000.00,1,9003,9003,'2022-09-15','2022-09-15'),
(9006,10000003,9006,'T-9006','2023-01-10','Constructora Illimani Ltda',10000003,6,'C-9006','2023-01-15',350000.00,9002,9002,9,9008,'Mensual',9005,'Banco BNB','Propietario 6','9001006','Local Comercial','Oruro','Oruro','Oruro','Calle 6 #600','P-9006','2023-02-01','350',960.00,1,9003,9003,'2023-01-15','2023-01-15'),
(9007,10000003,9007,'T-9007','2023-03-10','Constructora Illimani Ltda',10000003,7,'C-9007','2023-03-15',800000.00,9003,9002,20,9010,'Anual',9004,NULL,'Propietario 7','9001007','Nave Industrial','Potosi','Potosi','Potosi','Av. 7 #700','P-9007','2023-04-01','800',1120.00,1,9003,9003,'2023-03-15','2023-03-15'),
(9008,10000003,9006,'T-9008','2023-05-10','Constructora Illimani Ltda',10000003,8,'C-9008','2023-05-15',400000.00,9001,9001,11,9009,'Quincenal',9005,'Banco Union','Propietario 8','9001008','Casa Duplex','La Paz','La Paz','La Paz','Calle 8 #800','P-9008','2023-06-01','400',990.00,1,9003,9003,'2023-05-15','2023-05-15'),
(9009,10000003,9007,'T-9009','2023-07-10','Constructora Illimani Ltda',10000003,9,'C-9009','2023-07-15',550000.00,9002,9001,13,9008,'Mensual',9004,NULL,'Propietario 9','9001009','Edificio Sur','Chuquisaca','Sucre','Sucre','Calle 9 #900','P-9009','2023-08-01','550',1010.00,1,9003,9003,'2023-07-15','2023-07-15'),
(9010,10000003,9006,'T-9010','2023-09-10','Constructora Illimani Ltda',10000003,10,'C-9010','2023-09-15',650000.00,9003,9002,16,9010,'Anual',9005,'Banco Fassil','Propietario 10','9001010','Complejo Comercial','Beni','Trinidad','Trinidad','Calle 10 #1000','P-9010','2023-10-01','650',1080.00,1,9003,9003,'2023-09-15','2023-09-15');

INSERT INTO `trans_inmueble` (`id`,`nidentificacion`,`nit`,`nombre`,`periodoplanillaIni`,`periodoplanillafin`,`nplanilla`,`descripcion`,`unidad`,`cantacu`,`cantconsp`,`cantconsa`,`costomatacuant`,`costomatper`,`costomatacu`,`costomanoper`,`costomanoactper`,`costomanoacuact`,`gastoindirectoperant`,`gastoindirectoperact`,`gastoindirectoacu_h_peract`,`costototal`,`estado`,`user`,`created_at`,`updated_at`,`idempresa`) VALUES
(9001,1,10000003,'Avance Obra 1','2022-01-01','2022-01-31','PL-9001','Avance de obra enero','m2',100.00,50.00,50.00,25000.00,12500.00,37500.00,10000.00,10000.00,20000.00,2000.00,2000.00,4000.00,61500.00,1,9003,'2022-01-31','2022-01-31',9003),
(9002,2,10000003,'Avance Obra 2','2022-02-01','2022-02-28','PL-9002','Avance de obra febrero','m2',150.00,50.00,100.00,37500.00,12500.00,50000.00,10000.00,10000.00,30000.00,2000.00,2000.00,6000.00,86000.00,1,9003,'2022-02-28','2022-02-28',9003),
(9003,3,10000003,'Avance Obra 3','2022-03-01','2022-03-31','PL-9003','Avance de obra marzo','m2',200.00,50.00,150.00,50000.00,12500.00,62500.00,10000.00,10000.00,40000.00,2000.00,2000.00,8000.00,110500.00,1,9003,'2022-03-31','2022-03-31',9003),
(9004,4,10000003,'Avance Obra 4','2022-04-01','2022-04-30','PL-9004','Avance de obra abril','m2',250.00,50.00,200.00,62500.00,12500.00,75000.00,10000.00,10000.00,50000.00,2000.00,2000.00,10000.00,135000.00,1,9003,'2022-04-30','2022-04-30',9003),
(9005,5,10000003,'Avance Obra 5','2022-05-01','2022-05-31','PL-9005','Avance de obra mayo','m2',300.00,50.00,250.00,75000.00,12500.00,87500.00,10000.00,10000.00,60000.00,2000.00,2000.00,12000.00,159500.00,1,9003,'2022-05-31','2022-05-31',9003),
(9006,6,10000003,'Avance Obra 6','2022-06-01','2022-06-30','PL-9006','Avance de obra junio','m2',350.00,50.00,300.00,87500.00,12500.00,100000.00,10000.00,10000.00,70000.00,2000.00,2000.00,14000.00,184000.00,1,9003,'2022-06-30','2022-06-30',9003),
(9007,7,10000003,'Avance Obra 7','2022-07-01','2022-07-31','PL-9007','Avance de obra julio','m2',400.00,50.00,350.00,100000.00,12500.00,112500.00,10000.00,10000.00,80000.00,2000.00,2000.00,16000.00,208500.00,1,9003,'2022-07-31','2022-07-31',9003),
(9008,8,10000003,'Avance Obra 8','2022-08-01','2022-08-31','PL-9008','Avance de obra agosto','m2',450.00,50.00,400.00,112500.00,12500.00,125000.00,10000.00,10000.00,90000.00,2000.00,2000.00,18000.00,233000.00,1,9003,'2022-08-31','2022-08-31',9003),
(9009,9,10000003,'Avance Obra 9','2022-09-01','2022-09-30','PL-9009','Avance de obra septiembre','m2',500.00,50.00,450.00,125000.00,12500.00,137500.00,10000.00,10000.00,100000.00,2000.00,2000.00,20000.00,257500.00,1,9003,'2022-09-30','2022-09-30',9003),
(9010,10,10000003,'Avance Obra 10','2022-10-01','2022-10-31','PL-9010','Avance de obra octubre','m2',550.00,50.00,500.00,137500.00,12500.00,150000.00,10000.00,10000.00,110000.00,2000.00,2000.00,22000.00,282000.00,1,9003,'2022-10-31','2022-10-31',9003);

INSERT INTO `hotelera_actividad` (`id`,`nit`,`casamatriz`,`razonsocial`,`nombrecomercial`,`direccion`,`tipoestablecimiento`,`descripciontipoestablecimiento`,`categoria`,`nthabitaciones`,`nhabitacionessim`,`nhabitacionesdob`,`nhabitacionestri`,`nhabitacionescua`,`nhabitacionesmat`,`nsuites`,`ndepartamentos`,`ncabanas`,`estado`,`idusuario`,`created_at`,`updated_at`) VALUES
(9001,10000005,'Hotel Potosi SA','Hotel Potosi SA','Hotel Potosi','Av. Camacho 500',1,'Hotel',3,50,10,20,10,5,3,2,0,0,1,9005,'2026-01-01','2026-01-01'),
(9002,10000005,'Hotel Potosi SA','Hotel Potosi SA','Hostal Anexo','Calle Anexo 10',2,'Hostal',2,20,8,8,3,1,0,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9003,10000005,'Hotel Potosi SA','Hotel Potosi SA','Alojamiento Sur','Calle Sur 20',3,'Alojamiento',1,15,10,3,2,0,0,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9004,10000005,'Hotel Potosi SA','Hotel Potosi SA','Apart Hotel Norte','Calle Norte 30',4,'Apart Hotel',3,10,0,0,0,0,0,2,8,0,1,9005,'2026-01-01','2026-01-01'),
(9005,10000005,'Hotel Potosi SA','Hotel Potosi SA','Cabanas del Lago','Zona Lago',5,'Cabanas',3,8,0,0,0,0,0,0,0,8,1,9005,'2026-01-01','2026-01-01'),
(9006,10000005,'Hotel Potosi SA','Hotel Potosi SA','Hotel Plaza','Plaza Central',1,'Hotel',4,60,15,25,15,3,2,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9007,10000005,'Hotel Potosi SA','Hotel Potosi SA','Residencial Andina','Calle Andina 40',2,'Residencial',2,25,10,10,4,1,0,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9008,10000005,'Hotel Potosi SA','Hotel Potosi SA','Hostal Colonial','Calle Colonial 50',2,'Hostal',2,18,8,7,2,1,0,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9009,10000005,'Hotel Potosi SA','Hotel Potosi SA','Hotel Boutique','Calle Boutique 60',1,'Hotel',5,12,0,0,0,0,12,0,0,0,1,9005,'2026-01-01','2026-01-01'),
(9010,10000005,'Hotel Potosi SA','Hotel Potosi SA','Departamentos Turisticos','Calle Turistica 70',4,'Apart Hotel',3,6,0,0,0,0,0,0,6,0,1,9005,'2026-01-01','2026-01-01');
 
INSERT INTO `tbaux` (`id`,`idusu`,`empresa`) VALUES
(9001,9001,9001),(9002,9002,9002),(9003,9003,9003),(9004,9004,9004),
(9005,9005,9005),(9006,9006,9006),(9007,9007,9007),(9008,9008,9008),
(9009,9009,9009),(9010,9010,9010);

INSERT INTO `cp_cierre` (`id_cierre`,`fecha_cierre`,`fecha_inicio`,`saldo`,`id_empresa`,`id_usuario`,`estado`,`activo`,`gestion`) VALUES
(9001,'2026-12-31','2026-01-01',0.00000,9001,9001,1,1,2026),
(9002,'2026-12-31','2026-01-01',0.00000,9002,9002,1,1,2026),
(9003,'2026-12-31','2026-01-01',0.00000,9003,9003,1,1,2026),
(9004,'2026-12-31','2026-01-01',0.00000,9004,9004,1,1,2026),
(9005,'2026-12-31','2026-01-01',0.00000,9005,9005,1,1,2026),
(9006,'2026-12-31','2026-01-01',0.00000,9006,9006,1,1,2026),
(9007,'2026-12-31','2026-01-01',0.00000,9007,9007,1,1,2026),
(9008,'2026-12-31','2026-01-01',0.00000,9008,9008,1,1,2026),
(9009,'2026-12-31','2026-01-01',0.00000,9009,9009,1,1,2026),
(9010,'2026-12-31','2026-01-01',0.00000,9010,9010,1,1,2026);
 
INSERT INTO `cp_sueldos_salarios` (`id_salario`,`mes`,`sueldo`,`cns`,`afp`,`aguinaldo`,`indeminizacion`,`haberbasico`,`afp_patronal`,`fecha_dev`,`fecha_pago`,`id_empresa`,`id_usuario`,`fecha_mod`,`anio`,`estado`,`num`) VALUES
(9001,1,15000.00,1500.00,1831.50,1250.00,1250.00,15000.00,556.50,'2026-01-31','2026-02-05',9001,9001,'2026-02-05',2026,1,1),
(9002,2,8000.00,800.00,976.80,666.40,666.40,8000.00,296.80,'2026-02-28','2026-03-05',9002,9002,'2026-03-05',2026,1,1),
(9003,3,4500.00,450.00,549.45,374.85,374.85,4500.00,166.95,'2026-03-31','2026-04-05',9003,9003,'2026-04-05',2026,1,1),
(9004,4,7500.00,750.00,915.75,624.75,624.75,7500.00,278.25,'2026-04-30','2026-05-05',9004,9004,'2026-05-05',2026,1,1),
(9005,5,3500.00,350.00,427.35,291.55,291.55,3500.00,129.85,'2026-05-31','2026-06-05',9005,9005,'2026-06-05',2026,1,1),
(9006,6,7000.00,700.00,854.70,583.10,583.10,7000.00,259.70,'2026-06-30','2026-07-05',9006,9006,'2026-07-05',2026,1,1),
(9007,7,4000.00,400.00,488.40,333.20,333.20,4000.00,148.40,'2026-07-31','2026-08-05',9007,9007,'2026-08-05',2026,1,1),
(9008,8,7200.00,720.00,879.12,599.76,599.76,7200.00,267.12,'2026-08-31','2026-09-05',9008,9008,'2026-09-05',2026,1,1),
(9009,9,6000.00,600.00,732.60,499.80,499.80,6000.00,222.60,'2026-09-30','2026-10-05',9009,9009,'2026-10-05',2026,1,1),
(9010,10,1500.00,150.00,183.15,124.95,124.95,1500.00,55.65,'2026-10-31','2026-11-05',9010,9010,'2026-11-05',2026,1,1);

INSERT INTO `cp_texto_comprobantes` (`id_texto`,`texto`,`estado`) VALUES
(9001,'Por concepto de pago de sueldo',1),
(9002,'Por concepto de pago a proveedores',1),
(9003,'Por concepto de compra de activos',1),
(9004,'Por concepto de pago de servicios basicos',1),
(9005,'Por concepto de pago de alquileres',1),
(9006,'Por concepto de pago de comisiones',1),
(9007,'Por concepto de reembolso de gastos',1),
(9008,'Por concepto de pago de impuestos',1),
(9009,'Por concepto de deposito bancario',1),
(9010,'Por concepto de otros gastos',1);

INSERT INTO `cp_valores` (`id_valorsalarios`,`cns`,`afp`,`aguinaldo`,`indeminizacion`,`afp_patronal`,`id_empresa`,`id_usuario`,`estado`) VALUES
(9001,10.00000,12.21000,8.33000,8.33000,3.71000,9001,9001,1),
(9002,10.00000,12.21000,8.33000,8.33000,3.71000,9002,9002,1),
(9003,10.00000,12.21000,8.33000,8.33000,3.71000,9003,9003,1),
(9004,10.00000,12.21000,8.33000,8.33000,3.71000,9004,9004,1),
(9005,10.00000,12.21000,8.33000,8.33000,3.71000,9005,9005,1),
(9006,10.00000,12.21000,8.33000,8.33000,3.71000,9006,9006,1),
(9007,10.00000,12.21000,8.33000,8.33000,3.71000,9007,9007,1),
(9008,10.00000,12.21000,8.33000,8.33000,3.71000,9008,9008,1),
(9009,10.00000,12.21000,8.33000,8.33000,3.71000,9009,9009,1),
(9010,10.00000,12.21000,8.33000,8.33000,3.71000,9010,9010,1);

INSERT INTO `cruge_authitem` (`name`,`type`,`description`) VALUES
('admin',2,'Administrador del sistema'),
('contador',2,'Rol de contador'),
('gerente',2,'Rol de gerente'),
('usuario',2,'Rol de usuario basico'),
('supervisor',2,'Rol de supervisor'),
('auditor',2,'Rol de auditor'),
('rrhh',2,'Rol de recursos humanos'),
('ventas',2,'Rol de ventas'),
('compras',2,'Rol de compras'),
('invitado',2,'Rol de invitado');
 
INSERT INTO `cruge_authassignment` (`userid`,`itemname`) VALUES
(9001,'admin'),(9002,'contador'),(9003,'gerente'),(9004,'usuario'),
(9005,'supervisor'),(9006,'auditor'),(9007,'rrhh'),(9008,'ventas'),
(9009,'compras'),(9010,'invitado');

INSERT INTO `cruge_authitemchild` (`parent`,`child`) VALUES
('admin','contador'),('admin','gerente'),('gerente','supervisor'),
('supervisor','auditor'),('contador','rrhh'),('gerente','ventas'),
('gerente','compras'),('admin','usuario'),('usuario','invitado'),
('supervisor','ventas');

INSERT INTO `cruge_field` (`idfield`,`fieldname`,`longname`,`position`,`required`,`fieldtype`,`fieldsize`,`maxlength`,`showinreports`) VALUES
(9001,'telefono','Telefono',1,0,1,20,45,1),
(9002,'direccion','Direccion',2,0,1,30,45,1),
(9003,'cargo','Cargo',3,1,1,20,45,1),
(9004,'ci','Carnet de Identidad',4,1,1,15,20,1),
(9005,'correo','Correo Electronico',5,1,1,30,45,1),
(9006,'nacionalidad','Nacionalidad',6,0,1,20,30,0),
(9007,'fechanac','Fecha de Nacimiento',7,0,2,15,10,0),
(9008,'sexo','Sexo',8,0,3,5,1,0),
(9009,'area','Area',9,0,1,20,45,1),
(9010,'estado','Estado',10,0,3,5,1,0);

INSERT INTO `cruge_fieldvalue` (`idfieldvalue`,`iduser`,`idfield`,`value`) VALUES
(9001,9001,9001,'70009001'),(9002,9002,9002,'Calle Comercio 200'),
(9003,9003,9003,'Auxiliar Contable'),(9004,9004,9004,'9001004'),
(9005,9005,9005,'rquispe@dyj.com'),(9006,9006,9006,'Boliviana'),
(9007,9007,9007,'1996-08-18'),(9008,9008,9008,'F'),
(9009,9009,9009,'Marketing'),(9010,9010,9010,'Activo');

INSERT INTO `cruge_session` (`idsession`,`iduser`,`created`,`expire`,`status`,`ipaddress`,`usagecount`,`lastusage`) VALUES
(9001,9001,1750000001,1750003601,1,'192.168.1.10',5,1750003000),
(9002,9002,1750000002,1750003602,1,'192.168.1.11',3,1750003100),
(9003,9003,1750000003,1750003603,0,'192.168.1.12',7,1750003200),
(9004,9004,1750000004,1750003604,1,'192.168.1.13',2,1750003300),
(9005,9005,1750000005,1750003605,0,'192.168.1.14',4,1750003400),
(9006,9006,1750000006,1750003606,1,'192.168.1.15',1,1750003500),
(9007,9007,1750000007,1750003607,1,'192.168.1.16',6,1750003600),
(9008,9008,1750000008,1750003608,0,'192.168.1.17',0,NULL),
(9009,9009,1750000009,1750003609,1,'192.168.1.18',2,1750003700),
(9010,9010,1750000010,1750003610,1,'192.168.1.19',3,1750003800);

INSERT INTO `cruge_system` (`idsystem`,`name`,`largename`,`sessionmaxdurationmins`,`sessionmaxsameipconnections`,`sessionreusesessions`,`registerusingcaptcha`,`registerusingterms`,`registerusingactivation`,`registrationonlogin`) VALUES
(9001,'dyjdb','Sistema de Control Fiscal DYJ',30,10,1,0,0,1,1);

SET FOREIGN_KEY_CHECKS = 1;