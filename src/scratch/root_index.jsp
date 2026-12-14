<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String uri = request.getRequestURI();
    String query = request.getQueryString();
    String target;
    if (uri == null || uri.equals("/") || uri.trim().isEmpty()) {
        target = "/badmintonshop.vn/home";
    } else {
        if (!uri.startsWith("/")) {
            uri = "/" + uri;
        }
        target = "/badmintonshop.vn" + uri;
    }
    if (query != null && !query.trim().isEmpty()) {
        target += "?" + query;
    }
    response.sendRedirect(target);
%>
