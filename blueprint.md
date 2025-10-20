# Blueprint de l'application de veille technologique

## Vue d'ensemble

L'objectif est de créer une application mobile Flutter simple et fluide pour la veille technologique. L'application récupère des articles via l'API NewsAPI, les affiche un par un, et permet à l'utilisateur de les sauvegarder ou de les ignorer.

## Fonctionnalités clés

*   **Récupération d'articles :** Utilise l'API NewsAPI pour obtenir les derniers articles sur la technologie.
*   **Navigation par balayage :**
    *   Glissement vers la droite pour l'article suivant.
    *   Glissement vers la gauche pour l'article précédent.
*   **Actions sur les articles :**
    *   **Sauvegarder :** Un bouton "cœur" envoie les détails de l'article à une API externe (`http://api.viadex.fr/link`) pour sauvegarde.
    *   **Ignorer :** Un bouton "croix" pour passer à l'article suivant.
*   **Affichage des articles :** Chaque article est présenté sur une carte contenant :
    *   Le titre
    *   La description
    *   La source
    *   La date de publication
    *   Un lien cliquable vers l'article complet.
*   **Cache local :** Les articles chargés sont mis en cache pour permettre la navigation hors ligne.

## Plan de développement

### Étape 1 : Configuration du projet
- [x] Nettoyer le fichier `main.dart` initial.
- [x] Ajouter les dépendances nécessaires dans `pubspec.yaml` :
    - `http` : Pour les appels API.
    - `flutter_swiper_view` : Pour la navigation par cartes à balayer.
    - `shared_preferences` : Pour le cache local.
    - `url_launcher` : Pour ouvrir les liens des articles.
    - `intl` : Pour le formatage des dates.
- [ ] Mettre à jour `GEMINI.md` pour refléter les nouvelles dépendances.

### Étape 2 : Modèles et Services
- [ ] Créer un modèle `article.dart` pour représenter un article.
- [ ] Développer un `news_service.dart` pour :
    - Récupérer les articles depuis NewsAPI.
    - Gérer le cache des articles avec `shared_preferences`.
- [ ] Développer un `viadex_service.dart` pour envoyer les données à l'API de sauvegarde.

### Étape 3 : Interface Utilisateur (UI)
- [ ] Concevoir l'écran principal `home_screen.dart`.
- [ ] Utiliser un `FutureBuilder` pour gérer l'état de chargement des articles.
- [ ] Implémenter le `Swiper` pour afficher les cartes d'articles.
- [ ] Créer un widget `article_card.dart` personnalisé pour afficher les informations de chaque article.
- [ ] Ajouter les boutons d'action (cœur et croix) sur la carte.

### Étape 4 : Logique et État
- [ ] Gérer l'index de l'article actuel.
- [ ] Implémenter la logique pour les actions des boutons :
    - L'appel au `viadex_service` lors du clic sur le cœur.
    - Le passage à l'article suivant pour les deux actions.
- [ ] Gérer l'ouverture des URL avec `url_launcher`.

### Étape 5 : Finalisation
- [ ] Styliser l'application pour une apparence propre et moderne.
- [ ] Ajouter des indicateurs de chargement et de gestion des erreurs.
- [ ] Tester l'application en modes en ligne et hors ligne.
