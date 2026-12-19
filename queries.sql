-- queries.sql : requetes d'exploration de la base moodtape
-- Niveau 1 : lire
-- Niveau 2 : filtrer

SET NAMES utf8mb4;
USE moodtape;

-- Niveau 1 :

-- Voir tout le catalogue
SELECT * FROM morceaux;

-- Voir le titre et l'artiste de chaque morceau
SELECT titre, artiste FROM morceaux;

-- Voir les playlists avec leur mood
SELECT nom, mood FROM playlists;

-- Voir les genres, sans doublon
SELECT DISTINCT genre FROM morceaux;

-- Niveau 2 :

-- Voir les morceaux de Rap
SELECT * FROM morceaux WHERE genre = 'Rap';

-- Voir les morceaux d'un artiste precis (Yassir Flow)
SELECT * FROM morceaux WHERE artiste = 'Yassir Flow';

-- Voir les morceaux de plus de 4 minutes (240 secondes)
SELECT * FROM morceaux WHERE duree_secondes > 240;

-- Voir les morceaux sortis entre 2020 et 2024
SELECT * FROM morceaux WHERE annee_sortie BETWEEN 2020 AND 2024;

-- Chercher les titres qui contiennent "nuit"
SELECT * FROM morceaux WHERE titre LIKE '%nuit%';

-- Voir le Rai, le Gnaoua et le Chaabi en une seule requete
SELECT * FROM morceaux WHERE genre IN ('Raï', 'Gnaoua', 'Chaâbi');

-- Voir les playlists privees au mood study
SELECT * FROM playlists WHERE est_publique = FALSE AND mood = 'study';

--Niveau 3 : 
--voir les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux ORDER BY date_ajout DESC;

--voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nb_ecoutes DESC LIMIT 5 ; 

--je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER by duree_secondes ASC LIMIT 3 ;

--je veux voir les morceaux triés par genre, puis par titre.
SELECT genre , titre from   morceaux order by genre , titre  ;

--je veux voir les 10 derniers morceaux ajoutés.
select * from morceaux order by date_ajout desc limit 10 ;

--Niveau 4 :


--je veux connaître le nombre total de morceaux.
select  count(*) as nb_morceaux from morceaux ;

--je veux connaître la durée moyenne, en secondes puis en minutes arrondies
select  round(avg(duree_secondes)) as durée_moyenne, round(avg(duree_secondes)/60) as durée_moyenne_enminutes from morceaux ;

--je veux connaître la durée du morceau le plus long et du plus court.
select  min(duree_secondes) as durée_du_morceau_le_plus_court , max(duree_secondes) as durée_du_morceau_le_plus_long from morceaux ;


--je veux connaître le total des écoutes de la plateforme
select sum(nb_ecoutes) as total_nb_ecoutes from morceaux ;

--je veux connaître la durée totale du catalogue en minutes.

select sum((duree_secondes)/60) total_du_catalogue_enminutes from morceaux ;

    
-- je veux savoir combien de morceaux contient la playlist n°1
SELECT COUNT(*) AS nb_morceaux_playlist_1 FROM morceaux WHERE playlist_id = 1;
 
Niveau 5 :

--je veux connaître le nombre de morceaux par genre.
select  count(*) as nb_morceaux_pargenre from morceaux group by genre ;

--je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste, SUM(nb_ecoutes) AS ecoutes_par_artiste FROM morceaux GROUP BY artiste ORDER BY ecoutes_par_artiste DESC;

--je veux voir les genres qui ont au moins 3 morceaux.
select genre  , count(*) as nb_morceaux_moins_3 from morceaux group by genre having  count(*) >= 3 ;

--je veux connaître le nombre de morceaux de chaque playlist.

select playlist_id from morceaux group by playlist_id ;

-- je veux voir les playlists d'au moins 5 morceaux.
select playlist_id , count(*) as nb_morceaux_moins_5 from morceaux group by playlist_id having  count(*) >= 5 ;

--bonus

--je veux voir les morceaux avec le nom et le mood de leur playlist.

select morceaux.titre , playlists.nom , playlists.mood from morceaux inner join playlists on playlists.id = morceaux.playlist_id ;

-- je veux connaître la durée totale de chaque playlist, avec son nom.

select playlists.id , playlists.nom , sum(duree_secondes) as duree_total from morceaux inner join playlists on playlists.id = morceaux.playlist_id GROUP BY playlists.id, playlists.nom;

--je veux voir les playlists vides.
select  playlists.*  from playlists left join  morceaux on playlists.id = morceaux.playlist_id  where morceaux.playlist_id is null ;

-- je veux connaître le nombre de morceaux par mood. 
