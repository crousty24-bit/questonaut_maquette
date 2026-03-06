
---

# 🚀 Questonaut – Habit Tracker

Questonaut est une application web de **suivi d’habitudes gamifiée** qui aide les utilisateurs à rester réguliers dans leurs objectifs personnels grâce à un système simple de validation quotidienne et de progression.

Beaucoup de personnes se fixent des objectifs comme faire du sport, apprendre une compétence, maintenir une discipline de travail ou installer des routines quotidiennes. Pourtant, ces objectifs sont souvent abandonnés faute de suivi et de motivation sur le long terme. Le problème n’est pas de savoir quoi faire, mais de réussir à rester constant jour après jour.

Questonaut propose une solution simple : les utilisateurs créent leurs habitudes, suivent leur progression et gagnent de l’expérience (XP), des niveaux et des badges en restant réguliers.

🌌 L’univers visuel de l’application s’inspire de **l’exploration spatiale** : chaque habitude devient une mission et chaque progression représente une avancée dans une quête personnelle.

---

# 🧭 Parcours utilisateur

1️⃣ L’utilisateur arrive sur la **page d’accueil**, qui présente le concept de l’application : suivre ses habitudes comme une mission d’exploration.

2️⃣ Il crée un compte avec son **email et un mot de passe**.

3️⃣ Une fois connecté, il accède à son **dashboard personnel**.

4️⃣ L’utilisateur peut créer une nouvelle habitude en renseignant :

- 📝 un nom
    
- 📄 une description
    
- 🏷 une catégorie
    
- ⚡ un niveau de difficulté
    

5️⃣ Chaque jour, il peut **valider les habitudes qu’il a réalisées**.

6️⃣ Lorsqu’une habitude est validée :

- ⭐ l’utilisateur gagne de l’XP
    
- 📈 sa progression augmente
    
- 🏅 il peut débloquer des badges ou monter de niveau
    

7️⃣ Le dashboard permet de visualiser :

- 📋 ses habitudes
    
- 📊 sa progression
    
- 🏆 ses badges
    
- 🚀 son niveau actuel
    

L’application transforme ainsi la progression personnelle en une **quête spatiale gamifiée**.

---

# ⚙️ Architecture technique

## 🗄 Base de données

La base de données est organisée autour des entités suivantes :

### 👤 Users

- id
    
- email
    
- password_digest
    
- total_xp
    
- level
    

### 📌 Habits

- id
    
- user_id
    
- name / title
    
- description
    
- category
    
- difficulty
    
- created_at
    

### 📅 HabitLogs (history)

- id
    
- habit_id
    
- date
    
- completed
    

### 🏅 Badges

- id
    
- name
    
- description
    
- icon
    

### 🧑‍🚀 UserBadges

- id
    
- user_id
    
- badge_id
    
- unlocked_at
    

### 🎯 Challenges (optionnel)

- id
    
- name
    
- duration
    
- xp_reward
    

Cette structure permet de relier clairement **les utilisateurs, leurs habitudes et leur progression**.

---

# 🎨 Frontend

L’interface utilisateur comprend plusieurs composants principaux.

## 🏠 Page d’accueil

- présentation du projet
    
- pitch de l’application
    
- bouton d’inscription
    

## 🧑‍🚀 Dashboard utilisateur

- résumé des habitudes
    
- XP et niveau
    
- badges et personnalisation
    
- progression
    

## 📋 Gestion des habitudes

- création d’une habitude
    
- modification / suppression
    
- mise à jour
    
- archivage
    

## ✅ Suivi quotidien

- bouton de validation d’habitude
    

## 📊 Statistiques et progression

- badges obtenus
    
- progression globale
    
- statistiques par habitude
    

Un peu de **JavaScript dynamique** sera utilisé pour :

- valider une habitude sans recharger la page
    
- afficher la progression en temps réel
    
- améliorer l’expérience utilisateur.
    

---

# 🧠 Backend

Le backend sera développé avec **Ruby on Rails**.

Il devra gérer :

- 🔐 authentification des utilisateurs
    
- 📌 création et gestion des habitudes
    
- 📅 enregistrement des validations quotidiennes
    
- ⭐ calcul de l’XP
    
- 🚀 gestion des niveaux
    
- 🏅 attribution des badges
    
- 📊 statistiques utilisateur
    

---

# 👥 Organisation de l’équipe

L’équipe est complète, victime du succès incroyable de notre projet d’app virale 😎🚀

Les rôles peuvent être répartis de la manière suivante :

- ⚙️ développement backend (Rails, base de données)
    
- 🎨 développement frontend (interface et interactions)
    
- 🔗 intégration des fonctionnalités
    
- 🧭 amélioration UX / design
    

---

# 🧱 Minimum Viable Product (MVP)

La première version fonctionnelle devra permettre :

- 👤 créer un compte
    
- 🔐 se connecter
    
- 📌 créer une habitude
    
- 📋 voir la liste de ses habitudes
    
- ✅ valider une habitude pour la journée
    
- 💾 enregistrer les validations en base de données
    

Interface simple :

**Dashboard**

- liste des habitudes
    
- bouton **“valider aujourd’hui”**
    

❗ Pas encore de gamification avancée.

L’objectif est d’avoir **une application fonctionnelle dès la fin de la première semaine**.

---

# 🏆 Version finale présentée au jury

La deuxième semaine permettra d’ajouter plusieurs améliorations.

## 🎮 Gamification

- ⭐ XP
    
- 🚀 niveaux
    
- 🏅 badges
    

## 📊 Statistiques

- streak actuel
    
- meilleur streak
    
- taux de réussite
    

## 🌌 Améliorations UX

- dashboard plus visuel
    
- animations
    
- thème espace / science-fiction
    

## 🎯 Fonctionnalités supplémentaires possibles

- gestion des streaks
    
- historique détaillé
    
- catégories d’habitudes
    

L’objectif est d’avoir une application **complète, gamifiée et agréable à utiliser**.

---

# 🧑‍🏫 Mentor du projet

Mentor technique :

**Dimitri KIAVU**  
(ancien élève THP)
