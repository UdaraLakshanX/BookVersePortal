<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" tagdir="/WEB-INF/tags" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Home" />
    <jsp:param name="activePage" value="home" />
</jsp:include>

<c:if test="${param.msg eq 'loggedout'}">
    <div class="mb-6 rounded-md border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800 dark:border-emerald-800 dark:bg-emerald-900/30 dark:text-emerald-200">
        You have been signed out successfully.
    </div>
</c:if>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-6 sm:p-8 mb-8">
    <h1 class="text-2xl sm:text-3xl font-semibold text-slate-900 dark:text-white mb-2">
        <c:out value="${initParam.libraryName}" />
    </h1>
    <p class="text-sm sm:text-base text-slate-600 dark:text-slate-300 max-w-2xl mb-5">
        Browse books, journals, magazines, and e-resources, check real-time copy availability,
        and manage your reservations online.
    </p>
    <div class="flex flex-wrap gap-3">
        <a href="${pageContext.request.contextPath}/library?action=books"
           class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
            Browse Catalogue
        </a>
        <c:choose>
            <c:when test="${not empty sessionScope.loggedUser}">
                <a href="${pageContext.request.contextPath}/library?action=dashboard"
                   class="px-4 py-2 rounded-md border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-200 text-sm font-medium hover:bg-slate-50 dark:hover:bg-slate-700">
                    Go to Dashboard
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/register.jsp"
                   class="px-4 py-2 rounded-md border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-200 text-sm font-medium hover:bg-slate-50 dark:hover:bg-slate-700">
                    Create Member Account
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<section class="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
    <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4">
        <p class="text-xs text-slate-500 dark:text-slate-400 mb-1">Total Titles</p>
        <p class="text-2xl font-semibold text-slate-900 dark:text-white">
            <c:out value="${applicationScope.libraryStore.totalBooksCount}" />
        </p>
    </div>
    <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4">
        <p class="text-xs text-slate-500 dark:text-slate-400 mb-1">Available Copies</p>
        <p class="text-2xl font-semibold text-slate-900 dark:text-white">
            <c:out value="${applicationScope.libraryStore.availableCopiesTotal}" />
        </p>
    </div>
    <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4">
        <p class="text-xs text-slate-500 dark:text-slate-400 mb-1">Active Reservations</p>
        <p class="text-2xl font-semibold text-slate-900 dark:text-white">
            <c:out value="${applicationScope.libraryStore.activeReservationsCount}" />
        </p>
    </div>
    <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4">
        <p class="text-xs text-slate-500 dark:text-slate-400 mb-1">Registered Members</p>
        <p class="text-2xl font-semibold text-slate-900 dark:text-white">
            <c:out value="${applicationScope.libraryStore.totalMembersCount}" />
        </p>
    </div>
</section>

<section class="mb-8">
    <div class="flex items-center justify-between mb-4">
        <h2 class="text-lg font-semibold text-slate-900 dark:text-white">Latest Resources</h2>
        <a href="${pageContext.request.contextPath}/library?action=books"
           class="text-sm text-indigo-600 hover:underline dark:text-indigo-400">
            View all
        </a>
    </div>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <c:forEach var="book" items="${applicationScope.libraryStore.books}" begin="0" end="2">
            <c:url var="bookDetailsUrl" value="/library">
                <c:param name="action" value="details" />
                <c:param name="id" value="${book.id}" />
            </c:url>
            <bv:bookCard book="${book}"
                         categoryLabel="${applicationScope.categoryLabels[book.category]}"
                         detailsUrl="${bookDetailsUrl}"
                         showDescription="false" />
        </c:forEach>
    </div>
</section>

<section class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-5">
    <h2 class="text-lg font-semibold text-slate-900 dark:text-white mb-4">Library Announcements</h2>
    <div class="divide-y divide-slate-200 dark:divide-slate-700">
        <c:forEach var="item" items="${applicationScope.libraryStore.announcements}">
            <article class="py-3 first:pt-0 last:pb-0">
                <div class="flex flex-wrap items-baseline justify-between gap-2 mb-1">
                    <h3 class="text-sm font-semibold text-slate-900 dark:text-slate-100">
                        <c:out value="${item['title']}" />
                    </h3>
                    <span class="text-xs text-slate-500 dark:text-slate-400">
                        <c:out value="${item['date']}" />
                    </span>
                </div>
                <p class="text-sm text-slate-600 dark:text-slate-300">
                    <c:out value="${item['message']}" />
                </p>
            </article>
        </c:forEach>
    </div>
</section>

<jsp:include page="/includes/footer.jsp" />
