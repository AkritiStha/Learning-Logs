package com.learninglog.learninglogproject.filter;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")

public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String url = req.getRequestURI();

        //"Give me the existing session if it already exists, otherwise return null."
        HttpSession session = req.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("user") != null);

        boolean isAuthPage = url.contains("login") || url.contains("register");

        if (loggedIn || isAuthPage) {
            chain.doFilter(request, response);

        } else {
            res.sendRedirect(req.getContextPath() + "/login");
        }


    }
}
