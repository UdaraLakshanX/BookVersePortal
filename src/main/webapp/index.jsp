<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" tagdir="/WEB-INF/tags" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Home" />
    <jsp:param name="activePage" value="home" />
</jsp:include>

<c:if test="${param.msg eq 'loggedout'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        You have signed out of your library session.
    </div>
</c:if>

<div class="grid grid-cols-1 lg:grid-cols-3 gap-6 items-start">
    <div class="lg:col-span-2 space-y-6">
        <section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-6">
            <p class="text-xs font-medium text-amber-700 dark:text-amber-500 mb-1">
                Reading Room &amp; Online Desk
            </p>
            <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100 mb-2">
                <c:out value="${initParam.libraryName}" />
            </h1>
            <p class="text-sm text-stone-600 dark:text-stone-300 leading-relaxed mb-5">
                Look up print books, journals, magazines, and digital handbooks, check shelf counts,
                and place holds under your student or staff account.
            </p>

            <form method="get" action="${pageContext.request.contextPath}/library" class="flex flex-col sm:flex-row gap-2">
                <input type="hidden" name="action" value="books">
                <input type="text" name="keyword"
                       placeholder="Search by title, author, or ISBN..."
                       class="flex-1 rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                <button type="submit"
                        class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium whitespace-nowrap">
                    Search Desk
                </button>
            </form>

            <div class="mt-4 pt-4 border-t border-stone-200 dark:border-stone-800 flex flex-wrap gap-4 text-xs font-medium">
                <a href="${pageContext.request.contextPath}/library?action=books"
                   class="text-emerald-800 hover:underline dark:text-emerald-400">
                    Open Full Book List
                </a>
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedUser}">
                        <a href="${pageContext.request.contextPath}/library?action=dashboard"
                           class="text-stone-600 hover:underline dark:text-stone-300">
                            View My Account
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/register.jsp"
                           class="text-stone-600 hover:underline dark:text-stone-300">
                            Register New Reader
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <section>
            <div class="flex items-baseline justify-between border-b border-stone-200 dark:border-stone-800 pb-2 mb-3">
                <h2 class="text-xl font-semibold text-stone-900 dark:text-stone-100">Latest Added</h2>
                <a href="${pageContext.request.contextPath}/library?action=books"
                   class="text-xs font-medium text-emerald-800 hover:underline dark:text-emerald-400">
                    See all items
                </a>
            </div>
            <div class="space-y-3">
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
    </div>

    <aside class="lg:col-span-1 space-y-6">
        <section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5">
            <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 pb-2 border-b border-stone-200 dark:border-stone-800 mb-2">
                Library Numbers
            </h2>
            <dl class="divide-y divide-stone-200 dark:divide-stone-800 text-sm">
                <div class="py-2.5 flex items-center justify-between">
                    <dt class="text-stone-600 dark:text-stone-400">Catalogued Titles</dt>
                    <dd class="font-semibold text-stone-900 dark:text-stone-100">
                        <c:out value="${applicationScope.libraryStore.totalBooksCount}" />
                    </dd>
                </div>
                <div class="py-2.5 flex items-center justify-between">
                    <dt class="text-stone-600 dark:text-stone-400">Copies on Shelf</dt>
                    <dd class="font-semibold text-emerald-800 dark:text-emerald-400">
                        <c:out value="${applicationScope.libraryStore.availableCopiesTotal}" />
                    </dd>
                </div>
                <div class="py-2.5 flex items-center justify-between">
                    <dt class="text-stone-600 dark:text-stone-400">Active Holds</dt>
                    <dd class="font-semibold text-amber-700 dark:text-amber-400">
                        <c:out value="${applicationScope.libraryStore.activeReservationsCount}" />
                    </dd>
                </div>
                <div class="py-2.5 flex items-center justify-between">
                    <dt class="text-stone-600 dark:text-stone-400">Registered Readers</dt>
                    <dd class="font-semibold text-stone-900 dark:text-stone-100">
                        <c:out value="${applicationScope.libraryStore.totalMembersCount}" />
                    </dd>
                </div>
            </dl>
        </section>

        <section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-5">
            <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 pb-2 border-b border-stone-200 dark:border-stone-800 mb-3">
                Notice Board
            </h2>
            <div class="divide-y divide-stone-200 dark:divide-stone-800">
                <c:forEach var="item" items="${applicationScope.libraryStore.announcements}">
                    <article class="py-3 first:pt-0 last:pb-0">
                        <p class="text-xs font-medium text-amber-700 dark:text-amber-500 mb-0.5">
                            <c:out value="${item['date']}" />
                        </p>
                        <h3 class="text-sm font-semibold text-stone-900 dark:text-stone-100">
                            <c:out value="${item['title']}" />
                        </h3>
                        <p class="text-xs text-stone-600 dark:text-stone-300 mt-1 leading-relaxed">
                            <c:out value="${item['message']}" />
                        </p>
                    </article>
                </c:forEach>
            </div>
        </section>
    </aside>
</div>

<jsp:include page="/includes/footer.jsp" />
