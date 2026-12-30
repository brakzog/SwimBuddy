# ROADMAP SwimTracker

État au 2026-12-30 : la version 1.1.1 est en production (réponse de Julien, sans détail par store). Tag `1.1.1` posé sur le commit `e43cc14` (`pubspec.yaml` en `1.1.1+60`). `master` est sur ce commit. Étape A6 (1.1.2) fusionnée dans `develop` par Julien. Étape A1 (1.1.2) fusionnée dans `develop` par Julien. Étape A2 (interrupteur) fusionnée dans `develop` par Julien ; plantage de test en console à faire par Julien. Étape A4 (partie 1.1.2) codée sur `feature/a4-masquer-import-android`, poussée, à tester et à fusionner dans `develop` par Julien. Étape A7 (statut "favorable" sans vérification) à faire sur une branche à part. Les branches `fixJellyApi` et `fixGps` ont été supprimées par Julien.

Dépôt : https://github.com/brakzog/SwimBuddy (public). Organisation Git : gitflow (sections 0 et 3).

**Date limite Google Play : 28 janvier 2027.** Le Play Console exige de supprimer `ACCESS_FINE_LOCATION` ou d'envoyer une déclaration. Après cette date, aucune mise à jour ne peut être publiée tant que ce n'est pas réglé. Décision de Julien : retirer la permission dans la 1.1.2. Objectif : 1.1.2 mise en revue vers le 15 janvier 2027 et en production avant le 28 janvier (voir A6 et section 4).

Les constats de ce fichier ont été vérifiés sur le code du commit `e43cc14` ; Claude Code relit `git log` et les fichiers concernés avant de s'y fier.

## Décisions de Julien (2026-12-30)

1. Signalements de méduses : arrondir la position avant l'écriture (de l'ordre du kilomètre). Les utilisateurs signalent depuis la plage au retour de nage. Les signalements ne sont pas liés au compte (pas de `createdBy`).
2. Bouton d'import de l'Historique : masqué sur Android dans la 1.1.2. Import Health Connect branché dans la 1.2.0. Principe de Julien : mêmes fonctions sur les deux systèmes autant que possible.
3. Contact public : `brakzog@gmail.com`, partout.
4. Interrupteur dans Réglages pour couper Crashlytics et Firebase Performance : oui.
5. Découpage : 1.1.2 = A1, A4 (masquage), A5, A6, interrupteur de A2. 1.1.3 = anglais (A3).
6. Position exacte : retirer `ACCESS_FINE_LOCATION` du manifeste dans la 1.1.2 (A6).
7. La politique de confidentialité est servie par GitHub Pages depuis `master`, dossier `/docs`, à l'URL `https://brakzog.github.io/SwimBuddy/privacy_policy` (réglage modifié par Julien le 2026-12-30). Tout changement fusionné dans `master` est publié aussitôt : ne modifier `docs/` que dans la branche de la 1.1.2.

## Déjà fait avant de coder (Julien, 2026-12-30)

- [x] 1.1.1 en production ; tag `1.1.1` posé ; `fixJellyApi` et `fixGps` supprimées.
- [x] Numéro de build : géré automatiquement par Codemagic (`--build-number=$BUILD_NUMBER` dans les arguments de build Android et iOS). Claude Code ne touche jamais au numéro après le `+` du `pubspec.yaml`.
- [x] Play, Sécurité des données : journaux de plantage, diagnostics et ID d'appareil déclarés (collectés, non partagés).
- [x] Play, déclaration Health Connect comparée aux quatre permissions READ du manifeste.
- [x] App Store Connect, App Privacy mis à jour.
- [x] Règles Firestore, restrictions des clés API, symboles de débogage Crashlytics : Julien a coché la vérification, sans anomalie signalée dans la todo. Claude Code ne doit pas supposer plus.
- [x] Adresse de contact et URL de la politique fixées.

## Livrables rédigés (à placer dans le dépôt, dossier `roadmap/`, hors `docs/` qui est public)

- `roadmap/privacy_policy_1.1.2.md` : politique de confidentialité FR et EN, décrit le comportement de la 1.1.2. À copier vers `docs/privacy_policy.md` dans la branche de la 1.1.2 (A5).
- `roadmap/index_1.1.2.html` : page d'accueil à copier vers `public/index.html` (A5).
- `roadmap/store_forms_answers.md` : réponses Play (Sécurité des données, Health Connect, position) et App Store (App Privacy).
- `roadmap/store_listing_texts.md` : textes de fiche Play et App Store, FR et EN, notes de la 1.1.2.

## 0. Règles pour Claude Code

