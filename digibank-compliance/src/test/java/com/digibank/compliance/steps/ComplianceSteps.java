package com.digibank.compliance.steps;

import com.digibank.compliance.service.ComplianceService;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.jupiter.api.Assertions;

public class ComplianceSteps {

    private final ComplianceService service = new ComplianceService();
    private Double amount;
    private boolean result;

    @Given("un montant de transaction de {int}")
    public void unMontantDeTransactionDe(Integer montant) {
        this.amount = montant.doubleValue();
    }

    @When("le contrôle de conformité est exécuté")
    public void leControleDeConformiteEstExecute() {
        result = service.validateTransactionAmount(amount);
    }

    @Then("la transaction est acceptée")
    public void laTransactionEstAcceptee() {
        Assertions.assertTrue(result);
    }

    @Then("la transaction est rejetée")
    public void laTransactionEstRejetee() {
        Assertions.assertFalse(result);
    }
}
