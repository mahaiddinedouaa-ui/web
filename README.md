TechStore DZ
Application web e-commerce permettant de consulter des produits, gérer un catalogue et passer des commandes en ligne.

Projet universitaire — Licence 3 Informatique, spécialité ISIL
1. Présentation
TechStore DZ est un mini-projet de commerce électronique développé dans le cadre du module de développement Web avancé. L'application est organisée autour de deux espaces :
- Espace Client : consultation des produits et catégories, authentification et passage de commandes.
- Espace Administrateur : gestion du catalogue et suivi des commandes.
Ce dépôt contient la partie Backend développée avec PHP et MySQL.
2. Technologies utilisées
- PHP
- MySQL
- PDO (connexion à la base de données)
- Sessions PHP pour l'authentification
- Apache / XAMPP
- JSON pour les échanges avec certaines API
3. Prérequis
Installer et démarrer :
- XAMPP (Apache et MySQL)
- PHP compatible avec le code du projet
- MySQL / phpMyAdmin
- Un navigateur Web
- Postman (recommandé pour tester les API)
4. Installation locale
1. Copier le dossier du projet dans :
   C:\xampp\htdocs\ecommerce
2. Démarrer Apache et MySQL depuis XAMPP.
3. Ouvrir phpMyAdmin :
   http://localhost/phpmyadmin
4. Créer la base de données ecommerce et importer le script SQL du projet, s'il est disponible.
5. Vérifier la configuration de connexion dans :
   config/database.php
6. Ouvrir le projet :
   http://localhost/ecommerce
Important : le fichier SQL complet et les paramètres exacts de connexion doivent correspondre à ceux présents dans le dépôt. Ne publiez jamais un mot de passe réel de base de données.

5. Structure du Backend
ecommerce/
├── config/
│   └── database.php
├── auth/
│   └── login.php
├── products/
│   ├── list.php
│   ├── details.php
│   ├── add.php
│   ├── update.php
│   └── delete.php
├── categories/
│   ├── list.php
│   ├── details.php
│   ├── add.php
│   ├── update.php
│   └── delete.php
└── orders/
    ├── create.php
    ├── list.php
    ├── details.php
    └── update_status.php
La structure ci-dessus représente l'organisation prévue dans le Backend. Vérifier les fichiers réellement présents dans le dépôt. Les fichiers register.php et logout.php ne sont pas documentés comme routes opérationnelles tant que leur implémentation n'a pas été vérifiée.
6. Base de données
Nom de la base : ecommerce

Tables principales :
Table	Rôle
utilisateur	Comptes clients et administrateurs
categorie	Catégories des produits
produit	Catalogue des produits
commande	Informations générales des commandes
ligne_commande	Produits, quantités et prix de chaque commande
Champs principaux
- utilisateur : id, nom, prenom, email, mot_de_passe, adresse, telephone, role, date_inscription
- produit : id, categorie_id, nom, description, prix, stock, image, date_ajout
- commande : id, utilisateur_id, date_commande, total, adresse_livraison, etat
- ligne_commande : id, commande_id, produit_id, quantite, prix_unitaire
Les rôles utilisateur prévus sont client et admin. Les états de commande prévus sont en attente, confirmée, expédiée et livrée.
7. API Backend
URL locale de base :
http://localhost/ecommerce
Authentification
Méthode	Endpoint	Description
POST	/auth/login.php	Connexion utilisateur
Le fichier Login fourni attend les champs email et mot_de_passe au format x-www-form-urlencoded.
Produits
Méthode	Endpoint	Description
GET	/products/list.php	Lister les produits
GET	/products/details.php?id={id}	Consulter un produit
POST	/products/add.php	Ajouter un produit
PUT	/products/update.php	Modifier un produit
DELETE	/products/delete.php	Supprimer un produit
Catégories
Méthode	Endpoint	Description
GET	/categories/list.php	Lister les catégories
GET	/categories/details.php?id={id}	Consulter une catégorie
POST	/categories/add.php	Ajouter une catégorie
PUT	/categories/update.php	Modifier une catégorie
DELETE	/categories/delete.php	Supprimer une catégorie
Commandes
Méthode	Endpoint	Description
POST	/orders/create.php	Créer une commande
GET	/orders/list.php	Lister les commandes de l'utilisateur connecté
GET	/orders/details.php?id={id}	Consulter une commande
PUT	/orders/update_status.php	Modifier l'état d'une commande (Admin)
Les champs exacts attendus par chaque endpoint doivent être confirmés dans son fichier PHP. Les méthodes et routes ci-dessus reprennent l'organisation communiquée pendant le développement.

