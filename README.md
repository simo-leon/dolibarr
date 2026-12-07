# Dolibarr — Électricité / MDF / Salon (Jemla En Ligne)

Dolibarr 24.0.4 pour l'activité drop servicing de Simo : électricité, MDF et
ameublement de salons (base Casablanca, zone : El Jadida, Settat, Mohammedia,
Bouznika, Skhirat, Temara, Khemisset, Kenitra, Salé, Rabat).

## Contenu de ce dépôt

- `dolibarr-services.csv` — 27 services avec prix « à partir de » en DH
  (électricité, MDF, packs salon, déplacements par ville).
- `dolibarr-install-plan.md` — plan d'installation (version, modules, réglages,
  deux options : Hostinger ou essai local).
- `dolibarr-restore-2026-12-06.sh` — restauration après un remplacement de VM :
  attend PHP + MySQL, recrée la base `dolibarr`, importe la sauvegarde
  2026-12-05 seulement si les tables manquent, puis démarre le serveur.

## Ce qui n'est PAS dans ce dépôt

- Le code Dolibarr lui-même (clone de https://github.com/Dolibarr/dolibarr,
  version 24.0.4) — trop volumineux pour ce dépôt, à récupérer séparément.
- `htdocs/conf/conf.php` (mot de passe base de données) — ne jamais commiter.
- Les sauvegardes `backups/*.sql` (contiennent le hash du mot de passe admin)
  — ne jamais commiter.
- `start-dolibarr.sh` — le script local de démarrage n'est pas encore inclus
  (le script de restauration l'appelle) ; à ajouter plus tard.
- `.env` et tout fichier avec un secret — ne jamais commiter.

## Accès (installation locale actuelle)

- URL (via Tailscale) : http://100.124.253.11:8080/
- Chaîne de test : devis PR2612-0001 → commande SO2612-0001 → facture
  IN2612-0001 (Pack Confort, 14 900 DH).
- Le serveur local est `php -S 0.0.0.0:8080` sur `htdocs` ; la base MySQL
  s'appelle `dolibarr`.

## Restaurer après un remplacement de VM

```bash
bash dolibarr-restore-2026-12-06.sh
# log : ~/workspace/dolibarr-restore-2026-12-06.log
```

Le script attend que PHP et MySQL soient installés, recrée la base et
l'utilisateur depuis `conf.php`, importe la sauvegarde seulement si la table
`llx_product` manque, puis démarre le serveur et vérifie la page de login.
