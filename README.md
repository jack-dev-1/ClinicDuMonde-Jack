# ClinicDuMonde — projet Salesforce DX

Base de travail indépendante. API 65.0.

## Déploiement
`sf project deploy start --source-dir force-app --target-org ClinicOrg`

`sf org assign permset --name ClinicAccess --target-org ClinicOrg`

`sf apex run test --class-names ClinicDirectoryTest --target-org ClinicOrg --result-format human --wait 10`

## Configuration à terminer dans Setup
- Vérifier les objets et affecter les layouts si nécessaire. Si des objets existent déjà sous les mêmes API names, ne pas déployer sans vérifier les conflits.
- App Manager: créer une Lightning App ClinicDuMonde avec les trois onglets. Lightning App Builder: créer une App Page et glisser Répertoire des cliniques, activer et ajouter au menu.
- Email: le code utilise actuellement l'adresse de l'utilisateur connecté. Remplacer UserInfo.getUserEmail() par l'adresse du manager avant livraison si nécessaire. Vérifier Deliverability et réception.
- Créer profil et rôle, utilisateur test, attribuer ClinicAccess et vérifier les droits.
- Créer et activer le processus classique d'approbation Fentanyl avec critère CONTAINS(LOWER(Drug_Name__c), "fentanyl"). Créer un Flow after-save à la création pour soumettre automatiquement les médicaments correspondants au processus. Choisir un approbateur autorisé.
- Captures réelles et vidéo à réaliser après essais.

Non testé dans une org Salesforce. Les champs, noms API et layouts sont des choix de conception à vérifier.
