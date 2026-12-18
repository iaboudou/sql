#### Kari : base de données

Base PostgreSQL pour l'agence de location de voitures Kari.

#### Fichiers

- `schema.sql` : création des tables
- `seed.sql` : données de test
- `queries.sql` : les 10 requêtes
- `erd.webp` : schéma de la base

#### Tables
client, vehicule, reservation, paiement, entretien

#### Choix

1. **Table pivot** : `reservation` relie `client` et `vehicule`.
2. **Clés étrangères** : pas de réservation sans client, pas de paiement sans réservation.
3. **CHECK** : dates, montants et statut contrôlés par la base.

#### Suppression

Supprimer un véhicule déjà réservé est refusé. Supprimer un client supprime ses réservations (CASCADE).