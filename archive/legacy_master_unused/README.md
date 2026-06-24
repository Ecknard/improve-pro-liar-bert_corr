# Code archivé — résidus de fusion master/PE

Ces fichiers proviennent de la branche "master" du projet et ont été
laissés de côté lors de la fusion avec la branche "PE" (thumalien-enhanced).

Vérification effectuée (grep sur l'ensemble du projet) : **aucun de ces
fichiers n'est importé nulle part dans le code qui tourne réellement**.
Toute la persistance des données passe par `src/database/db_connector.py`,
qui couvre les mêmes besoins (connexion, schéma, requêtes) avec une
implémentation plus récente et activement maintenue.

- `connection.py` : couche SQLAlchemy alternative (utilise même des
  identifiants par défaut différents de ceux du reste du projet —
  `thumalien_secret` au lieu de `thumalien_password`).
- `repository.py` : pattern repository basé sur `models.py`.
- `models.py` : modèles SQLAlchemy déclaratifs.
- `schemas.py` (à la racine de `src/`) : modèles Pydantic associés.

Conservés ici pour référence/historique plutôt que supprimés purement.
Si tu n'en as pas besoin dans les 2-3 prochains mois, tu peux supprimer
ce dossier sans risque — rien dans le pipeline ne les utilise.