- Respecter aussi `CLAUDE.md` à la racine du dépôt (lire avant d'écrire, concision, ni emojis ni tirets cadratins, ne rien deviner).
- Gitflow : `master` ne contient que du code publié, `develop` est la branche d'intégration. Chaque étape ou sous-étape se fait sur `feature/<nom-court>` créée depuis `develop` (par exemple `feature/a1-cache-signalements`), avec des commits petits et lisibles, puis fusion dans `develop` par Julien. Claude Code ne pousse jamais sur `master` ni sur `develop`, ne fusionne pas, ne crée pas de tag et ne force aucun push : il prépare la branche et dit à Julien quoi fusionner. Détail des branches `release/` et `hotfix/` en section 3.
- Traiter une étape à la fois, dans l'ordre, sauf instruction contraire de Julien.
- Lire les fichiers concernés avant de les modifier. Relire seulement s'ils ont changé.
- Ne jamais deviner un nom de package, une version, une API, un flag. Vérifier sur pub.dev ou dans la doc officielle, et lancer `flutter pub get` avant de conclure qu'un package est compatible.
- Ne pas avaler d'exception sans la logger (`debugPrint` avec la stack).
- L'app est gratuite : aucun service payant ni plan Firebase payant sans accord explicite de Julien. Toute étape qui ajoute un coût potentiel doit le signaler avant de coder.
- Ne pas toucher à la signature Android, aux fichiers `google-services.json` / `GoogleService-Info.plist`, aux identifiants OAuth, ni à la configuration Codemagic. Si une étape l'exige, lister précisément ce que Julien doit faire lui-même.
- Ne pas lancer de build store ni publier, ne pas déployer Firebase Hosting. Julien le fait (section 3).
- À la fin de chaque étape : `flutter analyze`, lister explicitement ce que Julien doit tester à la main, cocher la case dans ce fichier et ajouter une ligne au Journal.
- Toute nouvelle donnée collectée ou nouvelle permission impose de mettre à jour les déclarations des stores (voir "Impact stores" de chaque étape).
- Environnement de Julien : Windows (PowerShell/cmd, donc `findstr` et non `grep`), projet dans `C:\SwimBuddy`, Flutter dans `C:\src\flutter`, tests via `adb logcat`.

## 1. Contexte projet

- App Flutter de suivi de natation en eau libre, gratuite. Package Android et bundle iOS : `com.jro.swimtracker`. Projet Firebase : `swimbuddy-app`.
- Contraintes SDK : Dart `>=3.10.0 <4.0.0`, Flutter `>=3.38.1`. Android `minSdk 26`. iOS deployment target 15.0.
- Dépendances principales (voir `pubspec.yaml`) : `flutter_riverpod`, `firebase_core`, `firebase_auth`, `firebase_crashlytics ^5.2.7`, `firebase_performance ^0.11.4+5`, `cloud_firestore`, `health`, `geolocator`, `geocoding`, `dio`, `flutter_local_notifications`, `google_sign_in`, `sign_in_with_apple`, `shared_preferences`, `intl`, `package_info_plus`.
- Authentification : Google et Apple (pas de connexion anonyme). Suppression de compte intégrée dans Réglages.
- Données Firestore : `users/{uid}/sessions` (sessions de nage : durée, distance, fréquence cardiaque, calories, températures, lieu, latitude et longitude) et `jellyfish_reports` (signalements communautaires, expirent après 24 heures). Règles : `users/{uid}/**` réservé au propriétaire ; `jellyfish_reports` lisible si connecté, création validée, pas de modification ni suppression. `createdBy` est facultatif à la création.
- Position : `LocationService` demande `LocationAccuracy.low` (délai 30 s, repli sur la dernière position connue). La position précise n'est donc pas nécessaire.
- Signalements méduses : Firestore (communauté), API ACRI Méduse, iNaturalist, OBIS et GBIF (requêtes par zone autour de la position). L'énumération contient aussi `meduseo` (aucun appel trouvé). Météo marine : Open-Meteo.
- Observabilité : `lib/core/services/observability_service.dart` (Crashlytics : gestionnaires d'erreurs globaux, `log`, `recordNonFatal` limité à une fois par 30 minutes et par clé ; ne jamais y mettre coordonnées, e-mail ni nom). Aucun identifiant utilisateur n'est attaché aux rapports (pas de `setUserIdentifier`). Plugins Gradle `google-services 4.5.0`, `firebase-perf 2.0.2`, `crashlytics 3.0.7`. Trace Performance `jellyfish_fetch`.
- Permissions Health Connect : seules READ (fréquence cardiaque, calories actives, distance, exercice) sont déclarées dans le manifeste.
- Santé : HealthKit côté iOS (canal natif `SwimHealthChannel.swift` dans `ios/Runner`), Health Connect côté Android via le package `health`.
- Code utile : `lib/core/services/` (auth, prefs, location, firestore, observability, notifications), `lib/features/jellyfish/`, `lib/features/health/services/health_service.dart`, `lib/features/settings/screens/settings_screen.dart`, `lib/features/auth/screens/login_screen.dart`, `lib/l10n/` (deux ARB non branchés).
- Structure `lib/` (5 779 lignes Dart) : `core/`, `features/` (auth, health, history, jellyfish, ocean, session, settings), `shared/`. Gros fichiers : `home_screen.dart` (1 393 lignes), `history_screen.dart` (761), `settings_screen.dart` (551). Aucun test dans le dépôt.
- Absent du code : spots favoris, objectifs, widgets, export, tracé GPS.
- CI : Codemagic, workflow configuré dans l'interface (pas de `codemagic.yaml` dans le dépôt). Un workflow construit l'AAB Android et l'IPA iOS, avec `--build-number=$BUILD_NUMBER`. L'IPA est publié vers App Store Connect. L'AAB est envoyé à la main dans Play Console. Voir section 3, point "Codemagic".
- Pages publiques : politique de confidentialité sur GitHub Pages (`master`, `/docs`) ; page de suppression de compte (`public/delete-account.html`) et page d'accueil (`public/index.html`) sur Firebase Hosting, `https://swimbuddy-app.web.app/`. Si le flux de suppression change dans l'app, mettre à jour la page.
- Déclarations des stores : voir `roadmap/store_forms_answers.md`.

## 2. Pièges connus

1. **Google Sign-In Android** : avec `google_sign_in` 7.x, `clientId` est ignoré sur Android, il faut `serverClientId` (client Web, type 3 du `google-services.json`). Une app distribuée par Google Play est signée avec la clé de signature Play, pas avec la clé d'upload : son SHA-1 doit être déclaré dans Firebase en plus de celui de la clé d'upload. Symptôme sinon : `GoogleSignInException(canceled, [16] Account reauth failed.)`.
2. **Google Sign-In iOS** : `CFBundleURLTypes` de `Info.plist` doit contenir le `REVERSED_CLIENT_ID` du `GoogleService-Info.plist` actuel.
3. **Plugin `health` Android** : `MainActivity` doit étendre `FlutterFragmentActivity`. Le manifeste doit contenir les permissions `android.permission.health.*` utilisées, l'intent-filter `androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE`, l'`activity-alias` `ViewPermissionUsageActivity` et le `<package>` de Health Connect dans `<queries>`. Sous Android 14, l'app Health Connect doit être installée séparément. `DISTANCE_SWIMMING` n'existe pas dans Health Connect : le warning `Datatype DISTANCE_SWIMMING not found in HC` est bénin.
4. **Conflit de dépendances** : `health` 13.3.1 dépend de `device_info_plus` ^12.1.0, donc de `win32` ^5. `package_info_plus` 10.x exige `win32` ^6. Rester sur `package_info_plus` ^9.0.1 tant que `health` n'est pas mis à jour.
5. **Suppression de compte** : `user.delete()` peut lever `requires-recent-login`. `AuthService._reauthenticate` gère Google et Apple. Ordre actuel : sous-collection `sessions`, document utilisateur, compte Auth. Toute nouvelle donnée sous `users/{uid}` doit être purgée par `deleteAccount()`. Un `WriteBatch` est limité à 500 opérations.
6. **Versions** : voir section 3. Les erreurs 90062 et 90186 d'App Store Connect surviennent si `CFBundleShortVersionString` n'est pas supérieur à la version déjà approuvée.
7. **Notifications méduses** : `BackgroundService.checkAndNotify()` n'est déclenché qu'à l'ouverture de l'app et au retour au premier plan. Aucun traitement en arrière-plan.
8. **Lectures Firestore** : passer par `sharedJellyfishFetchProvider`, jamais directement par `fetchNearbyJellyfish()`, sinon la récupération complète est lancée deux fois à l'ouverture (corrigé en A1). `_fetchCommunityReports` lit jusqu'à 300 documents.
9. **Version affichée** dans Réglages : lue dynamiquement via `package_info_plus`. Ne pas la remettre en dur.
10. **Tests non faisables par Julien** : pas de montre Android, donc les sessions Health Connect avec vraies données ne sont pas testables côté Android. Il a un iPhone avec Apple Watch et un téléphone Android 10 (Health Connect installé à la main).
11. **Dépôt public** : `google-services.json`, `GoogleService-Info.plist` et `lib/firebase_options.dart` sont versionnés et contiennent des clés API Firebase. Selon la doc Firebase, ces clés ne sont pas secrètes si elles sont restreintes aux API Firebase et si la sécurité repose sur les règles Firestore. Aucune clé privée, keystore ni mot de passe n'a été trouvé dans les fichiers suivis. Ne jamais committer de keystore, de clé de compte de service ni de fichier `.p8`/`.p12`. Les mots de passe de signature restent dans les variables Codemagic.
12. **Traductions non branchées** : `lib/l10n/app_fr.arb` et `app_en.arb` contiennent 28 clés chacun, mais il n'y a ni `l10n.yaml`, ni `generate: true`, ni usage d'`AppLocalizations`. Tous les textes visibles sont en dur en français, plus quelques textes en anglais (`'Firebase error: $e'` dans `main.dart`).
13. **Bouton d'import de l'Historique** : l'icône `download_outlined` de `history_screen.dart` ("Importer depuis Apple Watch") appelle un canal natif (`com.jro.swimtracker/health`) qui n'existe que sur iOS. Aucun équivalent Android : le bouton n'est affiché que sur iOS depuis A4 (`Platform.isIOS`). Ce n'est pas un export.
14. **Politique de confidentialité** : l'ancienne version (17 juin 2026) était dépassée (Health Connect, Apple, Crashlytics, Performance, OBIS, GBIF absents ; affirmait qu'aucune donnée personnelle n'est transmise aux sources de méduses alors que les coordonnées le sont ; suppression "en nous contactant" ; autre adresse de contact). Une nouvelle version est rédigée dans `roadmap/privacy_policy_1.1.2.md` (A5). Elle décrit la 1.1.2 : ne pas la publier avant.
15. **Manifeste fusionné** : une dépendance peut ajouter une permission au manifeste final même si `AndroidManifest.xml` ne la contient pas. Après le retrait de `ACCESS_FINE_LOCATION`, vérifier le résultat réel (voir A6).

## 3. Processus de release (commun à toutes les versions)

0. **Git (gitflow)** : quand les `feature/*` d'une version sont fusionnées dans `develop`, Julien crée `release/x.y.z` depuis `develop`. Sur cette branche : version, corrections de bugs trouvés en test, rien d'autre. Après approbation et publication sur les deux stores, fusion de `release/x.y.z` dans `master` puis dans `develop`, tag `x.y.z` sur `master`, sans préfixe `v` (comme le tag `1.1.1`). La fusion dans `master` publie aussi la politique de confidentialité (GitHub Pages) : la faire après l'approbation des stores. Un bug urgent en production se corrige sur `hotfix/x.y.z` créée depuis `master`, fusionnée dans `master` et `develop`, avec nouvelle version et nouveau tag.
1. **Version** : augmenter le nom de version dans `pubspec.yaml` (`1.1.2`, etc.), strictement supérieur à la dernière version approuvée sur l'App Store. Le numéro après le `+` est écrasé par `$BUILD_NUMBER`.
2. **Contrôles avant build** : `flutter pub get`, `flutter analyze`, "Impact stores" de chaque étape traité.
3. **Builds** : Julien lance le workflow Codemagic (Android + iOS) depuis la branche `release/*`. Il vérifie dans l'interface que le workflow construit bien cette branche.
4. **Tests** : Android via Play Console, test interne. iOS via TestFlight. Checklist de l'annexe A.
5. **Fiches** : textes dans `roadmap/store_listing_texts.md` (notes de version et nouveautés, FR et EN).
6. **Formulaires** : réponses dans `roadmap/store_forms_answers.md`. Les mettre à jour à chaque changement de données ou de permissions.
7. **Envoi en revue** : Play Console, release de production avec Managed publishing et au moins un pays (France aujourd'hui). App Store Connect : version en "release manuelle". Une seule version iOS en revue à la fois.
8. **Publication** : quand les deux revues sont approuvées, publier les deux le même jour, puis fusionner `release/x.y.z` dans `master` et `develop` et poser le tag.
9. **Firebase Hosting** : si `public/` a changé (page d'accueil, suppression de compte), Julien exécute `firebase deploy --only hosting`. Le déploiement n'est pas automatique (aucun déploiement automatique n'a été trouvé dans le dépôt).
10. **Après publication** : surveiller les plantages (Crashlytics) et la consommation Firestore. Mettre à jour les formulaires des stores selon "Impact stores" (en particulier : une fois la 1.1.2 en production, ne déclarer que la position approximative et passer les journaux de plantage et diagnostics en "facultatif").
11. **Codemagic** (étape à part, pas pour Claude Code) : Julien a demandé une revue du workflow. Option recommandée : le décrire dans un `codemagic.yaml` versionné, rédigé après vérification de la syntaxe dans la doc Codemagic. Ce fichier touche la signature : Julien le valide et le branche lui-même, sans secret dans le dépôt (les mots de passe restent dans les variables Codemagic). À traiter hors de l'urgence du 28 janvier.

Fenêtre saisonnière suggérée (hypothèse non vérifiée) : avoir livré les nouveautés visibles (spots, widgets, alertes) avant début juin, et éviter de pousser une grosse nouveauté en pleine saison (juillet-août) sans phase de test.

## 4. Plan de versions

| Version | Contenu | Échéance |
|---|---|---|
| 1.1.2 | A1, A2 (interrupteur), A4 (masquer l'import Android), A5, A6 (retrait de `ACCESS_FINE_LOCATION`, arrondi des signalements) | Mise en revue vers le 15 janvier 2027, en production avant le 28 janvier 2027 |
| 1.1.3 | A3 : anglais, double fermeture à l'import iOS ; A4 : étude de l'erreur de lecture HealthKit | Après la 1.1.2 |
| 1.2.0 | B1 spots favoris, B2 objectifs, import Health Connect sur Android (A4 suite) | Après 1.1.3 |
| 1.3.0 | D : widgets | Après B |
| 1.4.0 | E : alertes en arrière-plan sans serveur | Après B |
| 1.5.0 | F : parcours GPS et export, conditionnel | Décision de Julien |

Version actuelle : 1.1.1. Ne jamais publier un numéro inférieur ou égal à celui déjà approuvé sur l'App Store. L'étape P (visibilité) n'est pas liée à une version.

## 5. Étapes

### Étape A : maintenance

**A1. Réduire les lectures Firestore des signalements** (1.1.2)
- [x] Éviter la double récupération à l'ouverture (piège 8) : partager le résultat entre le `jellyfishProvider` et `checkAndNotify()`, ou mémoriser le dernier résultat quelques minutes. Le rafraîchissement manuel doit forcer une nouvelle récupération. Fait : `sharedJellyfishFetchProvider` partage la récupération en cours et garde un résultat complet 5 minutes (compte, rayon et période identiques).
- [x] Revoir le `limit(300)` de `_fetchCommunityReports` et, si possible, le justifier ou le réduire. Conservé et documenté dans le code : seuls les documents renvoyés sont lus, donc le baisser n'économise rien tant qu'il n'est pas atteint, et le filtre de distance est local. Limite connue : au-delà de 300 signalements actifs, le tri croissant garde les plus anciens. Tri inversé non appliqué : la page https://firebase.google.com/docs/firestore/query-data/index-overview ne confirme pas explicitement qu'aucun index n'est requis pour `where` et `orderBy` décroissant sur le même champ.
- Critères : une seule récupération complète par ouverture ; le rafraîchissement manuel fonctionne ; le comportement visible ne change pas.
- Impact stores : aucun. Coût : réduit.

**A2. Crashlytics et Performance : validation et interrupteur** (1.1.2)
- [x] Code présent (Crashlytics, `ObservabilityService`, Performance, plugins Gradle). Ne pas le refaire.
- [x] Interrupteur dans Réglages pour couper l'envoi des rapports de plantage et des mesures de performance. Vérifier dans la doc FlutterFire et Firebase les méthodes exactes pour désactiver la collecte (ne pas les deviner), mémoriser le choix dans `PrefsService`, l'appliquer au démarrage avant toute collecte. Activé par défaut. Texte du réglage en français, prévu pour l'anglais en 1.1.3. Fait : section Confidentialité, ligne "Rapports de plantage et de performance", `ObservabilityService.setEnabled` (`setCrashlyticsCollectionEnabled`, `setPerformanceCollectionEnabled`, `deleteUnsentReports`). Les SDK gardent le choix d'un lancement à l'autre ; pour Crashlytics, la coupure native s'applique au lancement suivant, les envois faits depuis Dart sont bloqués tout de suite.
- [x] Contrôler que `recordNonFatal` n'envoie aucune donnée personnelle : relire `jellyfish_service.dart` et `health_service.dart` ; le texte des exceptions peut contenir des URL avec coordonnées. Fait : seuls le type et le code de l'erreur sont envoyés, avec un contexte technique (statut HTTP, fournisseur). Les erreurs non interceptées gardent leur texte d'origine.
- [ ] Vérifier dans la console Firebase qu'un plantage de test (forcé temporairement, puis retiré) remonte depuis un build Play et un build TestFlight, et que les symboles iOS sont lisibles. Julien a coché la vérification de la configuration Codemagic sans détail : lui demander le résultat avant de supposer que les symboles sont envoyés.
- Impact stores : Play, Sécurité des données : journaux de plantage et diagnostics passent de "obligatoire" à "facultatif" quand l'interrupteur est publié (Google exige que tous les utilisateurs puissent refuser). Politique de confidentialité : déjà rédigée pour cet interrupteur. Coût : à confirmer sur la page de tarification Firebase avant toute montée de plan.

**A3. Anglais** (1.1.3)
- [ ] Brancher la génération : vérifier dans la doc Flutter officielle la configuration exacte (`l10n.yaml`, `generate: true`, délégués dans `MaterialApp`), puis `flutter gen-l10n`.
- [ ] Inventorier tous les textes en dur (écrans, dialogues, services, messages de notification) et compléter les ARB. Harmoniser `app_fr.arb` (blocs `@clé` manquants).
- [ ] Remplacer `'Firebase error: $e'` (main.dart) et `'Erreur: $e'` (import) par un message lisible, détail dans les logs.
- [ ] Double fermeture à l'import iOS (`_showImportDialog`, `history_screen.dart`) : si Firestore échoue après la lecture des séances, la fenêtre d'attente est déjà fermée et le `catch` ferme une fenêtre de trop, ce qui peut fermer l'écran principal. À traiter avec le texte `'Erreur: $e'` ci-dessus, dans le même `catch`.
- [ ] Notifications locales : prévoir comment elles lisent la langue (pas de contexte de widget).
- Critères : appareil en anglais, aucun texte français résiduel ; appareil en français, aucun changement.
- Impact stores : fiche anglaise (textes dans `roadmap/store_listing_texts.md`, captures à faire). Coût : zéro.

**A4. Bouton d'import de l'Historique** (masquer en 1.1.2, brancher en 1.2.0)
- [x] 1.1.2 : masquer le bouton d'import sur Android (piège 13). Rien d'autre ne change sur iOS.
- [x] 1.1.2 : ne plus avaler d'exception dans `NativeHealthService` : `catch (e)` doit logger (`ObservabilityService.recordNonFatal`). Fait : `PlatformException` est journalisée puis donne une liste vide, comme avant ; toute autre erreur est journalisée puis relancée, l'écran l'affiche comme avant. Type et code seulement.
- [ ] 1.1.3 : erreur de lecture HealthKit. Si la requête échoue, `SwimHealthChannel.swift` renvoie une liste vide : l'échec est invisible dans Crashlytics et l'écran affiche "0 session(s) trouvée(s)". À étudier avant de toucher au Swift.
- [ ] 1.2.0 : brancher l'import Android. `HealthService.fetchSwimmingWorkouts({days = 90})` lit déjà les séances `WORKOUT` via le package `health` mais aucun écran ne l'appelle. Vérifier que READ_EXERCISE suffit et qu'elle est demandée au moment de l'import. Même comportement visible que sur iOS.
- [ ] Revoir la détection de doublons (100 dernières sessions seulement).
- Critères : aucun message d'erreur technique visible sur Android ; l'import iOS fonctionne comme avant.
- Impact stores : aucun en 1.1.2. En 1.2.0, vérifier que les permissions Health Connect déclarées couvrent la lecture des séances.

**A5. Politique de confidentialité et pages publiques** (1.1.2)
- [ ] Copier `roadmap/privacy_policy_1.1.2.md` vers `docs/privacy_policy.md`. Vérifier chaque phrase contre le code : position approximative, signalements arrondis et non liés au compte, interrupteur Crashlytics et Performance, suppression de compte dans Réglages, contact `brakzog@gmail.com`. Si le code diffère, corriger le code ou signaler l'écart à Julien, ne pas modifier la politique seul.
- [ ] Copier `roadmap/index_1.1.2.html` vers `public/index.html`. Julien ajoute le lien App Store s'il le souhaite.
- [ ] `public/delete-account.html` : relire, cohérent avec la politique (contact `brakzog@gmail.com`).
- [ ] Julien déploie Firebase Hosting au moment de la release (section 3, point 9). La politique part en ligne à la fusion dans `master` (GitHub Pages).
- Critères : la politique décrit ce que les formulaires des stores déclarent, sans contradiction. L'URL de la politique ne change pas.
- Coût : zéro.

**A6. Cohérence code, déclarations et date limite Google** (1.1.2, prioritaire)
- [x] Retirer `android.permission.ACCESS_FINE_LOCATION` du manifeste. Garder `ACCESS_COARSE_LOCATION`. Vérifier dans la doc de `geolocator` (et sur la page de la version utilisée) le comportement avec la seule permission approximative, y compris le message de demande d'autorisation. Ne pas deviner.
- [ ] Après le build de la release, Julien vérifie dans Play Console (explorateur d'app bundles) que `ACCESS_FINE_LOCATION` n'apparaît plus dans le bundle, pas seulement dans le manifeste du dépôt (piège 15). Si un plugin la réintroduit, la retirer par une règle de fusion du manifeste (`tools:node="remove"`) en vérifiant la syntaxe dans la doc Android. Contrôle local du 2026-12-30 : absente du manifeste release fusionné (`:app:processReleaseMainManifest`), aucune règle `tools:node` nécessaire. Reste le contrôle de Julien sur le bundle réel.
- [ ] Ne pas envoyer la déclaration de position exacte demandée par la Play Console.
- [x] Arrondir la position des signalements avant l'écriture dans `submitUserReport` (de l'ordre du kilomètre ; par exemple deux décimales de latitude et de longitude, soit environ 1,1 km en latitude). Garder `position` (GeoPoint) et `lat`/`lng` cohérents (arrondis tous les deux). Vérifier que le filtre de proximité des alertes reste correct avec des positions arrondies. Ne pas ajouter `createdBy`.
- [x] `firestore.rules` : ré-indenter le fichier. Ne pas changer la logique sans accord de Julien.
- [x] Health Connect : le manifeste ne garde que les READ. Rechercher dans `lib/` toute écriture vers Health Connect ou HealthKit ; vérifier le nom des méthodes d'écriture dans la doc du package `health` avant de conclure.
- [x] iOS `Info.plist` : une description d'usage HealthKit a été modifiée en 1.1.1 ("SwimTracker writes swim session data to your Health app." retirée). Vérifier que chaque clé requise existe (`NSHealthShareUsageDescription`, `NSHealthUpdateUsageDescription` si l'écriture est utilisée) et que le texte correspond à l'usage réel, sinon Apple peut refuser. Constat du 2026-12-30 : les deux clés existent, mais l'app n'écrit rien dans HealthKit et le texte de `NSHealthUpdateUsageDescription` ne le dit pas ; celui de `NSHealthShareUsageDescription` ne cite ni les séances ni la température de l'eau, pourtant lues. Textes corrigés le même jour avec l'accord de Julien : lecture seule, séances et température de l'eau citées.
- [x] Délai de position porté de 15 à 30 s : la doc Google (`CurrentLocationRequest.Builder.setDurationMillis`) recommande une valeur aussi haute que raisonnable et situe à environ 30 s la limite au-delà de laquelle une position est improbable. Si rien n'arrive, l'accueil affiche "Position introuvable" au lieu du statut "favorable".
- [x] Distances sous 1 km affichées "moins de 1 km" dans l'accueil.
- [x] Pendant un signalement, bouton "Signaler cette zone" désactivé et libellé "Recherche de votre position" tant que la position est recherchée, pour éviter un doublon. Réactivé dès qu'il y a un résultat ou une erreur.
- [x] Mettre à jour la ligne d'état en tête de fichier et le Journal.
- Impact stores : Play (Sécurité des données : position approximative seulement ; Health Connect inchangé), App Store Connect (App Privacy). Voir `roadmap/store_forms_answers.md`.

**A7. Statut "favorable" affiché ou enregistré sans vérification** (version à fixer par Julien, branche à part)
- [ ] Séance démarrée sans position : elle est enregistrée avec le statut "favorable" (`_startSession` dans `home_screen.dart`) alors que rien n'a été vérifié.
- [ ] Erreur Firestore : la carte méduses affiche "favorable" au lieu de signaler que la vérification a échoué.
- [ ] Notification : distances encore en "0.4 km" (`showJellyfishAlert` dans `notification_service.dart`), à aligner sur "moins de 1 km".
- Critères : "favorable" n'apparaît et n'est enregistré que si la vérification a réellement abouti.

### Étape B : spots favoris, objectifs (v1.2.0)

**B1. Spots favoris**
- [ ] Modèle `Spot` (nom, latitude, longitude), 5 spots maximum, stockés localement via `PrefsService` (JSON dans `shared_preferences`). Pas de Firestore.
- [ ] Ajout depuis la position actuelle, nom proposé via le géocodage inverse déjà utilisé, renommage, suppression.
- [ ] Refactorer `fetchNearbyJellyfish()` pour accepter une position en paramètre et réutiliser le service météo marine pour un point donné.
- [ ] Écran d'accueil : choix du spot, avec température de mer, vagues et statut méduses pour ce spot.
- Critères : un spot ajouté survit à un redémarrage ; les données affichées correspondent au spot choisi ; documenter que les spots sont purement locaux ou les effacer à la suppression du compte.
- Impact stores : les coordonnées de spots partent vers les mêmes API externes ; vérifier la cohérence avec la politique. Coût : zéro.

**B2. Objectifs et progression**
- [ ] Objectif hebdomadaire ou mensuel (distance ou nombre de sessions) en préférences.
- [ ] Barre de progression, série de semaines consécutives, comparaison avec le mois précédent dans Historique.
- [ ] Calcul à partir des sessions déjà chargées (`SwimSession`).
- Critères : valeurs cohérentes avec l'Historique ; cas limites gérés.
- Impact stores : aucun. Coût : zéro.

### Étape C : chaîne de build

**C0. Version de Flutter sur Codemagic** (terminée par Julien, 2026-12-30)
- [x] Codemagic fixé sur Flutter 3.47.9. Flutter 3.47 demande au minimum Gradle 8.14 et AGP 8.11.1, les versions actuelles du dépôt.
- Ne pas passer à Flutter 3.50 avant la 1.1.2 : cette version exige Gradle 9.3.1 et AGP 9.1.1 (information de Julien), migration hors périmètre.
- Build 89 : Android OK, iOS compilé. Publication iOS en échec uniquement parce que la version 1.1.2 n'était pas déclarée dans App Store Connect, corrigé par Julien.

### Étape D : widgets (v1.3.0)

- [ ] Choisir l'approche : package candidat à évaluer (par exemple `home_widget`, à vérifier sur pub.dev : maintenance, compatibilité Flutter et plugin Android Gradle) ou widgets natifs.
- [ ] Contenu : température de la mer, statut Zone OK ou alerte, nom du spot choisi. Rafraîchissement à l'ouverture de l'app et par le système en best effort.
- [ ] Android d'abord.
- [ ] iOS (WidgetKit) : extension Xcode, identifiant de bundle supplémentaire, App Group, profil de provisioning. Cela touche le compte Apple Developer et la signature Codemagic : Claude Code prépare le code et liste ce que Julien doit configurer.
- Critères : le widget s'affiche et se met à jour sur un appareil réel ; lisible sans données.
- Impact stores : aucune nouvelle donnée. Nouvelles captures si mis en avant. Coût : zéro.

### Étape E : alertes en arrière-plan sans serveur (v1.4.0)

- [ ] Alternative gratuite à FCM + Cloud Functions : tâche périodique sur l'appareil. Candidats à vérifier : `workmanager` (Android), BGTaskScheduler (iOS), dont l'exécution reste décidée par le système.
- [ ] Interroger les spots favoris plutôt que le GPS : évite la permission de localisation en arrière-plan (revue Play et Apple lourdes).
- [ ] Refactorer `BackgroundService` et `NotificationService` pour fonctionner hors de l'interface (initialisation Firebase, préférences, authentification : à vérifier dans la doc du package).
- [ ] Éviter les doublons : mémoriser le dernier signalement notifié.
- [ ] Limiter la fréquence pour maîtriser les lectures Firestore ; envisager de n'utiliser que ACRI en arrière-plan.
- [ ] Présenter la fonction comme "vérification périodique", pas comme du temps réel.
- Critères : app fermée, une alerte sur un spot favori finit par notifier, sans doublon ; sans spot favori, aucun traitement.
- Impact stores : aucune nouvelle donnée si le GPS n'est pas utilisé. Coût : lectures Firestore à surveiller.

### Étape F : parcours GPS et export (v1.5.0, conditionnel)

À décider avec Julien avant de coder : le téléphone est rarement dans l'eau pendant une nage. Piste à évaluer en premier : récupérer la route d'entraînement depuis Apple Santé ou Health Connect (permission `READ_EXERCISE_ROUTE` côté Android ; vérifier ce que le package `health` expose).

- [ ] Il n'existe aucun export. Le droit à la portabilité cité dans la politique passe aujourd'hui par e-mail. Un export simple (CSV ou JSON des sessions via la feuille de partage) serait utile même sans tracé GPS.
- [ ] Si tracé GPS du téléphone : au premier plan uniquement dans un premier temps. La localisation en arrière-plan impose un service de premier plan Android, le mode d'arrière-plan iOS et une déclaration Play. Attention : une position précise ramènerait `ACCESS_FINE_LOCATION` et la déclaration Play retirée en 1.1.2.
- [ ] Stockage local de préférence ; `deleteAccount()` doit alors supprimer ces fichiers.
- [ ] Affichage du tracé sans fond de carte tiers (clé d'API avec facturation possible, conditions d'usage à vérifier).
- [ ] Export GPX par la feuille de partage, uniquement si des points existent.
- Impact stores : une position précise envoyée hors de l'appareil doit être déclarée. Coût : zéro si local.

### Étape P : visibilité (sans budget, hors versions)

Julien publie lui-même sur ses comptes. Claude Code ne poste rien.

- [x] Textes de fiche FR et EN : `roadmap/store_listing_texts.md`.
- [x] Page d'accueil publique : `roadmap/index_1.1.2.html` (A5).
- [ ] Demande d'avis dans l'app (après une session sauvegardée, jamais au premier lancement, au plus une fois par période) avec l'API officielle de chaque plateforme ; vérifier le package et ses règles sur pub.dev. Aucune incitation financière ni demande d'avis positif.
- [ ] Bouton "Partager l'app" dans Réglages (feuille de partage du système).
- [ ] Textes prêts à copier pour des posts dans des communautés de nage en mer, triathlon et plongée, avec captures d'écran. Respecter le règlement de chaque groupe.
- Coût : zéro.

## 6. Idées écartées ou à revoir plus tard

- Notifications push serveur (FCM + Cloud Functions) : plan Firebase payant. À revoir si l'app est monétisée.
- Partage de position en direct avec un proche : serveur temps réel, coût, responsabilité.
- Qualité de l'eau de baignade officielle : source française à identifier et conditions de réutilisation à vérifier.
- App dédiée montre (Apple Watch, Wear OS) : gros chantier natif pour un gain limité.
- Prévisions marées, vent, houle et "meilleur créneau" : à évaluer après vérification des variables d'Open-Meteo Marine et de ses conditions d'usage.
- Ouverture à d'autres pays : ACRI Méduse est centrée sur la France. Pays distribués aujourd'hui : France seulement.

## Annexe A : checklist de tests manuels

**Android**
- Démarrage sans erreur d'enregistrement du plugin `health` dans logcat (`adb logcat --pid <PID> | findstr /I "health GeneratedPluginRegistrant"`).
- Connexion Google (build installé depuis Play, donc signé par Play).
- Health Connect installé, permission demandée ou accordée, données lues.
- Permission de position : seule la position approximative est demandée ; météo marine et méduses fonctionnent.
- Alertes méduses sur l'accueil ; notifications à l'ouverture ou au retour au premier plan.
- Signalement de méduses : la position enregistrée dans Firestore est arrondie.
- Interrupteur Crashlytics et Performance : coupé puis app relancée, aucun rapport n'arrive dans la console après un plantage de test.
- Bouton d'import absent de l'Historique.
- Suppression de compte avec réauthentification Google ; vérifier dans Firestore et Firebase Auth.
- Version affichée dans Réglages égale à la version de `pubspec.yaml`.
- Non testable : session avec vraies données de montre Android.

**iOS**
- Connexion Google et connexion Apple.
- HealthKit : permission, import d'une session avec Apple Watch (le bouton d'import reste présent).
- Alertes méduses sur l'accueil ; signalement arrondi.
- Interrupteur Crashlytics et Performance.
- Suppression de compte avec réauthentification Apple.
- Version affichée dans Réglages.

## Journal

- 2026-07 : v1.0.1 soumise en revue Play (release 62, Managed publishing, France) et App Store (publication manuelle).
- 2026-12-29 : création de la roadmap.
- 2026-12-30 : relecture du dépôt public. Code de la 1.1.1 (commit `e43cc14`, `1.1.1+60`) : Crashlytics, Performance, OBIS et GBIF, règles Firestore (`createdBy` facultatif), permissions Health en lecture seule, description d'usage HealthKit modifiée. Julien : `fixJellyApi` fusionnée dans `master` et `develop`, tag `1.1.1` posé, passage au gitflow, branches `fixJellyApi` et `fixGps` supprimées.
- 2026-12-30 : todo partagée entre Julien et Claude, décisions 1 à 7 ci-dessus. Play Console : date limite du 28 janvier 2027 pour la permission de position exacte. Formulaires Play (Sécurité des données, Health Connect) et App Store (App Privacy) mis à jour par Julien. GitHub Pages passé sur `master`. Livrables rédigés : politique 1.1.2, page d'accueil, réponses aux formulaires, textes de fiche.
- 2026-12-30 : A6 codée sur `feature/a6-position-approximative` (non fusionnée) : `ACCESS_FINE_LOCATION` retirée du manifeste, signalements arrondis à deux décimales (écart maximal calculé 0,7 km en France, inférieur au rayon d'alerte minimal de 1 km), `firestore.rules` ré-indenté sans changement de logique, aucune écriture santé trouvée dans `lib/` ni `ios/Runner`. `flutter analyze` : 24 avertissements et infos, identiques à `develop`, aucune erreur. Textes HealthKit de `Info.plist` corrigés (lecture seule). Reste : tests sur appareils, contrôle du bundle dans Play Console.
- 2026-12-30 : A6, compléments sur la même branche : délai de position de 30 s, message "Position introuvable" sur l'accueil et au signalement, "moins de 1 km" au lieu des mètres. `flutter analyze` inchangé (24 avertissements et infos, aucune erreur). Constaté, non modifié : une séance démarrée sans position est enregistrée avec le statut "favorable" ; une erreur Firestore affiche aussi "favorable" ; la notification affiche encore des distances comme "0.4 km" ; aucun indicateur d'attente pendant l'envoi d'un signalement.
- 2026-12-30 : A6, dernier complément : bouton de signalement bloqué pendant la recherche de position ("Recherche de votre position"). `flutter analyze` inchangé (24 avertissements et infos, aucune erreur). Étape A7 ajoutée pour le statut "favorable" sans vérification et les distances de la notification.
- 2026-12-30 : A1 codée sur `feature/a1-lectures-firestore` (non fusionnée) : une seule récupération des méduses par ouverture, résultat gardé 5 minutes, requête Firestore inchangée. `flutter analyze` : 24 avertissements et infos, identiques à `develop`, aucune erreur (Flutter local 3.47.2). Limite connue : cache non lié à la position pendant 5 minutes. Reste : tests sur appareils.
- 2026-12-30 : Codemagic fixé sur Flutter 3.47.9, build 89 Android OK (information de Julien).
- 2026-12-30 : A2 codée sur `feature/a2-interrupteur-diagnostics` (non fusionnée) : interrupteur Crashlytics et Performance dans Réglages, activé par défaut, appliqué au démarrage avant les gestionnaires d'erreurs ; messages d'erreur bruts retirés des envois ; écran "Paramètres" renommé "Réglages", comme dans la politique. `flutter analyze` : 24 avertissements et infos, identiques à `develop`, aucune erreur (Flutter local 3.47.2). Écarts à traiter en A5 : la politique ne cite que les plantages alors que des erreurs sans plantage sont aussi envoyées, et la température de l'eau lue dans Apple Santé manque dans sa liste. Reste : tests sur appareils, plantage de test en console.
- 2026-12-30 : étape C0 ajoutée comme terminée (informations de Julien) : Codemagic sur Flutter 3.47.9 ; build 89, Android OK et iOS compilé, publication iOS en échec faute de version 1.1.2 déclarée dans App Store Connect, corrigé.
- 2026-12-30 : A4, partie 1.1.2, codée sur `feature/a4-masquer-import-android` (non fusionnée) : bouton d'import affiché sur iOS seulement, échecs de `NativeHealthService` journalisés sans message brut, affichage iOS inchangé. `flutter analyze` : 24 avertissements et infos, identiques à `develop`, aucune erreur (Flutter local 3.47.2). Deux points ajoutés pour la 1.1.3, non corrigés : double fermeture à l'import iOS (A3), erreur de lecture HealthKit renvoyée en liste vide (A4). Reste : tests sur appareils, dont l'import iOS sur un vrai téléphone avec des séances Apple Santé.
- Non vérifié à ce jour : version exacte en production par store, contenu détaillé des vérifications v8 à v10 (règles Firestore, clés API, symboles Crashlytics), configuration complète du workflow Codemagic, historique git complet (50 commits récupérés), versions de `workmanager` et `home_widget`, limites de caractères des fiches dans les consoles.
