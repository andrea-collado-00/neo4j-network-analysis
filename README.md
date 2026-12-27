# Neo4j · Coincidencias en espacios compartidos

Modelé seis visitas ficticias a dos salas. A y B coinciden 25 minutos en una sala, A y C suman 25 en dos salas y B y C comparten 10 minutos. D no coincide con nadie.

![Tiempo compartido · minutos](resultados.svg)

## Método y límites

Las relaciones guardan intervalos de tiempo. El orden de identificadores evita contar dos veces cada pareja. Una llegada en el instante de salida no cuenta como coincidencia. El ejemplo supone visitas sin solapamientos por visitante.

## Reproducción

Ejecuta las tres sentencias de visitas.cypher en orden en una base Neo4j de pruebas vacía. La primera crea el grafo con MERGE y puede repetirse.

[Ver código](visitas.cypher) · Adaptación de una práctica del Máster en Inteligencia Artificial y Big Data de IMF.
