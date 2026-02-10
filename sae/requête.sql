
/*creation du schema et des tables */

CREATE SCHEMA note;
/* creation des tables*/
CREATE TABLE note.Formations (
             id_formation      CHAR(1) PRIMARY KEY,
             nom_formation     VARCHAR(50)
             );	


CREATE TABLE note.Etudiants (
             Id_etudiant        CHAR(2) PRIMARY KEY,
			 Id_formation       CHAR(1),
			 nom_etu            VARCHAR(50),
			 prenom_etu         VARCHAR(50),
			 adresse_etu        VARCHAR(100),
			 FOREIGN KEY (id_formation) REFERENCES note.formations (id_formation)
			 );

CREATE TABLE note.Unites_Enseignement (
             id_ue              char(2) PRIMARY KEY,
             id_formation       Char(2),
             nom_ue             VARCHAR (50),
             FOREIGN KEY (id_formation) REFERENCES note.formations (id_formation)
			 )
;			 
			  
			  
CREATE TABLE note.Matieres (
             id_matiere        CHAR(2) PRIMARY KEY,
			 id_ue             CHAR(2),
			 nom_matiere       VARCHAR(50),
			 coefficient       CHAR(1),
			 FOREIGN KEY (id_ue) REFERENCES note.Unites_Enseignement (id_ue)
			 );


CREATE TABLE note.evaluations (
             id_evaluation       CHAR(3) PRIMARY KEY,
		     id_etudiant         CHAR(3),
		     id_matiere          CHAR(3),
		     id_ue               CHAR(2),
		     note                INT CHECK (note BETWEEN 0 AND 20), 
		     annee_scolaire      CHAR(9),
	         semestre            CHAR(2),
		     annee               CHAR(4),
	         FOREIGN KEY (id_etudiant) REFERENCES note.etudiants (id_etudiant),
		     FOREIGN KEY (id_matiere) REFERENCES note.matieres (id_matiere),
		     FOREIGN KEY (id_ue) REFERENCES note.Unites_Enseignement (id_ue)
			);
			 
			 
--SELECT* FROM note.etudiants;
--SELECT* FROM note.evaluations;
--SELECT* FROM note.formations;
--SELECT* FROM note.matieres;			 
			

# creation de la vue # c'est le fait de reconstituer tous les tables sur une seul table 

CREATE VIEW note.vue_notes_etudiants AS
SELECT
     
       note.etudiants.nom_etu,
	   note.evaluations.annee,
	   note.unites_enseignement.nom_ue,
	   note.evaluations.annee_scolaire,
	   note.evaluations.semestre,
	   note.formations.nom_formation,
	   note.matieres.nom_matiere,
	   note.etudiants.adresse_etu,
	   note.evaluations.note,
	   note.matieres.coefficient,
	   note.etudiants.prenom_etu
       
       
FROM   note.evaluations
       INNER JOIN note.etudiants ON etudiants.id_etudiant    = evaluations.id_etudiant
       INNER JOIN note.matieres ON matieres.id_matiere       = evaluations.id_matiere
       INNER JOIN note.unites_enseignement ON unites_enseignement.id_ue = evaluations.id_ue
	   INNER JOIN note.formations ON formations.Id_formation = unites_enseignement.Id_formation;
	   
SELECT * FROM note.vue_notes_etudiants;
---les 2 requêtes à par r des tables 


SELECT
    etudiants.id_etudiant, 
    etudiants.nom_etu, 
    etudiants.prenom_etu, 
    formations.nom_formation, 
    AVG(ev.note) AS moyenne_notes
FROM evaluations 
JOIN etudiants  ON evaluations.id_etudiant = etudiants.id_etudiant # qui sont les retaions entre les deux tables la table qui contient la clé secondaire = a là ou il est primaire 
JOIN formations  ON evaluations.id_formation = formations.id_formation
GROUP BY etudiants.id_etudiant, etudiants.nom_etu, etudiants.prenom_etu, formations.nom_formation;

SELECT 
    note.formations.nom_formation, 
    note.evaluations.annee_scolaire, 
    COUNT(DISTINCT evaluations.id_etudiant) AS nombre_etudiants
FROM note.evaluations 
JOIN note.formations  ON evaluations.id_formation = formations.id_formation
WHERE note.evaluations.annee_scolaire = '2021-2022'
GROUP BY formations.nom_formation, evaluations.annee_scolaire;

SELECT 
    note.formations.nom_formation, 
    note.matieres.nom_matiere, 
    MIN(evaluations.note) AS note_minimum, 
    MAX(evaluations.note) AS note_maximum
FROM note.evaluations 
JOIN note.formations  ON evaluations.id_formation = formations.id_formation
JOIN note.matieres  ON evaluations.id_matiere = matieres.id_matiere
WHERE note.matieres.nom_matiere = 'ressources 1'
GROUP BY formations.nom_formation, matieres.nom_matiere;








SELECT 
    note.formations.nom_formation,
    MIN(evaluations.note) AS note_minimale,
    MAX(evaluations.note) AS note_maximale
FROM 
    note.evaluations 
JOIN 
    note.etudiants  ON evaluations.id_etudiant = etudiants.id_etudiant
JOIN 
    note.formations  ON etudiants.id_formation = formations.id_formation
JOIN 
    note.matieres ON evaluations.id_matiere = matieres.id_matiere
JOIN 
   note. unites_enseignement  ON matieres.id_ue = unites_enseignement.id_ue
WHERE 
    note.unites_enseignement.nom_ue = 'ressources 1'
GROUP BY 
    note.formations.nom_formation;

