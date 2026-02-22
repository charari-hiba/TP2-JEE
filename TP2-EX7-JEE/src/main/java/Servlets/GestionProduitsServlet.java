package Servlets;

import Beans.Produit;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/gestionProduits")
public class GestionProduitsServlet extends HttpServlet {

    private List<Produit> listeProduits;

    @Override
    public void init() {
        listeProduits = new ArrayList<>();

        // Produits initiaux
        listeProduits.add(new Produit(1, "PC Portable", 8000));
        listeProduits.add(new Produit(2, "Souris", 150));
        listeProduits.add(new Produit(3, "Clavier", 300));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("produits", listeProduits);
        request.getRequestDispatcher("listeProduits.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("ajouter".equals(action)) {

                int id = Integer.parseInt(request.getParameter("idProduit"));
                String nom = request.getParameter("nomProduit");
                double prix = Double.parseDouble(request.getParameter("prixProduit"));

                listeProduits.add(new Produit(id, nom, prix));
            }

            if ("supprimer".equals(action)) {

                int id = Integer.parseInt(request.getParameter("idProduit"));
                listeProduits.removeIf(p -> p.getIdProduit() == id);
            }

        } catch (Exception e) {
            request.setAttribute("erreur", e.getMessage());
        }

        doGet(request, response);
    }
}
