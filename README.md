# ClinicDuMonde – TP Salesforce

**Auteur : Jack Alrishan**  
**Collège de Bois-de-Boulogne**

## Présentation du projet

ClinicDuMonde est une application Salesforce permettant de gérer les cliniques, les produits pharmaceutiques et les fournisseurs.

## Fonctionnalités réalisées

- Création et consultation des cliniques.
- Conversion automatique des noms des cliniques en majuscules.
- Validation du nom des cliniques et des quantités en stock.
- Gestion des produits pharmaceutiques et des fournisseurs.
- Relation Master-Detail entre les cliniques et les produits.
- Calcul automatique du nombre de produits par clinique.
- Recherche dynamique avec Lightning Web Components (LWC).
- Soumission automatique des produits contenant du fentanyl à un processus d'approbation.
- Gestion des profils, des rôles et des permissions.
- Notification par courriel lors de la création d'une clinique.

## Technologies utilisées

- Salesforce Lightning
- Apex et SOQL
- Lightning Web Components
- Flow Builder
- Salesforce CLI
- Visual Studio Code
- Git et GitHub

## Livrables

- Code source et configuration Salesforce : `force-app/`
- Captures d'écran des résultats : `Captures/`
- Vidéo de démonstration : [Télécharger la vidéo](https://github.com/jack-dev-1/ClinicDuMonde-Jack/releases)

La vidéo est disponible dans la section Releases du dépôt GitHub.

## Résultats des tests

Le déploiement Salesforce a été réalisé avec succès. Le test Apex présente un taux de réussite de 100 %.

La recherche des cliniques, le calcul du nombre de produits et la soumission automatique pour approbation ont été vérifiés.

L'envoi du courriel est accepté par Salesforce, mais sa réception reste à confirmer.

Le profil et le rôle de l'utilisateur de test sont configurés. La connexion avec ce compte reste à confirmer.

## Déploiement

```bash
sf project deploy start --source-dir force-app --target-org ClinicAdmin
```

