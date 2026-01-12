@IsTest
private class TestAccountCasesController {

    @IsTest
    static void testFindCasesBySubject() {

        // 1️⃣ Création des données de test
        Account testAccount = new Account(Name = 'Test Account');
        insert testAccount;

        Case case1 = new Case(
            Subject = 'Problème connexion',
            Status = 'New',
            Priority = 'High',
            AccountId = testAccount.Id
        );
        Case case2 = new Case(
            Subject = 'Question facturation',
            Status = 'New',
            Priority = 'Medium',
            AccountId = testAccount.Id
        );
        insert new List<Case>{case1, case2};

        // 2️⃣ Appel de la méthode à tester
        List<Case> results = AccountCasesController.findCasesBySubject(
            testAccount.Id,
            'connexion'
        );

        // 3️⃣ Vérification
        System.assertEquals(1, results.size(), 'Il doit y avoir exactement 1 case correspondant au sujet');
        System.assertEquals('Problème connexion', results[0].Subject);

        // 4️⃣ Cas avec chaîne vide
        List<Case> emptyResults = AccountCasesController.findCasesBySubject(
            testAccount.Id,
            ''
        );
        System.assertEquals(0, emptyResults.size(), 'Chaîne vide doit retourner une liste vide');

        // 5️⃣ Cas avec accountId null
        List<Case> nullAccountResults = AccountCasesController.findCasesBySubject(
            null,
            'connexion'
        );
        System.assertEquals(0, nullAccountResults.size(), 'AccountId null doit retourner une liste vide');
    }
}
