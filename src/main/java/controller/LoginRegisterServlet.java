package controller;

import java.io.IOException;
import java.util.HashMap;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "LoginRegisterServlet", urlPatterns = {"/auth"})
public class LoginRegisterServlet extends HttpServlet {

    private static final HashMap<String, String> users = new HashMap<>();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("register".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            if (users.containsKey(username)) {
                request.setAttribute("error", "Username sudah digunakan!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            users.put(username, password);
            request.setAttribute("success", "Registrasi berhasil! Silakan login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }

        else if ("login".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            if (!users.containsKey(username)) {
                request.setAttribute("error", "Akun tidak ditemukan! Silakan register.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            if (!users.get(username).equals(password)) {
                request.setAttribute("error", "Password salah!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            request.setAttribute("username", username);
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}
