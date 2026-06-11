# Digi Bank - Atelier 2 : Architecture Monolithique Initiale (Application Legacy)

## Contexte et Objectifs

Cet atelier porte sur la mise en place d'une **architecture monolithique modulaire** pour la plateforme digitale Digi Bank, utilisant **Jakarta EE**, **Maven multi-modules**, **PostgreSQL**, **JPA/Hibernate** et **WildFly**.

### Objectifs spécifiques

- **A1.1** : Mettre en place un environnement de développement Java/Jakarta EE complet
- **A1.2** : Créer et configurer un projet Maven multi-modules
- **A1.3** : Structurer une application monolithique modulaire autour des domaines `shared`, `customer`, `account`, `transaction`, `compliance` et `index`
- **A1.4** : Configurer PostgreSQL et WildFly pour l'exécution
- **A1.5** : Développer des entités, services, dépôts et ressources REST
- **A1.6** : Exécuter des tests unitaires JUnit
- **A1.7** : Écrire et lancer des scénarios BDD avec Cucumber
- **A1.8** : Déployer l'application et vérifier son bon fonctionnement

---

## Description du projet

Cloud Architecture

Travaux Pratiques : Projet Fil Rouge

Licence professionnelle Cloud Computing
Université des Montagnes

Par Ing. Willy Damtchou

Juin 2026

### Présentation générale

Dans le cadre de ce cours, les travaux pratiques s’appuient sur un projet fil rouge intitulé Digi Bank, correspondant à l’implémentation du système bancaire central d’une nouvelle banque numérique appelée Digi Bank. Ce projet sert de support commun à l’ensemble des ateliers afin de permettre aux étudiants de construire progressivement une vision cohérente d’une architecture cloud appliquée à un système réel, critique et évolutif. L’idée n’est pas seulement de manipuler des concepts théoriques, mais de les appliquer à une plateforme bancaire moderne confrontée à des exigences fortes de modularité, de sécurité, de disponibilité, de conformité et de montée en charge.

Digi Bank est une banque numérique en phase de lancement. Elle souhaite proposer à ses clients particuliers et professionnels une offre bancaire entièrement digitalisée, accessible via web et mobile, avec une expérience fluide, sécurisée et disponible en continu. Pour cela, elle doit mettre en place un Digital Core Banking System, c’est-à-dire une plateforme centralisée et numérisée capable de gérer les opérations bancaires essentielles et d’orchestrer les principaux services de la banque.

### Définition du système Digi Bank

Digi Bank est le système bancaire central de Digi Bank. Il constitue le cœur applicatif qui prend en charge les opérations critiques de la banque, notamment la gestion des clients, des comptes, des transactions, des paiements, des produits de crédit et des contrôles de conformité. Contrairement à une application monolithique classique, Digi Bank est pensé comme une plateforme moderne, modulaire et ouverte, capable d’évoluer dans le temps, de s’intégrer à des partenaires externes et de supporter une croissance progressive de l’activité.

Le système s’appuie sur une logique d’architecture cloud moderne. Cela signifie qu’il doit être conçu pour être déployé dans un environnement distribué, pour supporter des accès simultanés, pour continuer à fonctionner malgré certaines défaillances et pour intégrer la sécurité dès la phase de conception. À terme, la plateforme pourra s’ouvrir à des partenaires fintech, à des services de paiement tiers, à des solutions de scoring, ainsi qu’à des interfaces d’open banking via API.

### Mission confiée aux étudiants

La mission confiée aux étudiants consiste à concevoir progressivement l’architecture cible de Digi Bank pour Digi Bank. Il ne s’agit pas de développer un système bancaire complet dans toutes ses dimensions techniques, mais de proposer, atelier après atelier, une architecture cohérente, justifiée et adaptée aux besoins métier de la banque. Chaque atelier viendra enrichir le même projet, en faisant évoluer la compréhension du système depuis le cadrage initial jusqu’aux choix avancés de structuration, de robustesse et de sécurité.

Les étudiants devront donc raisonner comme une équipe d’architectes chargée de préparer la plateforme numérique centrale de la banque. Ils devront analyser les besoins, identifier les fonctions essentielles, structurer les composants, proposer des mécanismes de communication, prendre en compte les contraintes de charge et de disponibilité, puis intégrer les exigences de sécurité et de conformité.

