# Privacy Policy - SwimTracker

*Last updated: December 30, 2026 (version 1.1.2)*

---

## Français

### Politique de confidentialité

#### 1. Introduction

SwimTracker ("l'Application") est une application gratuite de suivi de natation en eau libre, développée par Julien Rosati. Cette politique explique quelles données sont traitées, pourquoi, avec qui elles transitent et comment exercer vos droits.

Contact : **brakzog@gmail.com**

#### 2. Données traitées

**Compte (Google ou Apple)**
La connexion se fait avec Google Sign-In ou Sign in with Apple, gérée par Firebase Authentication. Firebase génère un identifiant de compte. Votre adresse e-mail et votre nom sont fournis par Google ou Apple lors de la connexion et sont gérés par Firebase Authentication. Avec Apple, vous pouvez choisir de masquer votre adresse e-mail.

**Données de santé (Apple Santé / Health Connect)**
Avec votre autorisation, SwimTracker lit les données suivantes :
- Fréquence cardiaque
- Énergie active dépensée
- Distance
- Séances d'entraînement

Sous Android, ces données sont lues via Health Connect. Sous iOS, via Apple Santé (HealthKit). L'Application ne fait que lire ces données, elle n'écrit rien dans Health Connect ni dans Apple Santé. Les valeurs qui font partie d'une séance que vous enregistrez dans SwimTracker (durée, distance, fréquence cardiaque, calories, lieu) sont stockées dans votre espace personnel Firebase Firestore. Vous pouvez retirer l'autorisation à tout moment dans les réglages de votre téléphone.

**Localisation**
L'Application utilise une position approximative, uniquement quand elle est ouverte, pour :
- obtenir la température de l'eau, de l'air et la hauteur des vagues (Open-Meteo) ;
- rechercher les signalements de méduses près de vous ;
- afficher le nom de votre lieu de natation (service de géocodage de votre système, Apple ou Google) ;
- enregistrer le lieu de vos séances.

