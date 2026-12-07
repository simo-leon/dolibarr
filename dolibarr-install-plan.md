# Dolibarr — pack d'installation prêt pour le service électricité / MDF / salon

Préparé le 2026-12-05 ~12:15 (Africa/Casablanca). Simo a dit « عجبني دوليبار » et a demandé plus de détails (side chat, 2026-12-05 11:38) ; l'assistant lui a proposé d'installer Dolibarr en local avec ses vraies données et de tester un devis salon complet jusqu'à la facture. Il n'a pas encore répondu à cette proposition — ce pack est le travail de préparation, rien n'est installé.

## Ce qui est prêt

- **Catalogue services** : `dolibarr-services.csv` (28 lignes) — tous les prix du document source `workspace/your_files/electricite-mdf-prix-annonces/electricite-mdf-prix-annonces.docx` (9 pages), en français, prix « à partir de » en dirhams, avec les frais de déplacement par ville. Aucun prix inventé : chaque ligne vient du document.
- **Scénario de test** : un devis Pack Salon Confort (14 900 DH, le plus demandé) → accepté → commande → facture, avec acompte 50 % / 40 % à l'installation / 10 % à la livraison, comme dans les règles du document.

## Version et prérequis (vérifiés le 2026-12-05)

- Dolibarr **24.0.3**, dernière stable (11 nov. 2026), licence GPL, gratuit.
- PHP 7.1 à 8.5, MySQL/MariaDB, ~150 Mo de disque. Fonctionne sur hébergement mutualisé, pas besoin de VPS.
- Interface en français complète ; arabe partiel. Comptabilité marocaine (CGNC) : paramétrage ou module communautaire à prévoir plus tard — ne pas promettre la conformité comptable dès le départ.

## Modules à activer (et rien d'autre au début)

Tiers (clients/fournisseurs) · Propositions commerciales (devis) · Factures · Produits et Services + Stock (MDF, spots LED, prises) · Projets et Agenda (chantiers) · Banque. Le reste (RH, production…) reste éteint.

## Réglages de base

- Société : nom du service — **encore vide, Simo doit le donner** (le document laisse la place vide).
- Devise : MAD (dirham). Fuseau horaire : Africa/Casablanca. Langue : français.
- Téléphone WhatsApp du service — **encore vide, Simo doit le donner**.
- Garantie proposée (non confirmée) : 3 mois électricité, 6 mois MDF — à confirmer avec son ami avant de la promettre à un client.

## Deux options d'installation — décision à Simo

1. **Sur son Hostinger (recommandé)** : sous-domaine (ex. `gestion.jemlaenligne.com`), base MySQL créée dans hPanel, fichiers `htdocs` du zip uploadés, puis assistant d'installation dans le navigateur (`/install/`). Avantage : il l'ouvre depuis son téléphone, comme ses autres sites (PHP 8.3.37 sur l'hôte). Il faut choisir le nom du sous-domaine.
2. **Essai local dans cette VM** : PHP 8.3.6 + MySQL 8.0.46 déjà présents ici, serveur `php -S` possible pour un essai. Avantage : rien à toucher sur l'hébergeur. Inconvénient : Simo ne peut pas l'ouvrir depuis son téléphone.

Dans les deux cas, après l'assistant : créer le fichier `install.lock`, importer `dolibarr-services.csv`, puis faire le scénario de test (devis Confort → facture).

## Points faibles à lui dire franchement (déjà expliqués le 2026-12-05 11:38)

- Interface un peu ancienne, pas très moderne.
- Mobile limité : site web utilisable sur téléphone, mais pas d'application officielle forte. Le module SmartInterventions (application technicien : interventions du jour, photos, signature client, hors-ligne) est payant sur Dolistore.
- Support = communauté uniquement, pas d'entreprise joignable par téléphone.
- Plus tard, s'il maîtrise Dolibarr, il peut vendre son installation + formation à d'autres artisans — même modèle que le système COD (code gratuit, argent dans l'installation et le support).

## Ce qu'il reste à Simo

1. Choisir : Hostinger (sous-domaine) ou essai local ici.
2. Donner le nom du service + le numéro WhatsApp.
3. Confirmer la garantie (3 mois / 6 mois) avec son ami.
4. Donner le nom du sous-domaine s'il choisit Hostinger.