### Fonctions principales du système

Le système Digi Bank devra couvrir au minimum les fonctions suivantes :
- Gestion des clients : création et mise à jour des profils clients, gestion des informations personnelles, statut du client et historique administratif.
- Gestion des comptes : ouverture, consultation, mise à jour et clôture des comptes bancaires.
- Gestion des transactions et paiements : virements, dépôts, retraits, paiements et consultation d'historique.
- Crédit et prêts : enregistrement des demandes, suivi des échéances et gestion du cycle de vie des produits de crédit.
- Conformité et sécurité : intégration des mécanismes KYC, AML, contrôle des accès, journalisation et traçabilité.
- Open banking et API management : exposition contrôlée de certaines fonctions à des partenaires externes ou à des services tiers autorisés.

Ces fonctions ne doivent pas être vues comme de simples modules techniques, mais comme des domaines métier qui vont guider les décisions d'architecture dans les ateliers successifs.

### Contraintes et exigences du projet

Le système Digi Bank doit répondre à plusieurs exigences structurantes, directement liées à la nature sensible d’un système bancaire :
- Disponibilité élevée : les fonctions essentielles doivent rester accessibles avec un minimum d'interruption.
- Fiabilité des transactions : les opérations critiques doivent être traitées de manière cohérente et traçable.
- Sécurité forte : les accès, les données et les échanges doivent être protégés dès la conception.
- Scalabilité : le système doit pouvoir supporter une augmentation progressive du nombre de clients et d'opérations.
- Résilience : la plateforme doit limiter l'impact des défaillances partielles et continuer à fonctionner de manière acceptable.
- Conformité : certaines fonctions doivent respecter les contraintes réglementaires liées à l'identité, à la lutte contre la fraude et à la protection des données.
- Ouverture et intégration : le système doit pouvoir interagir avec des services externes via des API maîtrisées.

Ces contraintes expliquent pourquoi le projet Digi Bank est particulièrement adapté à un cours d'architecture cloud : il oblige à articuler les besoins métier avec les exigences non fonctionnelles les plus importantes des systèmes modernes.

### Périmètre pédagogique

Dans ce projet fil rouge, les étudiants ne sont pas évalués sur la mise en production réelle d’une banque numérique, mais sur leur capacité à analyser, structurer, modéliser et justifier une architecture. Le projet est donc utilisé comme support d’apprentissage pour appliquer les notions du cours : monolithe, microservices, haute disponibilité, résilience, scalabilité, élasticité, sécurité by design et design patterns d'architecture.

Chaque atelier correspond à une étape du raisonnement architectural. Le premier atelier porte sur le cadrage du système. Les suivants permettront d'explorer la structuration monolithique, la décomposition en microservices, l'usage des design patterns, la robustesse opérationnelle et l'intégration de la sécurité.

### Résultat attendu du projet fil rouge

À la fin du parcours, les étudiants devront être capables de proposer une vision architecturale cohérente de Digi Bank pour Digi Bank, en montrant qu’ils savent relier les besoins fonctionnels aux choix techniques. Le résultat attendu n’est donc pas un simple schéma isolé, mais une démarche de conception argumentée, progressive et réaliste, fondée sur les principes étudiés dans le cours.

---

