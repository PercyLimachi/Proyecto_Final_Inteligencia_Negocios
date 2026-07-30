from pyspark.sql import SparkSession
from pyspark.sql.functions import sum
import os
os.environ["PYSPARK_PYTHON"] = r"C:\Users\pc\AppData\Local\Programs\Python\Python312\python.exe"
os.environ["PYSPARK_DRIVER_PYTHON"] = r"C:\Users\pc\AppData\Local\Programs\Python\Python312\python.exe"
from pyspark.sql.functions import col
from pyspark.sql.functions import when
from delta.tables import DeltaTable
from pyspark.sql.functions import avg,count
from pyspark.ml.feature import StringIndexer
from pyspark.ml.feature import OneHotEncoder
from pyspark.ml.feature import VectorAssembler
from pyspark.ml import Pipeline
from pyspark.ml.clustering import KMeans 
packages = ",".join([
    "io.delta:delta-spark_2.13:4.3.1",
    "com.mysql:mysql-connector-j:9.3.0",
])
#inicio de sesion con spark
spark = SparkSession.builder\
        .appName("ProyectoFinal")\
        .config("spark.jars.packages",packages)\
        .config(
            "spark.sql.extensions",
            "io.delta.sql.DeltaSparkSessionExtension"
        )\
        .config("spark.pyspark.python", "python")\
        .config("spark.pyspark.driver.python", "python")\
        .config(
            "spark.sql.catalog.spark_catalog",
            "org.apache.spark.sql.delta.catalog.DeltaCatalog",
        )\
        .getOrCreate()

#conectar a mysql
jdbc_url = "jdbc:mysql://localhost:3306/dyjdb"
properties = {
    "user":"root",
    "password":"percy123",
    "driver":"com.mysql.cj.jdbc.Driver",
}
import os
directorios = [
    "lakehouse/bronze",
    "lakehouse/silver",
    "lakehouse/gold"
]
for carpeta in directorios:
    os.makedirs(carpeta, exist_ok=True)
empresa = spark.read.jdbc(
    url=jdbc_url,
    table="empresa",
    properties=properties
)

empresa.show()
compra = spark.read.jdbc(
    url=jdbc_url,
    table="compra",
    properties=properties
)

compraestandar = spark.read.jdbc(
    url=jdbc_url,
    table="compraestandar",
    properties=properties
)

bancarizacion = spark.read.jdbc(
    url=jdbc_url,
    table="bancarizacion",
    properties=properties
)

control_registros = spark.read.jdbc(
    url=jdbc_url,
    table="control_registros",
    properties=properties
)

control_periodos = spark.read.jdbc(
    url=jdbc_url,
    table="control_periodos",
    properties=properties
)

planillas = spark.read.jdbc(
    url=jdbc_url,
    table="cp_sueldos_salarios",
    properties=properties
)
activos = spark.read.jdbc(
    url=jdbc_url,
    table="activos",
    properties=properties
)
empresa.printSchema()
compra.printSchema()
compraestandar.printSchema()
empresa.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/empresa")

compra.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/compra")
compraestandar.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/compraestandar")
bancarizacion.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/bancarizacion")
control_registros.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/control_registros")
control_periodos.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/control_periodos")
planillas.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/planillas")
activos.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/bronze/activos")
empresaBronze = spark.read.format("delta").load(
    "lakehouse/bronze/empresa"
)
empresaBronze.show()
compraBronze = spark.read.format("delta").load(
    "lakehouse/bronze/compraestandar"
)
compraBronze.show(10)
tabla = DeltaTable.forPath(
    spark,
    "lakehouse/bronze/empresa"
)
tabla.history().show(truncate=False)
########################SILVER#####################
from pyspark.sql.functions import col, when
from pyspark.sql.types import DoubleType, DateType

empresa = spark.read.format("delta").load("lakehouse/bronze/empresa")
compra = spark.read.format("delta").load("lakehouse/bronze/compra")
compraestandar = spark.read.format("delta").load("lakehouse/bronze/compraestandar")
bancarizacion = spark.read.format("delta").load("lakehouse/bronze/bancarizacion")
control_registros = spark.read.format("delta").load("lakehouse/bronze/control_registros")
control_periodos = spark.read.format("delta").load("lakehouse/bronze/control_periodos")
planillas = spark.read.format("delta").load("lakehouse/bronze/planillas")
activos = spark.read.format("delta").load("lakehouse/bronze/activos")
empresa = empresa.dropDuplicates()
empresa = empresa.fillna({
    "nombre": "SIN NOMBRE",
    "direccion": "SIN DIRECCION"
})
empresa.show()
compraestandar = compraestandar.dropDuplicates()
compraestandar = compraestandar.filter(
    col("numfact").isNotNull()
)
compraestandar = compraestandar.withColumn(
    "fechaProv",
    col("fechaProv").cast(DateType())
)
compraestandar = compraestandar.withColumn(
    "importetotal",
    col("importetotal").cast(DoubleType())
)
bancarizacion = bancarizacion.dropDuplicates()
bancarizacion = bancarizacion.fillna({
    "monto":0,
    "montoPago":0,
    "montoAcumulado":0
})
bancarizacion = bancarizacion.withColumn(
    "monto",
    col("monto").cast(DoubleType())
)
control_registros = control_registros.dropDuplicates()
control_registros = control_registros.fillna({
    "iva":0,
    "it":0,
    "saldo_iva":0,
    "saldo_iue":0
})
planillas = planillas.dropDuplicates()
planillas = planillas.fillna({
    "sueldo":0,
    "afp":0,
    "cns":0,
    "aguinaldo":0,
    "indeminizacion":0
})
activos = activos.dropDuplicates()

