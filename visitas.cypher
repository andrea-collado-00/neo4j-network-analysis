// Minutos desde el inicio de la jornada. Usar una base de pruebas vacía.
UNWIND [['A','Norte',0,40],['B','Norte',10,35],['C','Norte',25,50],
        ['D','Norte',50,60],['A','Sur',65,80],['C','Sur',70,85]] AS fila
MERGE (p:DemoVisitante {id:fila[0]})
MERGE (s:DemoSala {id:fila[1]})
MERGE (p)-[:DEMO_VISITA {inicio:fila[2], fin:fila[3]}]->(s);

// Coincidencias únicas por pareja, sumadas entre salas
MATCH (a:DemoVisitante)-[v:DEMO_VISITA]->(s:DemoSala)<-[w:DEMO_VISITA]-(b:DemoVisitante)
WHERE a.id < b.id AND v.inicio < w.fin AND w.inicio < v.fin
WITH a,b,s, CASE WHEN v.fin < w.fin THEN v.fin ELSE w.fin END AS fin,
            CASE WHEN v.inicio > w.inicio THEN v.inicio ELSE w.inicio END AS inicio
RETURN a.id AS primero,b.id AS segundo,count(DISTINCT s) AS salas,sum(fin-inicio) AS minutos
ORDER BY minutos DESC,primero,segundo;

// Visitantes sin coincidencias
MATCH (a:DemoVisitante)
WHERE NOT EXISTS {
 MATCH (a)-[v:DEMO_VISITA]->(:DemoSala)<-[w:DEMO_VISITA]-(b:DemoVisitante)
 WHERE a <> b AND v.inicio < w.fin AND w.inicio < v.fin
}
RETURN a.id AS aislado;
