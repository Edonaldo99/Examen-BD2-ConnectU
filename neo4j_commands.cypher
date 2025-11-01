// --- EXAMEN PARCIAL BD II: MODELADO CONNECTU (PARTE II.A) ---

// 1. CREACIÓN DE NODOS (Entidades)
CREATE (e1:Estudiante {nombre: 'Juan Pérez', matricula: 'A00123', email: 'juan@uni.edu'});
CREATE (e2:Estudiante {nombre: 'María López', matricula: 'A00456', email: 'maria@uni.edu'});
CREATE (p:Profesor {nombre: 'Carlos García', departamento: 'Sistemas'});
CREATE (c:Curso {titulo: 'Bases de Datos II', codigo: 'DBA201'});
CREATE (g:GrupoDeEstudio {nombre: 'Grupo Cypher Masters', max_miembros: 10});

// 2. CREACIÓN DE RELACIONES (Conexiones)
// Estudiante [:SIGUE] a otro estudiante
MATCH (j:Estudiante {nombre: 'Juan Pérez'}), (m:Estudiante {nombre: 'María López'})
CREATE (j)-[:SIGUE {fecha: date('2025-10-01')}]->(m);

// Estudiante [:RECOMIENDA] un Profesor
MATCH (j:Estudiante {nombre: 'Juan Pérez'}), (p:Profesor {nombre: 'Carlos García'})
CREATE (j)-[:RECOMIENDA]->(p);

// Grupo [:ASOCIADO_A] un Curso
MATCH (g:GrupoDeEstudio {nombre: 'Grupo Cypher Masters'}), (c:Curso {titulo: 'Bases de Datos II'})
CREATE (g)-[:ASOCIADO_A]->(c);

// Estudiantes [:PERTENECE_A] un GrupoDeEstudio
MATCH (j:Estudiante {nombre: 'Juan Pérez'}), (g:GrupoDeEstudio {nombre: 'Grupo Cypher Masters'})
CREATE (j)-[:PERTENECE_A]->(g);

MATCH (m:Estudiante {nombre: 'María López'}), (g:GrupoDeEstudio {nombre: 'Grupo Cypher Masters'})
CREATE (m)-[:PERTENECE_A]->(g);

// 3. CONSULTAS CYPHER (Preguntas del Examen)
// Pregunta 1: Encontrar los compañeros de grupo de 'Juan Pérez'
MATCH (juan:Estudiante {nombre: 'Juan Pérez'})-[:PERTENECE_A]->(g:GrupoDeEstudio)<-[:PERTENECE_A]-(compañero:Estudiante)
WHERE compañero.nombre <> 'Juan Pérez'
RETURN DISTINCT compañero.nombre AS Compañero_De_Grupo, g.nombre AS Nombre_Del_Grupo;

// Pregunta 2: Contar cuántos estudiantes recomiendan al profesor 'Carlos García'
MATCH (e:Estudiante)-[:RECOMIENDA]->(p:Profesor {nombre: 'Carlos García'})
RETURN p.nombre AS Profesor, COUNT(e) AS Total_Recomendaciones;

// Pregunta 3: Obtener los grupos asociados al curso 'Bases de Datos II'
MATCH (c:Curso {titulo: 'Bases de Datos II'})<-[:ASOCIADO_A]-(g:GrupoDeEstudio)
RETURN g.nombre AS Nombre_Del_Grupo, c.titulo AS Curso_Asociado;