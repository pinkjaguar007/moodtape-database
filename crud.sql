-- crud.sql : add, update, delete and select operations on the database
-- every operation is followed by a verification 
SET NAMES utf8mb4;
USE moodtape;

-- INSERT :add track to a playlist
INSERT INTO morceaux (titre, artiste, genre, duree_secondes, annee_sortie, playlist_id)
VALUES ('Nouveau départ', 'Yassir Flow', 'Rap', 210, 2026, 2);

-- Verification : present 
SELECT id, titre, artiste, genre, duree_secondes, nb_ecoutes, date_ajout, playlist_id
FROM morceaux
WHERE titre = 'Nouveau départ';

-- UPDATE : un morceau vient d'etre ecoute, on augmente son nombre d'ecoutes de 1
-- Verification before 
SELECT id, titre, artiste, nb_ecoutes
FROM morceaux
WHERE id = 7;

UPDATE morceaux
SET nb_ecoutes = nb_ecoutes + 1
WHERE id = 7;

-- Verification after 
SELECT id, titre, artiste, nb_ecoutes
FROM morceaux
WHERE id = 7;

-- DELETE : delete a track from a playlist
-- Verification before 
SELECT id, titre, artiste, playlist_id
FROM morceaux
WHERE titre = 'Nouveau départ';

DELETE FROM morceaux
WHERE titre = 'Nouveau départ';

-- Verification after 
SELECT id, titre, artiste
FROM morceaux
WHERE titre = 'Nouveau départ';
