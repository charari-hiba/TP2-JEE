package sevlets;

import beans.ContactBean;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // récupérer les données du formulaire
        String nom = request.getParameter("nom");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        // créer le bean
        ContactBean contact = new ContactBean();
        contact.setNom(nom);
        contact.setEmail(email);
        contact.setMessage(message);

        // envoyer le bean à la JSP
        request.setAttribute("contact", contact);

        RequestDispatcher dispatcher = request.getRequestDispatcher("contactForm.jsp");
        dispatcher.forward(request, response);
    }
}