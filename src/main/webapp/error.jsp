<%@ page isErrorPage="true" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Error" />
    <jsp:param name="activePage" value="" />
</jsp:include>

<div class="max-w-lg mx-auto bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 border-t-4 border-t-rose-700 rounded p-6 text-center">
    <c:if test="${pageContext.errorData.statusCode gt 0}">
        <p class="text-xs font-mono font-semibold text-rose-700 dark:text-rose-400 mb-1">
            HTTP <c:out value="${pageContext.errorData.statusCode}" />
        </p>
    </c:if>

    <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100 mb-2">Unable to load page</h1>

    <p class="text-sm text-stone-600 dark:text-stone-300 mb-4">
        <c:choose>
            <c:when test="${not empty requestScope.errorMessage}">
                <c:out value="${requestScope.errorMessage}" />
            </c:when>
            <c:when test="${not empty pageContext.exception.message}">
                <c:out value="${pageContext.exception.message}" />
            </c:when>
            <c:otherwise>
                The requested library page could not be opened. Return home or browse the book list.
            </c:otherwise>
        </c:choose>
    </p>

    <c:if test="${not empty pageContext.errorData.requestURI}">
        <p class="text-xs font-mono text-stone-500 dark:text-stone-400 mb-6 break-all">
            Path: <c:out value="${pageContext.errorData.requestURI}" />
        </p>
    </c:if>

    <div class="flex flex-wrap items-center justify-center gap-3">
        <a href="${pageContext.request.contextPath}/index.jsp"
           class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 text-white text-sm font-medium">
            Back to Home
        </a>
        <a href="${pageContext.request.contextPath}/library?action=books"
           class="px-4 py-2 rounded border border-stone-300 dark:border-stone-700 text-stone-700 dark:text-stone-200 text-sm hover:bg-stone-100 dark:hover:bg-stone-800">
            Book List
        </a>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
