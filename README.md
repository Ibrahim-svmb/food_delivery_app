# 🍔 Food Delivery App

Application mobile Flutter de **livraison de nourriture** avec authentification Firebase, gestion de panier, paiement par carte bancaire et suivi de livraison en temps réel.

---

## 📱 Fonctionnalités

- **Authentification** — Inscription et connexion sécurisées via Firebase Auth (email / mot de passe).
- **Menu du restaurant** — Catalogue de plats organisé par catégories avec onglets dynamiques :
  - 🍔 Burgers · 🥗 Salades · 🍟 Accompagnements · 🍰 Desserts · 🥤 Boissons
- **Page produit** — Détails d'un plat avec description, prix et sélection d'add-ons personnalisables.
- **Panier** — Ajout, modification de la quantité et suppression d'articles avec calcul automatique du total.
- **Adresse de livraison** — Saisie et modification de l'adresse de livraison directement depuis l'application.
- **Paiement** — Page de paiement avec saisie sécurisée des informations de carte bancaire (`flutter_credit_card`).
- **Reçu de commande** — Génération automatique d'un ticket de caisse détaillé (articles, add-ons, total, adresse).
- **Suivi de livraison** — Estimation du temps de livraison avec une page de progression dédiée.
- **Sauvegarde des commandes** — Persistance des commandes dans Cloud Firestore.
- **Mode sombre / clair** — Basculement dynamique du thème via un `ThemeProvider`.
- **Navigation fluide** — Sliver App Bar avec tab bar intégrée et navigation par drawer.

---

## 🏗️ Architecture du projet

Le projet suit une architecture **Provider** (gestion d'état) avec séparation des responsabilités en couches.

```
lib/
├── main.dart                            # Point d'entrée de l'application
├── firebase_options.dart                # Configuration Firebase générée
├── components/
│   ├── my_button.dart                   # Bouton réutilisable
│   ├── my_cart_tile.dart                # Carte d'un article du panier
│   ├── my_current_location.dart         # Widget d'adresse de livraison
│   ├── my_description_box.dart          # Encart de description (frais, délai)
│   ├── my_drawer.dart                   # Menu latéral (Drawer)
│   ├── my_drawer_tile.dart              # Élément du Drawer
│   ├── my_food_tile.dart                # Carte d'un plat dans le menu
│   ├── my_quantity_selector.dart        # Sélecteur de quantité (+/-)
│   ├── my_receipt.dart                  # Affichage du reçu de commande
│   ├── my_sliver_app_bar.dart           # App Bar rétractable (Sliver)
│   ├── my_tab_bar.dart                  # Barre d'onglets des catégories
│   └── my_textfield.dart                # Champ de texte personnalisé
├── models/
│   ├── food.dart                        # Modèle Food, FoodCategory, Addon
│   ├── cart_item.dart                   # Modèle CartItem
│   └── restaurant.dart                  # Provider Restaurant (menu, panier, logique)
├── pages/
│   ├── login_page.dart                  # Page de connexion
│   ├── register_page.dart               # Page d'inscription
│   ├── home_page.dart                   # Page d'accueil / menu
│   ├── food_page.dart                   # Page détaillée d'un plat
│   ├── cart_page.dart                   # Page panier
│   ├── payement_page.dart               # Page de paiement
│   ├── delivery_progress_page.dart      # Page de suivi de livraison
│   └── settings_page.dart               # Page de paramètres
├── services/
│   ├── auth/
│   │   ├── auth_gate.dart               # Redirection conditionnelle (connecté/non)
│   │   ├── auth_service.dart            # Service d'authentification Firebase
│   │   └── login_or_register.dart       # Bascule connexion / inscription
│   └── database/
│       └── firestore.dart               # Service Firestore (sauvegarde des commandes)
└── themes/
    ├── dark_mode.dart                   # Thème sombre
    ├── light_mode.dart                  # Thème clair
    └── theme_provider.dart              # Provider de thème (bascule clair/sombre)
```

---

## 🔧 Technologies et dépendances

| Technologie                     | Utilisation                                      |
|---------------------------------|--------------------------------------------------|
| **Flutter** (SDK ≥ 3.12.0)     | Framework UI multiplateforme                     |
| **Provider**                    | Gestion d'état réactive                          |
| **Firebase Core**               | Initialisation de Firebase                       |
| **Firebase Auth**               | Authentification par email / mot de passe        |
| **Cloud Firestore**             | Base de données NoSQL (stockage des commandes)   |
| **flutter_credit_card**         | Widget de saisie de carte bancaire               |
| **intl**                        | Formatage des dates et heures                    |
| **collection**                  | Utilitaires de comparaison de listes             |

---

## 🔥 Services Firebase

L'application est connectée au projet Firebase **fooddeliveryapp-babf4** et utilise les services suivants :

| Service             | Utilisation                              |
|---------------------|------------------------------------------|
| **Authentication**  | Gestion des comptes utilisateurs         |
| **Cloud Firestore** | Stockage des commandes passées           |

---

## 🍽️ Menu du restaurant

L'application propose un menu riche avec **17 articles** répartis en 5 catégories :

| Catégorie          | Articles                                                                  |
|--------------------|---------------------------------------------------------------------------|
| 🍔 **Burgers**    | Classic CheeseBurger, Aloha Burger, BBQ Burger, Blue Moon Burger, Vegetarian Burger |
| 🥗 **Salades**    | Asian Sesame Salad, Caesar Salad, Greek Salad, Quinoa Salad, Southwest Salad        |
| 🍟 **Sides**      | Spiced Side, Garlic Bread, Loaded Fries, Onion Rings, Sweet Potato Fries            |
| 🍰 **Desserts**   | Chocolate Cake, Fruit Salad                                                          |
| 🥤 **Boissons**   | Coca Cola, Orange Juice                                                               |

Chaque article dispose d'**add-ons personnalisables** avec un supplément de prix.

---

## 🚀 Installation et lancement

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (≥ 3.12.0)
- Un émulateur Android/iOS ou un appareil physique connecté
- Un projet Firebase configuré (ou utiliser la configuration existante)

### Étapes

1. **Cloner le dépôt**
   ```bash
   git clone <url-du-repo>
   cd food_delivery_app_1
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer Firebase** *(si nécessaire)*
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

---

## 📂 Assets

L'application utilise des images locales pour illustrer le menu :

```
assets/images/
├── burgers/        # Images des burgers
├── salads/         # Images des salades
├── sides/          # Images des accompagnements
├── desserts/       # Images des desserts
└── drinks/         # Images des boissons
```