**Signalements de méduses**
Quand vous signalez des méduses, une position arrondie (de l'ordre du kilomètre), le type observé et l'heure sont enregistrés dans Firebase Firestore. Le signalement n'est pas associé à votre compte. Il est visible par les autres utilisateurs et expire automatiquement après 24 heures.

**Rapports de plantage et de performance**
L'Application utilise Firebase Crashlytics et Firebase Performance Monitoring (Google). En cas de plantage, des informations techniques sont envoyées : traces d'erreur, état de l'application, modèle d'appareil et version du système, identifiant d'installation. Firebase Performance mesure notamment le temps de lancement et la durée des requêtes réseau, et peut traiter l'adresse IP pour une répartition géographique. Vous pouvez désactiver cet envoi dans Réglages.

**Préférences sur l'appareil**
Votre prénom affiché, vos unités et votre rayon de recherche de méduses sont gardés sur votre appareil.

#### 3. Destinataires des données

Nous ne vendons pas vos données et nous ne les utilisons pas pour la publicité ni le suivi.

- **Google (Firebase Authentication, Firestore, Crashlytics, Performance)** : authentification, stockage de vos séances et des signalements, rapports techniques. Google agit pour le compte de l'Application.
- **Apple et Google** : connexion, et géocodage du nom de lieu par le système.
- **Open-Meteo** : reçoit les coordonnées pour renvoyer la météo marine. Son service n'exige pas de compte.
- **ACRI, iNaturalist, OBIS, GBIF** : reçoivent les coordonnées de la zone autour de vous pour renvoyer des observations de méduses déjà publiques. Aucun identifiant de compte n'est transmis.

Ces services reçoivent l'adresse IP de votre appareil, comme tout service en ligne.

#### 4. Conservation et suppression

Vos séances sont conservées tant que votre compte existe. Vous pouvez supprimer votre compte et toutes vos données associées dans l'Application : **Réglages > Supprimer mon compte**. La suppression efface vos séances, votre espace utilisateur et votre compte d'authentification. Vous pouvez aussi demander la suppression par e-mail à brakzog@gmail.com. Une page dédiée est disponible : https://swimbuddy-app.web.app/delete-account.html

Les signalements de méduses ne sont pas liés à votre compte et expirent après 24 heures. Les rapports de plantage et de performance sont conservés par Firebase selon ses propres durées.

#### 5. Sécurité

Les données sont stockées via Firebase, qui chiffre les échanges et les données au repos. Les règles d'accès Firestore limitent l'accès à votre espace personnel à votre compte.

#### 6. Vos droits (RGPD)

Vous disposez des droits d'accès, de rectification, d'effacement, de portabilité, de limitation et d'opposition. Vous pouvez supprimer vos données vous-même dans l'Application. Pour obtenir une copie de vos données ou exercer un autre droit, écrivez à **brakzog@gmail.com**. Vous pouvez aussi saisir la CNIL (www.cnil.fr).

#### 7. Mineurs

L'Application n'est pas destinée aux enfants de moins de 13 ans et ne collecte pas sciemment leurs données.

#### 8. Modifications

Cette politique peut évoluer. La date de dernière mise à jour figure en haut de la page. Les changements importants seront signalés dans l'Application.

---

## English

### Privacy Policy

#### 1. Introduction

SwimTracker ("the App") is a free open-water swimming tracker developed by Julien Rosati. This policy explains what data is processed, why, who receives it and how to exercise your rights.

Contact: **brakzog@gmail.com**

#### 2. Data processed

**Account (Google or Apple)**
You sign in with Google Sign-In or Sign in with Apple, handled by Firebase Authentication. Firebase generates an account identifier. Your email address and name are provided by Google or Apple at sign-in and managed by Firebase Authentication. With Apple, you can choose to hide your email address.

**Health data (Apple Health / Health Connect)**
With your permission, SwimTracker reads:
- Heart rate
- Active energy burned
- Distance
- Workout sessions

On Android this goes through Health Connect. On iOS it goes through Apple Health (HealthKit). The App only reads this data and does not write to Health Connect or Apple Health. Values that are part of a session you save in SwimTracker (duration, distance, heart rate, calories, place) are stored in your personal space in Firebase Firestore. You can withdraw the permission at any time in your phone settings.

**Location**
The App uses an approximate location, only while it is open, to:
- get water and air temperature and wave height (Open-Meteo);
- look up jellyfish reports near you;
- display the name of your swimming place (your system's geocoding service, Apple or Google);
- record the place of your sessions.

**Jellyfish reports**
When you report jellyfish, a rounded position (about a kilometre), the type observed and the time are saved in Firebase Firestore. The report is not linked to your account. It is visible to other users and expires automatically after 24 hours.

**Crash and performance reports**
The App uses Firebase Crashlytics and Firebase Performance Monitoring (Google). When the App crashes, technical information is sent: error traces, app state, device model and OS version, an installation identifier. Firebase Performance measures launch time and network request duration, among other things, and may process the IP address for geographic breakdown. You can turn this off in Settings.

**Preferences stored on your device**
Your display name, units and jellyfish search radius stay on your device.

#### 3. Who receives data

We do not sell your data and we do not use it for advertising or tracking.

- **Google (Firebase Authentication, Firestore, Crashlytics, Performance):** authentication, storage of your sessions and reports, technical reports. Google acts on behalf of the App.
- **Apple and Google:** sign-in, and place-name geocoding by the system.
- **Open-Meteo:** receives coordinates to return marine weather. Its service requires no account.
- **ACRI, iNaturalist, OBIS, GBIF:** receive the coordinates of the area around you to return already public jellyfish observations. No account identifier is sent.

These services receive your device's IP address, as any online service does.

#### 4. Retention and deletion

Your sessions are kept as long as your account exists. You can delete your account and all associated data in the App: **Settings > Delete my account**. Deletion removes your sessions, your user space and your authentication account. You can also request deletion by email at brakzog@gmail.com. A dedicated page is available: https://swimbuddy-app.web.app/delete-account.html

Jellyfish reports are not linked to your account and expire after 24 hours. Crash and performance reports are kept by Firebase according to its own retention periods.

#### 5. Security

Data is stored through Firebase, which encrypts data in transit and at rest. Firestore access rules limit access to your personal space to your account.

#### 6. Your rights (GDPR)

You have the rights of access, rectification, erasure, portability, restriction and objection. You can delete your data yourself in the App. To get a copy of your data or exercise another right, write to **brakzog@gmail.com**. You may also lodge a complaint with your data protection authority (in France, the CNIL, www.cnil.fr).

#### 7. Children

The App is not intended for children under 13 and does not knowingly collect their data.

#### 8. Changes

This policy may change. The date of the last update is shown at the top of the page. Significant changes will be announced in the App.

---

*SwimTracker, open-water swim tracking*
