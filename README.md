# TP Flutter - Clicker Game

**Étudiant :** Prats Noah  
**Module :** Flutter  
**Projet :** Mini jeu de type "clicker"

---

## Présentation du projet

J'ai réalisé une application Flutter de type **clicker game** avec deux pages principales :

- **Page Jeu** (`GamePage`)  
  - Affiche le score en temps réel  
  - Bouton principal pour gagner des points manuellement  
  - Liste de machines automatiques (upgrades) qui ajoutent des points automatiquement  
  - Le score est mis à jour grâce à un `ChangeNotifier` partagé avec `Provider`

- **Page Options** (`SettingsPage`)  
  - Permet de modifier le nom / pseudo du joueur  
  - Permet d’activer un mode **Turbo** qui double les points gagnés  
  - Les changements sont visibles immédiatement sur la page de jeu

La navigation est gérée par un **router Flutter** via `MaterialApp` avec la propriété `routes` (`/game` et `/settings`).

---

## Architecture / partage de données

L’état global de l’application est géré dans la classe `GameState` qui étend `ChangeNotifier`.  
Elle contient notamment :

- le score actuel  
- le nom du joueur  
- l’activation du mode turbo  
- la liste des upgrades (machines automatiques)

Le package **`provider`** est utilisé pour exposer `GameState` au reste de l’application via `ChangeNotifierProvider` dans `main.dart`.

---

## Fonctionnalités implémentées

- **Clic manuel :**
  - +1 point par clic en mode normal  
  - +2 points par clic en mode turbo  

- **Machines automatiques (upgrades) :**
  - Machine basique : 1 clic toutes les 10 secondes  
  - Machine rapide : 1 clic toutes les 3 secondes  
  - Mega machine : 5 clics toutes les 5 secondes  
  - Le coût de chaque machine augmente à chaque achat  
  - Les points sont ajoutés automatiquement à intervalles réguliers

- Le mode turbo multiplie les gains (clic manuel + machines automatiques).

---

## État d’avancement

- [x] Projet Flutter fonctionnel, clonable et démarrable  
- [x] Deux pages reliées par un router (`/game` et `/settings`)  
- [x] Utilisation de widgets de mise en page (`Scaffold`, `AppBar`, `Column`, `Row`, `Center`, `Padding`, `Card`, `ListView`, etc.)  
- [x] Partage d’état avec `Provider` / `ChangeNotifier`  
- [x] Fonctionnalités du jeu opérationnelles  
- [ ] Améliorations graphiques / animations (non indispensables pour ce TP)

---

## Lien vers le dépôt Git

Dépôt GitHub :  
https://github.com/noahnono1500/game_clicker
