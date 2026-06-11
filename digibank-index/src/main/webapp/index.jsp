<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digi Bank - Accueil</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            max-width: 900px;
            width: 100%;
            padding: 50px;
            text-align: center;
        }

        .logo {
            font-size: 48px;
            margin-bottom: 20px;
            color: #667eea;
        }

        h1 {
            color: #333;
            margin-bottom: 20px;
            font-size: 36px;
        }

        .version {
            color: #888;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .description {
            color: #555;
            font-size: 16px;
            line-height: 1.8;
            margin: 30px 0;
            text-align: justify;
        }

        .features {
            background: #f5f5f5;
            padding: 30px;
            border-radius: 8px;
            margin: 30px 0;
            text-align: left;
        }

        .features h3 {
            color: #667eea;
            margin-bottom: 15px;
        }

        .features ul {
            list-style: none;
            padding: 0;
        }

        .features li {
            padding: 8px 0;
            color: #555;
            border-bottom: 1px solid #ddd;
        }

        .features li:last-child {
            border-bottom: none;
        }

        .features li:before {
            content: "✓ ";
            color: #667eea;
            font-weight: bold;
            margin-right: 10px;
        }

        .description h2 {
            color: #667eea;
            margin-top: 20px;
            margin-bottom: 15px;
            font-size: 20px;
        }

        .description p {
            margin-bottom: 15px;
        }

        .section-box {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 8px;
            margin: 25px 0;
            border-left: 4px solid #667eea;
        }

        .section-box h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .section-box.highlighted {
            background: linear-gradient(135deg, #f0f4ff 0%, #f8f9ff 100%);
            border-left-color: #764ba2;
        }

        .functional-list, .requirements-list {
            list-style: none;
            padding: 0;
        }

        .functional-list li, .requirements-list li {
            padding: 12px 0;
            color: #555;
            border-bottom: 1px solid #e0e0e0;
            font-size: 15px;
            line-height: 1.6;
        }

        .functional-list li:last-child, .requirements-list li:last-child {
            border-bottom: none;
        }

        .requirements-list li {
            font-size: 14px;
        }

        .about-section {
            background: #f5f5f5;
            padding: 25px;
            border-radius: 8px;
            margin: 30px 0;
            border-top: 3px solid #667eea;
        }

        .about-section h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .about-section p {
            color: #555;
            font-size: 14px;
            line-height: 1.8;
            margin-bottom: 10px;
        }

        .links {
            margin: 40px 0 0 0;
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-block;
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
            font-size: 14px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-secondary:hover {
            background: #f5f5f5;
            transform: translateY(-2px);
        }

        .api-info {
            background: #e8f4f8;
            padding: 20px;
            border-left: 4px solid #667eea;
            margin: 30px 0;
            text-align: left;
            border-radius: 5px;
        }

        .api-info h4 {
            color: #667eea;
            margin-bottom: 10px;
        }

        .api-info p {
            color: #555;
            font-size: 14px;
            font-family: 'Courier New', monospace;
            margin: 5px 0;
        }

        footer {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #eee;
            color: #888;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">🏦</div>
        <h1>Digi Bank</h1>
        <div class="version">Version 1.0 - Atelier 2</div>

        <div class="description">
            <h2>Présentation générale</h2>
            <p>
                <strong>Digi Bank</strong> est un projet fil rouge correspondant à l'implémentation du système bancaire
                central d'une nouvelle banque numérique. Ce projet sert de support commun pour construire progressivement
                une vision cohérente d'une architecture cloud appliquée à un système réel, critique et évolutif.
            </p>
            <p>
                Digi Bank est une banque numérique en phase de lancement qui souhaite proposer à ses clients
                une offre bancaire entièrement digitalisée, avec une expérience fluide, sécurisée et disponible en continu.
                Pour cela, elle doit mettre en place un <strong>Digital Core Banking System</strong>, c'est-à-dire une
                plateforme centralisée capable de gérer les opérations bancaires essentielles.
            </p>
        </div>

        <div class="section-box">
            <h3>Fonctions Principales</h3>
            <ul class="functional-list">
                <li><strong>Gestion des Clients</strong> : création et mise à jour des profils, informations personnelles, statut et historique</li>
                <li><strong>Gestion des Comptes</strong> : ouverture, consultation, mise à jour et clôture de comptes bancaires</li>
                <li><strong>Gestion des Transactions</strong> : virements, dépôts, retraits, paiements et consultation d'historique</li>
                <li><strong>Crédit et Prêts</strong> : enregistrement des demandes, suivi des échéances et gestion du cycle de vie</li>
                <li><strong>Conformité et Sécurité</strong> : mécanismes KYC, AML, contrôle d'accès et traçabilité</li>
                <li><strong>Open Banking</strong> : exposition contrôlée via API à des partenaires externes</li>
            </ul>
        </div>

        <div class="section-box highlighted">
            <h3>Exigences et Contraintes</h3>
            <ul class="requirements-list">
                <li>📈 <strong>Disponibilité élevée</strong> : fonctions essentielles toujours accessibles</li>
                <li>🔒 <strong>Sécurité forte</strong> : protection dès la conception, données sensibles protégées</li>
                <li>⚡ <strong>Scalabilité</strong> : support de la croissance progressive du nombre de clients et opérations</li>
                <li>🛡️ <strong>Fiabilité des transactions</strong> : cohérence et traçabilité des opérations critiques</li>
                <li>🔄 <strong>Résilience</strong> : limitation de l'impact des défaillances partielles</li>
                <li>📋 <strong>Conformité</strong> : respect des contraintes réglementaires (KYC, AML, RGPD)</li>
                <li>🔗 <strong>Ouverture et Intégration</strong> : API maîtrisées pour partenaires externes</li>
            </ul>
        </div>

        <div class="features">
            <h3>Architecture Modulaire (Atelier 2)</h3>
            <ul>
                <li>Module Partagé (Shared) : entités communes et utilitaires</li>
                <li>Module Client (Customer) : gestion des profils clients</li>
                <li>Module Compte (Account) : gestion des comptes bancaires</li>
                <li>Module Transaction : gestion des opérations financières</li>
                <li>Module Conformité (Compliance) : contrôles et conformité</li>
                <li>Module Index : page d'accueil et documentation</li>
            </ul>
        </div>

        <div class="api-info">
            <h4>📡 Accès aux APIs REST</h4>
            <p><strong>Base URL:</strong> http://localhost:8080/digibank-app/api/</p>
            <p><strong>Endpoints disponibles:</strong></p>
            <p>• GET /api/index - Informations générales</p>
            <p>• POST /api/customers - Créer un client</p>
            <p>• GET /api/customers - Lister les clients</p>
            <p>• POST /api/accounts - Créer un compte</p>
            <p>• GET /api/accounts - Lister les comptes</p>
            <p>• POST /api/transactions - Créer une transaction</p>
            <p>• GET /api/transactions - Lister les transactions</p>
            <p>• GET /api/compliance/validate/{amount} - Valider un montant</p>
        </div>

        <div class="links">
            <a href="http://localhost:8080/digibank-app/api/" class="btn btn-primary">📡 API REST</a>
            <a href="<%= request.getContextPath() %>/docs" class="btn btn-secondary">📚 Documentation</a>
        </div>

        <div class="about-section">
            <h3>Projet Fil Rouge</h3>
            <p>
                Digi Bank est un projet pédagogique d'architecture cloud appliqué à un système bancaire réel.
                Il couvre l'apprentissage progressif des notions d'architecture monolithique, de microservices,
                de haute disponibilité, de résilience, de scalabilité et de sécurité.
            </p>
            <p>
                <strong>Responsable pédagogique :</strong> Ing. Willy Damtchou<br>
                <strong>Licence :</strong> Professionnelle Cloud Computing - UDM<br>
                <strong>Période :</strong> Juin 2026
            </p>
        </div>

        <footer>
            <p><strong>Digi Bank - Système Bancaire Central Numérique</strong></p>
            <p>Travaux Pratiques - Projet Fil Rouge</p>
            <p>Licence Professionnelle Cloud Computing - Université des Montagnes</p>
            <p>Responsable : Ing. Willy Damtchou | Juin 2026</p>
        </footer>
    </div>
</body>
</html>

