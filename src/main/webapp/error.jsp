<%@ page isErrorPage="true" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Error" />
    <jsp:param name="activePage" value="" />
</jsp:include>

<div class="max-w-lg mx-auto bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-6 text-center">
    <c:if test="${pageContext.errorData.statusCode gt 0}">
        <p class="text-sm font-mono font-semibold text-red-600 dark:text-red-400 mb-1">
            HTTP <c:out value="${pageContext.errorData.statusCode}" />
        </p>
    </c:if>

    <h1 class="text-2xl font-semibold text-slate-900 dark:text-white mb-2">Something went wrong</h1>

    <p class="text-sm text-slate-600 dark:text-slate-300 mb-4">
        <c:choose>
            <c:when test="${not empty requestScope.errorMessage}">
                <c:out value="${requestScope.errorMessage}" />
            </c:when>
            <c:when test="${not empty pageContext.exception.message}">
                <c:out value="${pageContext.exception.message}" />
            </c:when>
            <c:otherwise>
                The page you requested could not be displayed. Please try again or return to the home page.
            </c:otherwise>
        </c:choose>
    </p>

    <c:if test="${not empty pageContext.errorData.requestURI}">
        <p class="text-xs font-mono text-slate-500 dark:text-slate-400 mb-6 break-all">
            Path: <c:out value="${pageContext.errorData.requestURI}" />
        </p>
    </c:if>

    <div class="flex flex-wrap items-center justify-center gap-3">
        <a href="${pageContext.request.contextPath}/index.jsp"
           class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
            Back to Home
        </a>
        <a href="${pageContext.request.contextPath}/library?action=books"
           class="px-4 py-2 rounded-md border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-200 text-sm hover:bg-slate-50 dark:hover:bg-slate-700">
            Browse Catalogue
        </a>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
