package com.gestion.clients;

import java.io.IOException;

import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AddClientServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/ajouter.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            int age = Integer.parseInt(request.getParameter("age"));

            Client client = new Client(id, nom, prenom, age);
            clientDAO.addClient(client);

            request.setAttribute("message", "Client ajouté avec succès.");
            response.sendRedirect(request.getContextPath() + "/clients");
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Erreur lors de l'ajout : " + e.getMessage());
            request.getRequestDispatcher("/ajouter.jsp").forward(request, response);
        }
    }
}
