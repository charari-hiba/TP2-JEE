package Beans;

import java.io.Serializable;

public class Produit implements Serializable {

    private int idProduit;
    private String nomProduit;
    private double prixProduit;

    public Produit() {}

    public Produit(int id, String nom, double prix) {
        this.idProduit = id;
        this.nomProduit = nom;
        this.prixProduit = prix;
    }

    public int getIdProduit() {
        return idProduit;
    }

    public void setIdProduit(int idProduit) {
        this.idProduit = idProduit;
    }

    public String getNomProduit() {
        return nomProduit;
    }

    public void setNomProduit(String nomProduit) {
        this.nomProduit = nomProduit;
    }

    public double getPrixProduit() {
        return prixProduit;
    }

    public void setPrixProduit(double prixProduit) {
        this.prixProduit = prixProduit;
    }
}