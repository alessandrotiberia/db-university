/*
Selezionare tutti gli studenti iscritti al Corso di Laurea in Economia
*/
SELECT *
FROM students
inner join degrees
on students.degree_id = degree_id
where degrees.name = 'corso di laurea in economia';

/*
. Selezionare tutti i Corsi di Laurea Magistrale del Dipartimento di
Neuroscienze
*/
select degrees.name, degrees.level
from degrees
INNER JOIN departments
ON degrees.department_id = department_id
WHERE departments.name = 'Dipartimento di Neuroscienze' AND level = 'magistrale';

/*
3. Selezionare tutti i corsi in cui insegna Fulvio Amato (id=44)
*/
/* Seleziono tutte le colonne dei corsi */
SELECT *
FROM courses
/* Collego la tabella ponte ai corsi */
INNER JOIN course_teacher 
ON courses.id = course_teacher.course_id
/* Collego i docenti alla tabella ponte */
INNER JOIN teachers 
ON course_teacher.teacher_id = teachers.id
/* Filtro per l'id specifico del docente */
WHERE teachers.id = 44;

/*4. Selezionare tutti gli studenti con i dati relativi al corso di laurea a cui
sono iscritti e il relativo dipartimento, in ordine alfabetico per cognome e
nome*/
SELECT students.*, degrees.name AS degree_name, departments.name AS department_name
FROM students
/* Primo join: dagli studenti ai corsi di laurea */
INNER JOIN degrees 
ON students.degree_id = degrees.id
/* Secondo join: dai corsi di laurea ai dipartimenti */
INNER JOIN departments 
ON degrees.department_id = departments.id
/* Ordine alfabetico: prima per cognome, poi per nome in caso di omonimia */
ORDER BY students.surname ASC, students.name ASC;

/*5. Selezionare tutti i corsi di laurea con i relativi corsi e insegnanti*/
SELECT degrees.name AS degree_name, courses.name AS course_name, teachers.name AS teacher_name, teachers.surname AS teacher_surname
FROM degrees
/* Dai corsi di laurea scendo ai singoli corsi */
INNER JOIN courses 
ON degrees.id = courses.degree_id
/* Dai corsi passo alla tabella ponte */
INNER JOIN course_teacher 
ON courses.id = course_teacher.course_id
/* Dalla tabella ponte arrivo ai docenti */
INNER JOIN teachers 
ON course_teacher.teacher_id = teachers.id;

/*6. Selezionare tutti i docenti che insegnano nel Dipartimento di
Matematica (54)*/
SELECT DISTINCT teachers.*
FROM teachers
/* Collego i docenti alla tabella ponte */
INNER JOIN course_teacher 
ON teachers.id = course_teacher.teacher_id
/* Collego la tabella ponte ai corsi */
INNER JOIN courses 
ON course_teacher.course_id = courses.id
/* Collego i corsi ai corsi di laurea */
INNER JOIN degrees 
ON courses.degree_id = degrees.id
/* Collego i corsi di laurea ai dipartimenti */
INNER JOIN departments 
ON degrees.department_id = departments.id
/* Filtro per l'ID del dipartimento richiesto */
WHERE departments.id = 54;

/* 1.Contare quanti iscritti ci sono stati ogni anno */
/* Seleziono l'anno dalla colonna della data di iscrizione e lo rinomino per chiarezza */
SELECT YEAR(enrolment_date) AS anno_iscrizione, 
/* Conto il numero totale di righe per ogni gruppo */
COUNT(*) AS numero_iscritti
FROM students
/* Raggruppo i risultati in base all'anno estratto */
GROUP BY YEAR(enrolment_date)
/* Ordino i risultati in ordine cronologico crescente (dal più vecchio al più recente) */
ORDER BY anno_iscrizione ASC;

/*2. Contare gli insegnanti che hanno l'ufficio nello stesso edificio */
/* Seleziono l'indirizzo dell'ufficio */
SELECT office_address, 
/* Conto quanti docenti ci sono per ogni indirizzo */
COUNT(*) AS numero_insegnanti
FROM teachers
/* Raggruppo i record per indirizzo */
GROUP BY office_address
/* Ordino il risultato in ordine alfabetico per indirizzo */
ORDER BY office_address ASC;
/*3.Calcolare la media dei voti di ogni appello d'esame */
/* Seleziono l'identificativo dell'appello d'esame */
SELECT exam_id, 
/* Calcolo la media dei voti. Uso ROUND per arrotondare a 2 cifre decimali */
ROUND(AVG(vote), 2) AS media_voti
FROM exam_student
/* Raggruppo tutti i voti in base all'ID dell'appello */
GROUP BY exam_id
/* Ordino i risultati partendo dalla media voti più alta */
ORDER BY media_voti DESC;
/*4.Contare quanti corsi di laurea ci sono per ogni dipartimento */
/* Seleziono il nome del dipartimento */
SELECT departments.name AS nome_dipartimento, 
/* Conto l'ID dei corsi di laurea per assicurarmi di contare i corsi effettivi */
COUNT(degrees.id) AS numero_corsi
FROM departments
/* Unisco i corsi di laurea che appartengono al dipartimento */
INNER JOIN degrees 
ON departments.id = degrees.department_id
/* Raggruppo i dati per ID e nome del dipartimento per evitare errori di sintassi */
GROUP BY departments.id, departments.name
/* Ordino in base a chi ha più corsi di laurea, in ordine decrescente */
ORDER BY numero_corsi DESC;



