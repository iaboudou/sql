-- 1 -> vehicule disponible aujourdhui
with
    reservation_hors_aujourdhui as (
        select * from reservation where ( date_debut > current_date or date_fin < current_date )
    ),
    reservation_aujourdhui as (
        select * from reservation where (id) not in (select id from reservation_hors_aujourdhui)
    ),
    vehicules_occ as (
        select vehicule_id from reservation_aujourdhui where statut in ('en_attente', 'confirmee', 'en_cours')
    )
    select * from vehicule where id not in (select vehicule_id from vehicules_occ);


-- 2 -> réservations d'un client avec modèle et immatriculation
select
client.nom, client.prenom, client.telephone,
vehicule.immatriculation, vehicule.marque, vehicule.modele,
reservation.date_debut, reservation.date_fin from client
left join reservation on reservation.client_id=client.id
left join vehicule on vehicule.id=reservation.vehicule_id where client.nom='El Amrani';

-- 3 -> chiffre d'affaires par mois 
select sum(paiement.montant_centimes) from paiement where paiement.date_paiement > current_date - 30;

-- 4 -> clients sans réservation 
select client.nom, client.prenom
from client
where client.id not in (select client_id from reservation);

-- 5 --> véhicules dont le prix_jour dépasse la moyenne.
select * from vehicule where (prix_jour_centimes > (select avg(prix_jour_centimes) from vehicule));

--6 --> éservations par statut avec GROUP BY
select statut, count(statut) from reservation group by(statut);

-- 7 ==> clients ayant plus de 2 réservations
select client_id, count(client_id) from reservation group by(client_id) having (count(client_id) > 2);

-- 8 --> total encaissé par véhicule;
select reservation.vehicule_id, sum(paiement.montant_centimes) from reservation
left join vehicule on reservation.vehicule_id=vehicule.id
left join paiement on paiement.reservation_id=reservation.id
group by vehicule.id, reservation.vehicule_id;

--9 --> entretiens prévus dans 30 jours
select * from entretien where ( date_prevue >= current_date and date_prevue <= current_date + 30);

-- 10 --> top 3 des véhicules les plus loués avec LIMIT
select vehicule_id, count(vehicule_id) from reservation group by vehicule_id order by count(vehicule_id) desc limit 3;