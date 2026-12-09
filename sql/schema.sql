CREATE DATABASE IF NOT EXISTS gestion_parc_it;
 USE gestion_parc_it;
  CREATE TABLE Service (
     code_service INT PRIMARY KEY,
    nom\_service VARCHAR(100),
     budget\_annuel DECIMAL(12,2) ); 
     CREATE TABLE Site ( code\_site INT PRIMARY KEY, nom\_site VARCHAR(100), ville VARCHAR(100), adresse VARCHAR(255) );
      CREATE TABLE Categorie ( id\_categorie INT PRIMARY KEY, libelle VARCHAR(100), duree\_amortissement\_ans INT );
      CREATE TABLE Fournisseur ( id\_fournisseur INT PRIMARY KEY, raison\_sociale VARCHAR(150), contact\_email VARCHAR(150), telephone VARCHAR(20), delai\_livraison\_jours INT );
      CREATE TABLE Logiciel ( id\_logiciel INT PRIMARY KEY, nom\_logiciel VARCHAR(100), editeur VARCHAR(100), version VARCHAR(20), type\_licence VARCHAR(50) ); 
      CREATE TABLE Collaborateur ( matricule VARCHAR(20) PRIMARY KEY, nom VARCHAR(100), prenom VARCHAR(100), email VARCHAR(150), telephone\_interne VARCHAR(10), date\_embauche DATE, code\_service INT, code\_site INT, FOREIGN KEY (code\_service) REFERENCES Service(code\_service), FOREIGN KEY (code\_site) REFERENCES Site(code\_site) ); 
      CREATE TABLE Equipement ( num\_serie VARCHAR(50) PRIMARY KEY, marque VARCHAR(100), modele VARCHAR(100), date\_achat DATE, prix\_achat\_ht DECIMAL(10,2), date\_fin\_garantie DATE, etat VARCHAR(20), id\_categorie INT, id\_fournisseur INT, FOREIGN KEY (id\_categorie) REFERENCES Categorie(id\_categorie), FOREIGN KEY (id\_fournisseur) REFERENCES Fournisseur(id\_fournisseur) ); 
      CREATE TABLE Ticket ( num\_ticket INT PRIMARY KEY, date\_ouverture DATE, description\_panne TEXT, niveau\_urgence VARCHAR(20), statut VARCHAR(20), date\_cloture DATE, matricule VARCHAR(20), num\_serie VARCHAR(50), FOREIGN KEY (matricule) REFERENCES Collaborateur(matricule), FOREIGN KEY (num\_serie) REFERENCES Equipement(num\_serie) ); 
      CREATE TABLE Affecter ( matricule VARCHAR(20), num\_serie VARCHAR(50), date\_attribution DATE, date\_restitution DATE, commentaire\_etat VARCHAR(255), PRIMARY KEY (matricule, num\_serie, date\_attribution), FOREIGN KEY (matricule) REFERENCES Collaborateur(matricule), FOREIGN KEY (num\_serie) REFERENCES Equipement(num\_serie) ); CREATE TABLE Installer ( num\_serie VARCHAR(50), id\_logiciel INT, date\_installation DATE, cle\_licence VARCHAR(100), PRIMARY KEY (num\_serie, id\_logiciel), FOREIGN KEY (num\_serie) REFERENCES Equipement(num\_serie), FOREIGN KEY (id\_logiciel) REFERENCES Logiciel(id\_logiciel) );