## Architecture UCC 122-1

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Digi Bank Application                         │
│                      (digibank-app WAR)                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                       │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐  │
│  │   Customer      │  │    Account       │  │   Transaction    │  │
│  │    Module       │  │     Module       │  │     Module       │  │
│  ├─────────────────┤  ├─────────────────┤  ├─────────────────┤  │
│  │ • Entity        │  │ • Entity        │  │ • Entity        │  │
│  │ • Repository    │  │ • Service       │  │ • Service       │  │
│  │ • Service       │  │ • REST Resource │  │ • REST Resource │  │
│  │ • REST Resource │  │                 │  │                 │  │
│  └────────┬────────┘  └────────┬────────┘  └────────┬────────┘  │
│           │                    │                    │             │
│  ┌────────────────────────────────────────────────┐              │
│  │         Compliance Module  │   Index Module   │              │
│  ├────────────────────────────────────────────────┤              │
│  │ • Service         │ • REST Resource            │              │
│  │ • REST Resource   │                            │              │
│  └────────────────────────────────────────────────┘              │
│           │                                                      │
│  ┌────────▼────────────────────────────────────────────────┐    │
│  │              Shared Module (digibank-shared)            │    │
│  ├─────────────────────────────────────────────────────────┤    │
│  │  • BaseEntity (JPA @MappedSuperclass)                   │    │
│  │  • ApiResponse (DTO commune)                            │    │
│  └─────────────────────────────────────────────────────────┘    │
│           │                                                      │
│  ┌────────▼──────────────────────────────────────┐              │
│  │      JAX-RS / DigiBankApplication             │              │
│  │      @ApplicationPath("/api")                 │              │
│  └────────┬───────────────────────────────────────┘              │
│           │                                                      │
│  ┌────────▼──────────────────────────────────────┐              │
│  │   JPA Persistence Unit (digibankPU)           │              │
│  │   + Hibernate ORM + Infinispan Cache          │              │
│  └────────┬───────────────────────────────────────┘              │
│           │                                                      │
├─────────────────────────────────────────────────────────────────┤
│  WildFly 33.0.2.Final Application Server                         │
├─────────────────────────────────────────────────────────────────┤
│           │                                                      │
│  ┌────────▼──────────────────────────────────────┐              │
│  │     JDBC DataSource (java:/jdbc/DigiBankDS)   │              │
│  │     PostgreSQL Driver Module                  │              │
│  └────────┬───────────────────────────────────────┘              │
│           │                                                      │
├─────────────────────────────────────────────────────────────────┤
│                      PostgreSQL Database                         │
│                    (digibank_db / digibank_user)                │
└─────────────────────────────────────────────────────────────────┘
```

---

## Structure du Projet Maven Multi-Modules

```
digibank-parent/
├── pom.xml (parent, gère versions et dépendances communes)
│
├── digibank-shared/              (Infrastructure commune)
│   ├── pom.xml
│   └── src/main/java/com/digibank/shared/
│       └── model/
│           └── BaseEntity.java
│       └── dto/
│           └── ApiResponse.java
│
├── digibank-customer/            (Gestion des clients)
│   ├── pom.xml
│   └── src/main/java/com/digibank/customer/
│       ├── model/
│       │   └── Customer.java
│       ├── repository/
│       │   └── CustomerRepository.java
│       ├── service/
│       │   └── CustomerService.java
│       └── api/
│           └── CustomerResource.java
│
├── digibank-account/             (Gestion des comptes)
│   ├── pom.xml
│   └── src/main/java/com/digibank/account/
│       ├── model/
│       │   └── Account.java
│       ├── service/
│       │   └── AccountService.java
│       └── api/
│           └── AccountResource.java
│
├── digibank-transaction/         (Gestion des transactions)
│   ├── pom.xml
│   └── src/main/java/com/digibank/transaction/
│       ├── model/
│       │   └── Transaction.java
│       ├── service/
│       │   └── TransactionService.java
│       └── api/
│           └── TransactionResource.java
│
├── digibank-compliance/          (Contrôles de conformité)
│   ├── pom.xml
│   └── src/main/java/com/digibank/compliance/
│       ├── service/
│       │   └── ComplianceService.java
│       └── api/
│           └── ComplianceResource.java
│   └── src/test/java/com/digibank/compliance/
│       ├── service/
│       │   └── ComplianceServiceTest.java
│       ├── steps/
│       │   └── ComplianceSteps.java
│       └── RunCucumberTest.java
│   └── src/test/resources/
│       └── features/
│           └── compliance.feature
│
├── digibank-index/               (Point d'entrée API)
│   ├── pom.xml
│   └── src/main/java/com/digibank/index/
│       └── api/
│           └── IndexResource.java
│
└── digibank-app/                 (Module d'assemblage - WAR)
    ├── pom.xml (finalName: digibank-app)
    └── src/main/
        ├── java/com/digibank/app/
        │   └── DigiBankApplication.java
        └── resources/META-INF/
            └── persistence.xml
```

---

## Prérequis Techniques

- **JDK 17** ou compatible Jakarta EE
- **Apache Maven 3.9+**
- **PostgreSQL 18+**
- **WildFly 33.0.2.Final**
- **IntelliJ IDEA** ou **Visual Studio Code**
- **Git**

### Commandes de vérification

```bash
java -version       # Java 17.0.16
mvn -version        # Maven 3.9.11
psql --version      # PostgreSQL 18.4
```

---

## Installation et Configuration

### 1. Configuration Base PostgreSQL

```sql
CREATE DATABASE digibank_db;
CREATE USER digibank_user WITH PASSWORD 'digibank_pwd';
GRANT ALL PRIVILEGES ON DATABASE digibank_db TO digibank_user;
```

### 2. Configuration WildFly 33.0.2.Final

#### 2.1 Téléchargement et installation

```bash
# Télécharger WildFly 33.0.2.Final
# https://github.com/wildfly/wildfly/releases/download/33.0.2.Final/wildfly-33.0.2.Final.zip
```

#### 2.2 Installation du driver PostgreSQL

1. Créer le répertoire module :
```bash
mkdir -p WILDFLY_HOME/modules/system/layers/base/org/postgresql/main/
```

2. Placer `postgresql-42.7.11.jar` et le fichier `module.xml` :

```xml
<?xml version="1.0" encoding="UTF-8"?>
<module xmlns="urn:jboss:module:1.5" name="org.postgresql">
    <resources>
        <resource-root path="postgresql-42.7.11.jar"/>
    </resources>
    <dependencies>
        <module name="javax.api"/>
        <module name="javax.transaction.api"/>
    </dependencies>
</module>
```

#### 2.3 Configuration du datasource

Éditer `WILDFLY_HOME/standalone/configuration/standalone.xml` :

```xml
<datasource jndi-name="java:/jdbc/DigiBankDS" pool-name="DigiBankDS" enabled="true" use-java-context="true">
    <connection-url>jdbc:postgresql://localhost:5432/digibank_db</connection-url>
    <driver>postgresql</driver>
    <security user-name="digibank_user" password="digibank_pwd"/>
</datasource>

<driver name="postgresql" module="org.postgresql">
    <driver-class>org.postgresql.Driver</driver-class>
</driver>
```

#### 2.4 Création utilisateur admin

```bash
WILDFLY_HOME/bin/add-user.sh
# Management User
# username: admin
# password: admin
```

---

## Build et Déploiement

### Compilation complète

```bash
cd digibank-parent
mvn clean install
```

### Déploiement avec WildFly (démarrer WildFly d'abord)

#### Via Maven plugin

```bash
mvn clean install wildfly:deploy
```

**Note** : Le plugin WildFly est configuré pour :
- **Skip=true** par défaut sur le parent POM (tous les modules JAR)
- **Skip=false** sur `digibank-app` POM uniquement (WAR déployé)

Cela évite le déploiement inutile des modules JAR individuels sur WildFly.

#### Via copie manuelle

```bash
cp digibank-app/target/digibank-app.war \
   WILDFLY_HOME/standalone/deployments/
```

### Démarrage de WildFly

```bash
# macOS / Linux
WILDFLY_HOME/bin/standalone.sh

# Windows
WILDFLY_HOME\bin\standalone.bat
```

---

## Exécution et Tests

### URL d'accès de l'application

```
http://localhost:8080/digibank-app
```

Les endpoints REST sont accessibles sous `/api/` :

```
http://localhost:8080/digibank-app/api/
```

### Exemples de requêtes REST

#### 1. Index (accueil)
```bash
curl http://localhost:8080/digibank-app/api/index
```

**Réponse** : `Welcome to Digi Bank API`

#### 2. Créer un client
```bash
curl -X POST http://localhost:8080/digibank-app/api/customers \
  -H "Content-Type: application/json" \
  -d '{"firstName":"Ali","lastName":"Diallo","email":"ali.diallo@digibank.com"}'
```

#### 3. Lister les clients
```bash
curl http://localhost:8080/digibank-app/api/customers
```

#### 4. Créer un compte
```bash
curl -X POST http://localhost:8080/digibank-app/api/accounts \
  -H "Content-Type: application/json" \
  -d '{"accountNumber":"ACC001","balance":5000.0}'
```

#### 5. Valider un montant de conformité
```bash
curl http://localhost:8080/digibank-app/api/compliance/validate/5000
curl http://localhost:8080/digibank-app/api/compliance/validate/25000
```

### Tests JUnit

```bash
mvn test
```

Exécute :
- `ComplianceServiceTest` (tests unitaires du service de conformité)
- Autres tests unitaires présents

### Tests Cucumber (BDD)

```bash
mvn test -pl digibank-compliance
```

Exécute les scénarios BDD définis dans `compliance.feature` :
- Montant conforme (≤ 10000) ✅
- Montant non conforme (> 10000) ❌

---

## Configuration Maven - Points Clés

### Parent POM (digibank-parent/pom.xml)

- **Gère les versions** : JDK 17, Jakarta EE 10.0.0, JUnit 5.10.2, Cucumber 7.15.0, JUnit Platform 1.10.2
- **DependencyManagement** : Jakarta EE API en scope `provided`
- **PluginManagement** : WildFly Maven Plugin 5.0.0.Final avec `skip=true` (par défaut)

### Module App POM (digibank-app/pom.xml)

- **Packaging** : `war`
- **finalName** : `digibank-app` (détermine le nom du fichier et l'URL)
- **Dépendances** : Tous les modules (shared, customer, account, transaction, compliance, index)
- **Plugin WildFly** : Override avec `skip=false` pour activer le déploiement

---

## Problèmes Rencontrés et Solutions

### 1. Artifact not found : `junit-platform-suite-api:pom:5.10.2`

**Cause** : Dépendance `junit-platform-suite-api` présente mais pas l'implémentation.

**Solution** : Ajouter `junit-platform-suite` au `digibank-compliance/pom.xml` :
```xml
<dependency>
    <groupId>org.junit.platform</groupId>
    <artifactId>junit-platform-suite</artifactId>
    <version>${junit.platform.version}</version>
    <scope>test</scope>
</dependency>
```

### 2. Plugin WildFly not found

**Cause** : Plugin non déclaré en `pluginManagement` au niveau parent.

**Solution** : Ajouter `<build><pluginManagement>` au parent POM.

### 3. Déploiement WildFly échoue : `ClassNotFoundException`

**Cause** : Plugin tentait de déployer chaque module JAR individuellement, sans résoudre les dépendances internes.

**Solution** : Configurer le parent avec `skip=true` et `digibank-app` avec `skip=false` pour n'assembler que le WAR final.

### 4. Chemin Cucumber incorrect

**Cause** : Annotation `@SelectClasspathResource("features")` au lieu du chemin réel `"features"`.

**Solution** : Vérifier le chemin exact du répertoire source et utiliser `"features"`.

---

## Fichier de Déploiement

### Emplacement du WAR sur WildFly

Une fois déployé, le fichier WAR se trouve dans le **content repository** :

```
WILDFLY_HOME/standalone/data/content/f3/29ba2a18abdf4a5b5d34ac79689e4bc4af4c1f/content
```

Le répertoire `standalone/deployments/` reste vide en mode **managed**.

---

## Technologies Utilisées

| Composant | Version | Rôle |
|---|---|---|
| Java | 17.0.16 | Langage de programmation |
| Jakarta EE | 10.0.0 | Framework d'entreprise |
| Maven | 3.9.11 | Build et gestion de dépendances |
| PostgreSQL | 18.4 | Base de données |
| WildFly | 33.0.2.Final | Serveur d'application |
| Hibernate | 6.4.4.Final | ORM / Persistance JPA |
| JUnit | 5.10.2 | Framework de test |
| Cucumber | 7.15.0 | Framework BDD |
| JUnit Platform | 1.10.2 | Runner d'exécution de tests |

---

## Livrables et Résultats

✅ Projet Maven multi-modules complet
✅ Tous les modules métier (shared, customer, account, transaction, compliance, index)
✅ Persistance JPA avec PostgreSQL
✅ Endpoints REST opérationnels
✅ Tests unitaires JUnit (ComplianceServiceTest)
✅ Scénarios Cucumber BDD (compliance.feature)
✅ Déploiement automatisé sur WildFly
✅ Application accessible et fonctionnelle

---

## Prochaines Étapes

- Enrichissement du domaine métier (TransactionRepository, AccountRepository en DB)
- Sécurité (authentification JWT, chiffrement des données sensibles)
- Validation et contraintes métier avancées
- Monitoring et logs structurés
- Documentation API (Swagger/OpenAPI)
- Performance et cache distribué
- Tests d'intégration et de charge