8. Authentification et sessions
Le Login utilise les sessions PHP. Après une connexion réussie, le Backend enregistre notamment :
- user_id
- nom
- prenom
- email
- role
Le navigateur doit conserver et renvoyer le cookie PHPSESSID lors des requêtes qui nécessitent une session.

Exemple avec JavaScript :
fetch("http://localhost/ecommerce/orders/list.php", {
  method: "GET",
  credentials: "include"
});
Si le Frontend et le Backend utilisent des origines différentes (par exemple des ports différents), une configuration CORS compatible avec les cookies de session est nécessaire. Ne pas utiliser Access-Control-Allow-Origin: * avec Access-Control-Allow-Credentials: true.
9. Exemple de création d'une commande
Endpoint :
POST /orders/create.php
Corps JSON indicatif :
{
  "adresse_livraison": "Bouinan, Blida",
  "produits": [
    {
      "produit_id": 19,
      "quantite": 1
    }
  ]
}
Le Backend doit vérifier l'existence des produits et leur stock, calculer le total à partir des prix en base de données et enregistrer la commande.
10. Tests avec Postman
Ordre conseillé :
1. Démarrer Apache et MySQL.
2. Tester GET /products/list.php.
3. Tester GET /categories/list.php.
4. Effectuer un Login avec un compte existant.
5. Vérifier que le cookie PHPSESSID est conservé.
6. Tester les routes de commandes avec la même session.
7. Tester les opérations d'administration avec un compte Admin.
8. Vérifier les cas d'erreur : champs manquants, identifiant inexistant, stock insuffisant et accès non autorisé.
Pour Login :
- Method : POST
- Body : x-www-form-urlencoded
- Champs : email, mot_de_passe
Pour les routes qui attendent du JSON, sélectionner Body > raw > JSON.
11. Sécurité — points à vérifier avant déploiement
- Protéger côté PHP toutes les opérations de création, modification et suppression du catalogue par un contrôle du rôle Admin.
- Vérifier les autorisations sur chaque commande afin qu'un client ne puisse pas accéder aux commandes d'un autre.
- Valider toutes les données côté serveur.
- Utiliser password_hash() à l'inscription et password_verify() à la connexion.
- Utiliser des requêtes préparées PDO.
- Ne jamais faire confiance au prix ou au total calculé côté navigateur.
- Ne pas exposer les erreurs SQL détaillées aux utilisateurs.
- Configurer correctement CORS et prévoir une protection CSRF adaptée aux sessions par cookie.
- Supprimer tout script temporaire de création de compte Admin après utilisation.
- Ne pas versionner les identifiants ou mots de passe réels.
12. Intégration Frontend / Backend
Pour connecter le Frontend :
1. Utiliser les routes et méthodes documentées dans la section API.
2. Respecter les noms exacts des champs envoyés au Backend.
3. Envoyer credentials: "include" pour les requêtes utilisant la session PHP.
4. Traiter les réponses JSON et afficher les messages d'erreur retournés par le serveur.
5. Tester chaque route avec Postman avant de l'intégrer à l'interface.
13. État du projet
Les routes et exemples décrits dans ce README doivent être vérifiés avec les fichiers PHP actuels. Les tests de sécurité, CORS et d'intégration complète doivent être réalisés avant la mise en production.
TechStore DZ — Mini-projet E-Commerce
