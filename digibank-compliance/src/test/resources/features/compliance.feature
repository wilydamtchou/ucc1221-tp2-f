Feature: Validation des montants de transaction

  Scenario: Montant conforme
    Given un montant de transaction de 5000
    When le contrôle de conformité est exécuté
    Then la transaction est acceptée

  Scenario: Montant non conforme
    Given un montant de transaction de 20000
    When le contrôle de conformité est exécuté
    Then la transaction est rejetée