activos = activos.fillna({
    "costoTotal":0,
    "costoNeto":0,
    "cantidad":0
})
empresa.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/empresa")
compra.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/compra")
compraestandar.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/compraestandar")
bancarizacion.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/bancarizacion")
control_registros.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/control_registros")
control_periodos.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/control_periodos")
planillas.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/planillas")
activos.write.format("delta") \
    .mode("overwrite") \
    .save("lakehouse/silver/activos")
empresaSilver = spark.read.format("delta").load(
    "lakehouse/silver/empresa"
)
empresaSilver.show()
compraSilver = spark.read.format("delta").load(
    "lakehouse/silver/compraestandar"
)
compraSilver.show()
##############################GOLD#########################
from pyspark.sql.functions import (
    col,
    sum,
    count,
    year,
    month
)
empresa = spark.read.format("delta").load("lakehouse/silver/empresa")
compraestandar = spark.read.format("delta").load("lakehouse/silver/compraestandar")
bancarizacion = spark.read.format("delta").load("lakehouse/silver/bancarizacion")
control_registros = spark.read.format("delta").load("lakehouse/silver/control_registros")
control_periodos = spark.read.format("delta").load("lakehouse/silver/control_periodos")
planillas = spark.read.format("delta").load("lakehouse/silver/planillas")
activos = spark.read.format("delta").load("lakehouse/silver/activos")
comprasGold = compraestandar \
    .groupBy(
        year("fechaProv").alias("gestion"),
        month("fechaProv").alias("mes")
    ) \
    .agg(
        sum("importetotal").alias("total_compras"),
        sum("creditoFiscal").alias("credito_fiscal"),
        sum("importeICE").alias("total_ice"),
        count("numfact").alias("cantidad_facturas")
    )
comprasGold.show()
comprasGold.write \
    .format("delta") \
    .mode("overwrite") \
    .save("lakehouse/gold/dashboard_compras")

bancarizacionGold = bancarizacion \
    .groupBy(
        "anio",
        "mes"
    ) \
    .agg(
        sum("monto").alias("monto_total"),
        sum("montoPago").alias("monto_pagado"),
        sum("montoAcumulado").alias("monto_acumulado"),
        count("*").alias("operaciones")
    )
bancarizacionGold.show()
bancarizacionGold.write \
    .format("delta") \
    .mode("overwrite") \
    .save("lakehouse/gold/dashboard_bancarizacion")
tributos = control_registros.join(
    control_periodos,
    "idperiodo"
)
tributosGold = tributos \
    .groupBy(
        "gestion",
        "mes"
    ) \
    .agg(
        sum("ventas").alias("ventas"),
        sum("compras").alias("compras"),
        sum("iva").alias("iva"),
        sum("it").alias("it"),
        sum("saldo_iva").alias("saldo_iva"),
        sum("saldo_iue").alias("saldo_iue")
    )
tributosGold.show()
tributosGold.write \
    .format("delta") \
    .mode("overwrite") \
    .save("lakehouse/gold/dashboard_tributos")

planillasGold = planillas \
    .groupBy(
        "anio",
        "mes"
    ) \
    .agg(
        sum("sueldo").alias("total_sueldos"),
        sum("afp").alias("total_afp"),
        sum("cns").alias("total_cns"),
        sum("aguinaldo").alias("total_aguinaldo"),
        sum("indeminizacion").alias("total_indemnizacion")
    )
planillasGold.show()
planillasGold.write \
    .format("delta") \
    .mode("overwrite") \
    .save("lakehouse/gold/dashboard_planillas")

activosGold = activos \
    .groupBy(
        "idempresa"
    ) \
    .agg(
        count("idactivos").alias("cantidad_activos"),
        sum("costoTotal").alias("valor_compra"),
        sum("costoNeto").alias("valor_neto")
    )
activosGold = activosGold.join(
    empresa,
    "idempresa",
    "left"
)
activosGold = activosGold.select(
    "nombre",
    "cantidad_activos",
    "valor_compra",
    "valor_neto"
)
activosGold.show()

activosGold.write \
    .format("delta") \
    .mode("overwrite") \
    .save("lakehouse/gold/dashboard_activos")

spark.read.format("delta") \
    .load("lakehouse/gold/dashboard_compras") \
    .show()
spark.read.format("delta") \
    .load("lakehouse/gold/dashboard_tributos") \
    .show()
spark.read.format("delta") \
    .load("lakehouse/gold/dashboard_bancarizacion") \
    .show()
spark.read.format("delta") \
    .load("lakehouse/gold/dashboard_planillas") \
    .show()
spark.read.format("delta") \
    .load("lakehouse/gold/dashboard_activos") \
    .show()
