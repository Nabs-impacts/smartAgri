# SmartAgri — Backend

## IA réelle (staging et production seulement)

Le backend utilise par défaut `INFERENCE_MODE=stub`, un mode simulé réservé au développement et aux tests. Le mode `gemini` appelle l'API Gemini de Google pour classer une photo parmi les labels du catalogue. Il est interdit en local et dans les tests, et ne doit être activé qu'en staging ou en production.

### Variables à définir

- `INFERENCE_MODE=gemini` pour activer l'inférence réelle.
- `APP_ENV=staging` ou `APP_ENV=production`.
- `GEMINI_API_KEY` : clé API Google AI Studio, obligatoire en mode `gemini`.
- `GEMINI_MODEL` : nom du modèle de vision, par défaut `gemini-2.5-flash`.
- `GEMINI_TIMEOUT_SECONDS` : délai maximal d'un appel, par défaut `25`.
- `GEMINI_MAX_CONFIDENCE` : confiance maximale acceptée, par défaut `0.9`.
- `GEMINI_MAX_IMAGES` : nombre maximal d'images envoyées par diagnostic, par défaut `3`.
- `INFERENCE_DAILY_LIMIT` : plafond global d'appels réels par jour UTC, par défaut `150`.
- `ALLOW_REAL_INFERENCE_OUTSIDE_PROD` : permet d'autoriser exceptionnellement le mode `gemini` hors staging et production, par défaut `false`.

La clé se crée dans Google AI Studio. Le nom exact du modèle Flash gratuit actuel peut changer : vérifiez-le dans AI Studio puis ajustez `GEMINI_MODEL`. Le client n'utilise aucun SDK Google : il appelle directement l'API REST avec `httpx`.

### Comportement hors production

En local ou en test, `INFERENCE_MODE=gemini` refuse de démarrer sauf si `ALLOW_REAL_INFERENCE_OUTSIDE_PROD=true` et si `GEMINI_API_KEY` est renseignée. Les tests n'effectuent jamais d'appel réseau réel à Gemini. En staging et en production, la clé est obligatoire.

### Plafond quotidien

Un compteur Redis est incrémenté à chaque appel réel. La clé est propre au jour UTC et expire après 48 heures. Au-delà de `INFERENCE_DAILY_LIMIT`, le diagnostic passe à `failed` avec le code `INFERENCE_DAILY_LIMIT` et aucun résultat simulé n'est présenté comme réel.

### Codes d'erreur d'inférence

- `INFERENCE_UNAVAILABLE` : délai dépassé, erreur 5xx après une nouvelle tentative, ou service indisponible.
- `INFERENCE_RATE_LIMITED` : réponse 429 de l'API Gemini, sans nouvelle tentative.
- `INFERENCE_INVALID_RESPONSE` : réponse JSON invalide ou autre erreur 4xx.
- `INFERENCE_NOT_A_PLANT` : image inexploitable, floue, non végétale, ou aucune prédiction valide.
- `INFERENCE_DAILY_LIMIT` : plafond quotidien global atteint.

La source utilisée est enregistrée dans le champ `inference_source` du diagnostic (`stub` ou `gemini:<modèle>`). Les diagnostics antérieurs ont une valeur nulle, interprétée comme `stub`.

### AVERTISSEMENT

Sur l'offre gratuite de l'API Gemini, le contenu envoyé peut être utilisé par Google pour améliorer ses produits. Réservez donc le mode `gemini` à des photos de test. Pour de vrais utilisateurs, passez au niveau payant de l'API (contenu non utilisé pour l'amélioration des produits) ou utilisez un modèle hébergé localement.
