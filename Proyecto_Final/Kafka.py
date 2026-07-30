#producer
from kafka import KafkaProducer
from pyspark.sql import SparkSession
import json

packages=",".join([
"com.mysql:mysql-connector-j:9.3.0"
])
spark=SparkSession.builder\
.appName("Producer")\
.config("spark.jars.packages",packages)\
.getOrCreate()
producer=KafkaProducer(
bootstrap_servers=BOOTSTRAP_SERVER,
value_serializer=lambda x: json.dumps(x,default=str).encode("utf-8")
)
compras=spark.read.jdbc(
url=JDBC_URL,
table="compraestandar",
properties=MYSQL
)
for fila in compras.collect():
    producer.send(
        TOPIC,
        fila.asDict()
    )


JDBC_URL = "jdbc:mysql://localhost:3306/contable"
MYSQL = {
    "user":"root",
    "password":"percy123",
    "driver":"com.mysql.cj.jdbc.Driver"
}
BOOTSTRAP_SERVER="localhost:9092"
TOPIC="compras_contables"
producer.flush()
print("Todos los registros enviados.")


#consumer
from kafka import KafkaConsumer
from pyspark.sql import SparkSession
import json
from delta.tables import DeltaTable

packages=",".join([
"io.delta:delta-spark_2.13:4.3.1"
])
spark=SparkSession.builder\
.appName("Consumer")\
.config("spark.jars.packages",packages)\
.config(
"spark.sql.extensions",
"io.delta.sql.DeltaSparkSessionExtension"
)\
.config(
"spark.sql.catalog.spark_catalog",
"org.apache.spark.sql.delta.catalog.DeltaCatalog"
)\
.getOrCreate()
consumer=KafkaConsumer(
TOPIC,
bootstrap_servers=BOOTSTRAP_SERVER,
auto_offset_reset="earliest",
enable_auto_commit=True,
value_deserializer=lambda x: json.loads(x.decode("utf-8"))
)
print("Esperando mensajes...")
for mensaje in consumer:
    compra=mensaje.value
    print(compra)
    df=spark.createDataFrame([compra])
    df.write\
    .format("delta")\
    .mode("append")\
    .save("lakehouse/bronze/compras_stream")
    print("Registro almacenado.")
bronze=spark.read.format("delta").load(
"lakehouse/bronze/compras_stream"
)
bronze=bronze.dropDuplicates()
bronze.write\
.format("delta")\
.mode("overwrite")\
.save("lakehouse/silver/compras_stream")
silver=spark.read.format("delta").load(
"lakehouse/silver/compras_stream"
)
from pyspark.sql.functions import sum,count
gold=silver.groupBy("idempresa")\
.agg(
sum("importetotal").alias("TotalCompras"),
count("*").alias("Facturas")
)
gold.write\
.format("delta")\
.mode("overwrite")\
.save("lakehouse/gold/dashboard_compras")
