<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="${cookie.displayTheme.value eq 'dark' ? 'dark' : ''}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty param.pageTitle ? 'Portal' : param.pageTitle}" /> - BookVerse</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { darkMode: 'class' };
    </script>
</head>
<body class="min-h-screen flex flex-col bg-slate-50 text-slate-900 dark:bg-slate-900 dark:text-slate-100">

<header class="bg-white border-b border-slate-200 dark:bg-slate-800 dark:border-slate-700">
    <div class="max-w-6xl mx-auto px-4 py-3 flex flex-wrap items-center justify-between gap-3">
        <a href="${pageContext.request.contextPath}/index.jsp"
           class="text-lg font-semibold text-slate-900 dark:text-white tracking-tight">
            BookVerse
        </a>

        <nav class="flex flex-wrap items-center gap-1 sm:gap-2 text-sm">
            <a href="${pageContext.request.contextPath}/index.jsp"
               class="px-3 py-1.5 rounded-md ${param.activePage eq 'home' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                Home
            </a>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="px-3 py-1.5 rounded-md ${param.activePage eq 'books' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                Catalogue
            </a>
            <a href="${pageContext.request.contextPath}/library?action=preferences"
               class="px-3 py-1.5 rounded-md ${param.activePage eq 'preferences' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                Preferences
            </a>

            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <a href="${pageContext.request.contextPath}/library?action=dashboard"
                       class="px-3 py-1.5 rounded-md ${param.activePage eq 'dashboard' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                        Dashboard
                    </a>
                    <c:if test="${sessionScope.loggedUser.role eq 'STAFF'}">
                        <a href="${pageContext.request.contextPath}/library?action=staff"
                           class="px-3 py-1.5 rounded-md ${param.activePage eq 'staff' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                            Staff Panel
                        </a>
                    </c:if>
                    <span class="hidden sm:inline-block h-4 w-px bg-slate-200 dark:bg-slate-600 mx-1"></span>
                    <span class="px-2 py-1 text-xs text-slate-700 dark:text-slate-200">
                        <c:out value="${sessionScope.loggedUser.fullName}" />
                    </span>
                    <span class="px-2 py-0.5 text-xs font-medium rounded-full border bg-slate-100 text-slate-700 border-slate-200 dark:bg-slate-700 dark:text-slate-200 dark:border-slate-600">
                        <c:out value="${sessionScope.loggedUser.role}" />
                    </span>
                    <a href="${pageContext.request.contextPath}/library?action=logout"
                       class="px-3 py-1.5 rounded-md text-red-600 hover:bg-red-50 dark:text-red-400 dark:hover:bg-red-900/30">
                        Logout
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login.jsp"
                       class="px-3 py-1.5 rounded-md ${param.activePage eq 'login' ? 'bg-indigo-50 text-indigo-700 font-medium dark:bg-indigo-900/40 dark:text-indigo-300' : 'text-slate-600 hover:bg-slate-100 dark:text-slate-300 dark:hover:bg-slate-700'}">
                        Login
                    </a>
                    <a href="${pageContext.request.contextPath}/register.jsp"
                       class="px-3 py-1.5 rounded-md bg-indigo-600 text-white hover:bg-indigo-700 font-medium">
                        Register
                    </a>
                </c:otherwise>
            </c:choose>
        </nav>
    </div>
</header>

<main class="max-w-6xl mx-auto px-4 py-8 flex-1 w-full">
