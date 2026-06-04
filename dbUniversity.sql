/*
Selezionare tutti gli studenti nati nel 1990 (160)
*/
SELECT *
FROM `students`
WHERE YEAR (date_of_birth) = 1990;

/*
Selezionare tutti i corsi che valgono più di 10 crediti (479)
*/

SELECT *
FROM `courses`
WHERE `courses`.`cfu` >10;

/*
Selezionare tutti gli studenti che hanno più di 30 anni
*/

SELECT *
FROM `students`
WHERE  `students`.date_of_birth < "1996-01-01";

/*
Selezionare tutti i corsi del primo semestre del primo anno di un qualsiasi corso di
laurea (286)
*/
SELECT *
FROM `courses`
WHERE YEAR = 1 
AND PERIOD = 'I semestre';
/*
 Selezionare tutti gli appelli d'esame che avvengono nel pomeriggio (dopo le 14) del
20/06/2020 (21)
*/
SELECT *
FROM `exams`
WHERE `exams`.date = '2020-06-20'
AND `exams`.hour > '14:00:00';

/*
Selezionare tutti i corsi di laurea magistrale (38)
*/

SELECT *
FROM `degrees`
WHERE level = 'magistrale';

/*
Da quanti dipartimenti è composta l'università? (12)
*/

SELECT COUNT(*)
FROM `departments`;

/* 
Quanti sono gli insegnanti che non hanno un numero di telefono? 
*/

SELECT *
FROM `teachers`
WHERE `teachers`.phone IS NULL;






