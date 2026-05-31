package com.bloodbank.filter;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req  = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String contextPath = req.getContextPath();
        String uri         = req.getRequestURI();

        boolean isPublic = uri.equals(contextPath + "/login")
                || uri.startsWith(contextPath + "/login?")
                || uri.equals(contextPath + "/signup")
                || uri.startsWith(contextPath + "/signup?")
                || uri.equals(contextPath + "/")
                || uri.startsWith(contextPath + "/resources/");

        HttpSession session  = req.getSession(false);
        boolean     loggedIn = (session != null && session.getAttribute("user") != null);

        if (loggedIn || isPublic) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(contextPath + "/login");
        }
    }

    @Override
    public void destroy() {}
}
