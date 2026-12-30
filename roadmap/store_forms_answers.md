# SwimTracker : réponses aux formulaires des stores

Basé sur le code de la 1.1.1 (commit e43cc14) et sur la 1.1.2 prévue (position approximative, signalements arrondis, interrupteur Crashlytics et Performance).
Règle : déclarer en trop ne fait pas refuser une version, déclarer en moins oui. Les points marqués JUGEMENT sont mon interprétation des règles, pas une confirmation des stores.

---

## 1. Google Play : Sécurité des données

### Questions générales
- L'app collecte ou partage des données utilisateur : oui.
- Toutes les données sont chiffrées en transit : oui (Firebase, HTTPS).
- Les utilisateurs peuvent demander la suppression de leurs données : oui.
- URL de suppression de compte : https://swimbuddy-app.web.app/delete-account.html (suppression dans l'app : Réglages > Supprimer mon compte).
- Politique de confidentialité : https://brakzog.github.io/SwimBuddy/privacy_policy

### Types de données

| Catégorie | Type | Collecté | Partagé | Obligatoire / facultatif | Finalité |
|---|---|---|---|---|---|
| Infos personnelles | Nom | oui | non | obligatoire (connexion) | Gestion du compte, fonctionnalités |
| Infos personnelles | Adresse e-mail | oui | non | obligatoire (connexion) | Gestion du compte |
| Infos personnelles | Identifiants utilisateur | oui | non | obligatoire | Fonctionnalités, gestion du compte |
| Santé et forme | Informations de santé (fréquence cardiaque) | oui | non | facultatif (permission Health Connect) | Fonctionnalités |
| Santé et forme | Informations de forme (séances, distance, calories) | oui | non | facultatif | Fonctionnalités |
| Position | Position approximative | oui | JUGEMENT : oui | obligatoire pour la météo marine et les alertes, mais l'app reste utilisable sans | Fonctionnalités |
| Infos et performances | Journaux de plantage | oui | non | obligatoire en 1.1.1, facultatif après l'interrupteur de la 1.1.2 | Fonctionnalités |
| Infos et performances | Diagnostics | oui | non | idem | Fonctionnalités, analytique |
| Identifiants | ID de l'appareil ou autres ID | oui | non | obligatoire | Fonctionnalités, analytique |

Notes :
- Position approximative, partagée : les coordonnées partent vers Open-Meteo, ACRI, iNaturalist, OBIS et GBIF pour obtenir la météo et les observations de méduses. On peut défendre qu'ils agissent pour le compte de l'app (prestataires), mais ils ne sont pas liés par contrat. Déclarer "partagé" est la réponse prudente. Finalité : fonctionnalités de l'app.
- Position précise : tant que la 1.1.1 est en ligne avec ACCESS_FINE_LOCATION dans le manifeste, la version publiée la demande. Ne rien changer maintenant. Dès que la 1.1.2 sans cette permission est en production, ne déclarer que la position approximative.
- Position, santé et forme sont stockées dans tes séances Firestore (latitude, longitude, lieu, fréquence cardiaque, calories). C'est bien de la collecte, pas du traitement éphémère.
- Interrupteur Crashlytics : Google n'accepte "facultatif" que si tous les utilisateurs peuvent refuser. À mettre à jour dans le formulaire une fois la 1.1.2 en production.
- Autres types à laisser décochés : contacts, messages, photos, audio, fichiers, calendrier, historique de navigation, achats, contenu utilisateur.

### Déclaration Health Connect
Permissions de lecture uniquement : READ_HEART_RATE, READ_ACTIVE_CALORIES_BURNED, READ_DISTANCE, READ_EXERCISE. Aucune écriture. (Déjà vérifié par toi.)

### Permissions de position
1.1.2 : ACCESS_COARSE_LOCATION seulement. Ne pas envoyer la déclaration ACCESS_FINE_LOCATION. Date limite Google : 28 janvier 2027.

---

## 2. App Store Connect : App Privacy

Suivi (tracking) : aucune donnée utilisée pour le suivi. Aucun SDK publicitaire ni de courtier de données.

### Données liées à l'utilisateur (Linked to You)

| Type Apple | Finalité |
|---|---|
| Coordonnées : adresse e-mail | Fonctionnalités de l'app |
| Coordonnées : nom | Fonctionnalités de l'app |
| Santé et forme : Santé | Fonctionnalités de l'app |
| Santé et forme : Forme | Fonctionnalités de l'app |
| Localisation : localisation approximative | Fonctionnalités de l'app |
| Identifiants : identifiant utilisateur | Fonctionnalités de l'app |
| Identifiants : identifiant de l'appareil | JUGEMENT : par prudence, cohérent avec Play. Fonctionnalités, analytique |

### Données non liées à l'utilisateur (Not Linked to You)

| Type Apple | Finalité |
|---|---|
| Diagnostics : données de plantage | Fonctionnalités de l'app |
| Diagnostics : données de performance | Fonctionnalités de l'app |

Raison du "non lié" : dans le code, aucun identifiant utilisateur n'est attaché aux rapports Crashlytics (aucun setUserIdentifier).

Notes :
- Avec Sign in with Apple, l'adresse e-mail peut être un relais masqué. La déclarer quand même.
- Localisation : les séances stockent latitude et longitude, donc liée au compte. Les signalements de méduses ne sont pas liés au compte.
- Apple Santé : l'app lit seulement. Vérifier que Info.plist ne décrit pas d'écriture (point A6 du roadmap).

---

## 3. Ce qui doit rester cohérent entre les trois endroits
Politique de confidentialité (texte livré), Play Sécurité des données, Apple App Privacy. Quand l'interrupteur Crashlytics est livré en 1.1.2, mettre à jour les trois.
