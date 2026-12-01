Le ruleset actif de main impose une pull request et la réussite des checks kraken / lint-test et kraken / build-push.
Le job kraken / lint-test exécute Ruff et Pytest : une erreur de lint ou un test en échec bloque la fusion.
Le job kraken / build-push dépend de lint-test et vérifie la construction Docker ; la publication sur GHCR est réservée à main.
