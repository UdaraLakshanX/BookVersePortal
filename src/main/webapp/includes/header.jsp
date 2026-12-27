<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" class="${cookie.displayTheme.value eq 'dark' ? 'dark' : ''}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty param.pageTitle ? 'Library' : param.pageTitle}" /> - BookVerse</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { darkMode: 'class' };
    </script>
</head>
<body class="bg-stone-50 text-stone-800 dark:bg-stone-950 dark:text-stone-100">

<div class="min-h-screen flex flex-col md:flex-row">
    <aside class="w-full md:w-60 md:shrink-0 md:sticky md:top-0 md:h-screen bg-white dark:bg-stone-900 border-b md:border-b-0 md:border-r border-stone-200 dark:border-stone-800 flex flex-col">
        <div class="px-5 py-4 md:py-5 border-b border-stone-200 dark:border-stone-800 flex items-center justify-between md:block">
            <a href="${pageContext.request.contextPath}/index.jsp"
               class="text-xl font-bold text-emerald-900 dark:text-emerald-400">
                BookVerse
            </a>
            <p class="hidden md:block text-xs text-stone-500 dark:text-stone-400 mt-0.5">
                Academic Library Desk
            </p>
            <c:if test="${not empty sessionScope.loggedUser}">
                <span class="md:hidden text-xs px-2 py-0.5 rounded border border-stone-200 bg-stone-100 text-stone-700 dark:border-stone-700 dark:bg-stone-800 dark:text-stone-300">
                    <c:out value="${sessionScope.loggedUser.role}" />
                </span>
            </c:if>
        </div>

        <nav class="p-2 md:p-3 flex flex-row md:flex-col flex-wrap gap-1 text-sm md:flex-1">
            <a href="${pageContext.request.contextPath}/index.jsp"
               class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'home' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                Home
            </a>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'books' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                Book List
            </a>
            <a href="${pageContext.request.contextPath}/library?action=preferences"
               class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'preferences' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                Settings
            </a>

            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <a href="${pageContext.request.contextPath}/library?action=dashboard"
                       class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'dashboard' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                        My Account
                    </a>
                    <c:if test="${sessionScope.loggedUser.role eq 'STAFF'}">
                        <a href="${pageContext.request.contextPath}/library?action=staff"
                           class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'staff' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                            Staff Desk
                        </a>
                    </c:if>
                    <a href="${pageContext.request.contextPath}/library?action=logout"
                       class="md:hidden px-3 py-2 rounded border-l-2 border-transparent text-rose-700 hover:bg-rose-50 dark:text-rose-400 dark:hover:bg-rose-950/40">
                        Logout
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login.jsp"
                       class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'login' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                        Login
                    </a>
                    <a href="${pageContext.request.contextPath}/register.jsp"
                       class="px-3 py-2 rounded border-l-2 ${param.activePage eq 'register' ? 'border-amber-600 bg-stone-100 text-emerald-900 font-medium dark:bg-stone-800 dark:text-emerald-300 dark:border-amber-500' : 'border-transparent text-stone-700 hover:bg-stone-100 dark:text-stone-300 dark:hover:bg-stone-800'}">
                        Register
                    </a>
                </c:otherwise>
            </c:choose>
        </nav>

        <c:if test="${not empty sessionScope.loggedUser}">
            <div class="hidden md:block p-4 border-t border-stone-200 dark:border-stone-800 text-xs">
                <p class="font-medium text-stone-800 dark:text-stone-100 truncate">
                    <c:out value="${sessionScope.loggedUser.fullName}" />
                </p>
                <div class="flex items-center justify-between gap-2 mt-1.5">
                    <span class="px-1.5 py-0.5 rounded border border-amber-200 bg-amber-50 text-amber-800 dark:border-amber-900 dark:bg-amber-950/50 dark:text-amber-300 font-medium">
                        <c:out value="${sessionScope.loggedUser.role}" />
                    </span>
                    <a href="${pageContext.request.contextPath}/library?action=logout"
                       class="text-rose-700 hover:underline dark:text-rose-400 font-medium">
                        Logout
                    </a>
                </div>
            </div>
        </c:if>
    </aside>

    <div class="flex-1 flex flex-col min-w-0">
        <main class="max-w-5xl w-full mx-auto px-5 py-7 flex-1">
