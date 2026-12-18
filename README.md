# Delivery Manager

Projet de gestion des livraisons d'une entreprise locale : base de données MySQL `delivery_service`, requêtes SQL de recherche et de statistiques, et formulaire PHP d'ajout d'une livraison.

## Contenu du projet

- `database.sql` : création de la base `delivery_service`, des tables `couriers` et `deliveries`, des contraintes et des données (6 livreurs et 32 livraisons).
- `queries.sql` : 31 requêtes SQL (manipulation, recherche, filtrage, statistiques et bonus).
- `index.php` : formulaire d'ajout d'une livraison avec connexion PDO et requêtes préparées.

## Modèle de données

### Table `couriers`

- `id` : clé primaire, entier non signé, auto-incrémenté.
- `name` : nom complet, obligatoire et unique.
- `phone` : téléphone, obligatoire.
- `vehicle_type` : type de véhicule, obligatoire, valeurs autorisées `motorcycle` ou `car`.
- `description` : informations complémentaires, facultatif.

### Table `deliveries`

- `id` : clé primaire, entier non signé, auto-incrémenté.
- `order_reference` : référence de la commande, obligatoire.
- `description` : contenu de la commande, obligatoire.
- `amount` : montant en DH, obligatoire et strictement positif (`CHECK`).
- `status` : état de la livraison, obligatoire, valeurs autorisées `pending` ou `delivered`, valeur par défaut `pending`.
- `delivery_date` : date de livraison, obligatoire.
- `courier_id` : clé étrangère obligatoire vers `couriers.id`.

Relation : un livreur peut être associé à plusieurs livraisons, et chaque livraison est associée à un seul livreur.

## Installation

Prérequis : MySQL 8 et PHP 8 avec l'extension `pdo_mysql`.

Importer la base et les données :

```bash
mysql -u root -p < database.sql
```

Exécuter les requêtes :

```bash
mysql -u root -p < queries.sql
```

`queries.sql` commence par `USE delivery_service;`. Après son exécution, il reste 31 livraisons : 29 `delivered` et 2 `pending`.

Pour l'interface, modifier si besoin les identifiants de connexion MySQL en haut de `index.php`, puis lancer :

```bash
php -S localhost:8000
```

Ouvrir ensuite `http://localhost:8000/index.php`.

## Requêtes SQL

L'ordre des requêtes dans `queries.sql` correspond à la liste ci-dessous.

### Manipulation

1. Modifier la livraison n°30 (`CMD-2026-030`) : statut `delivered` et date `2026-12-16`.
2. Supprimer la livraison n°32 (`CMD-2026-032`).

### Recherche et filtrage

3. Afficher toutes les livraisons.
4. Afficher uniquement les livraisons en attente.
5. Afficher uniquement les livraisons effectuées.
6. Afficher les livraisons dont le montant dépasse 500 DH.
7. Afficher les livraisons effectuées entre le 01/10/2026 et le 30/11/2026.
8. Afficher les livraisons d'un livreur précis (Youssef El Amrani) avec une jointure.
9. Afficher les livraisons dont la description contient « informatique ».
10. Trier les livraisons par date de livraison décroissante.
11. Trier les livraisons par montant décroissant.
12. Afficher les 5 livraisons ayant les montants les plus élevés.
13. Afficher les 10 dernières livraisons enregistrées (tri par `id` décroissant).

### Statistiques

14. Calculer le montant total des livraisons.
15. Calculer le montant total des livraisons effectuées.
16. Calculer le montant total des livraisons en attente.
17. Calculer le nombre total de livraisons.
18. Calculer le montant moyen des livraisons.
19. Identifier la livraison ayant le montant le plus élevé.
20. Identifier la livraison ayant le montant le moins élevé.
21. Calculer le montant total des livraisons effectuées en novembre 2026.
22. Calculer le nombre de livraisons effectuées en novembre 2026.

### Bonus

23. Afficher chaque livraison avec le nom du livreur responsable (`INNER JOIN`).
24. Afficher chaque livreur avec le nombre de livraisons associées, y compris les livreurs sans livraison (`LEFT JOIN`).
25. Identifier les livreurs qui n'ont effectué aucune livraison.
26. Calculer le montant total des livraisons pour chaque livreur.
27. Calculer le nombre de livraisons effectuées (statut `delivered`) par chaque livreur.
28. Identifier les livreurs dont le montant total des livraisons dépasse 5 000 DH (`HAVING`).
29. Identifier le mois dont le montant total des livraisons est le plus élevé.
30. Afficher les livraisons dont le montant dépasse le montant moyen (`AVG` et sous-requête).
31. Comparer le montant total des livraisons entre octobre et novembre 2026.

## Sécurité

- Connexion MySQL avec PDO.
- Requête préparée pour l'insertion d'une livraison.
- Champs obligatoires et montant positif vérifiés par le formulaire HTML et les contraintes de la base.
- Échappement des noms des livreurs avec `htmlspecialchars`.
