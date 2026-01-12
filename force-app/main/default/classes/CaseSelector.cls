public with sharing class CaseSelector {
    public static List<Case> getCasesByAccountAndSubject(Id accountId, String subjectSearchTerm) {
    
        // Validation des paramètres
        if (accountId == null || String.isBlank(subjectSearchTerm)) {
            return new List<Case>();
        }  
        // Sécurisation du texte utilisateur, String.escapeSingleQuotes afin d'éviter les erreurs SOQL et les risques d'injection lors de l'utilisation du mot-clé LIKE.
        String searchTerm = '%' + String.escapeSingleQuotes(subjectSearchTerm) + '%';

        // Requête SOQL complète
        return [SELECT Id, Subject, Status, Priority 
        FROM Case 
        WHERE AccountId = :accountId
        AND Subject LIKE :searchTerm
        Order by CreatedDate DESC];
    }
}