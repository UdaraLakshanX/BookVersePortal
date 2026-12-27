<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bvt" uri="http://bookverse.lk/tags" %>

<jsp:useBean id="selectedBook" class="lk.jiat.bookverseportal.model.BookBean" scope="request" />

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Item Details" />
    <jsp:param name="activePage" value="books" />
</jsp:include>

<c:choose>
    <c:when test="${empty selectedBook.id}">
        <div class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-8 text-center">
            <h1 class="text-xl font-semibold text-stone-900 dark:text-stone-100 mb-2">No item selected</h1>
            <p class="text-sm text-stone-600 dark:text-stone-300 mb-5">
                Choose a title from the book list to view its shelf details and place a hold.
            </p>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="inline-block px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 text-white text-sm font-medium">
                Back to Book List
            </a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="mb-4">
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="text-xs font-medium text-emerald-800 hover:underline dark:text-emerald-400">
                &larr; Back to Book List
            </a>
        </div>

        <c:if test="${not empty requestScope.errorMessage}">
            <div class="mb-5 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
                <c:out value="${requestScope.errorMessage}" />
            </div>
        </c:if>

        <article class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 border-t-4 border-t-emerald-800 dark:border-t-emerald-600 rounded p-6">
            <div class="flex flex-wrap items-start justify-between gap-4 mb-4">
                <div>
                    <div class="flex flex-wrap items-center gap-2 text-xs text-stone-500 dark:text-stone-400 mb-2">
                        <span class="px-2 py-0.5 font-medium rounded border border-stone-200 bg-stone-100 text-stone-700 dark:border-stone-700 dark:bg-stone-800 dark:text-stone-300">
                            <jsp:getProperty name="selectedBook" property="type" />
                        </span>
                        <span>Ref: <c:out value="${selectedBook.id}" /></span>
                    </div>
                    <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100">
                        <jsp:getProperty name="selectedBook" property="title" />
                    </h1>
                    <p class="text-sm text-stone-600 dark:text-stone-300 mt-1">
                        by <jsp:getProperty name="selectedBook" property="author" />
                    </p>
                </div>

                <div>
                    <bvt:statusBadge copies="${selectedBook.copies}" labelPrefix="Status" />
                </div>
            </div>

            <c:if test="${not empty selectedBook.description}">
                <p class="text-sm text-stone-700 dark:text-stone-300 leading-relaxed mb-6">
                    <jsp:getProperty name="selectedBook" property="description" />
                </p>
            </c:if>

            <dl class="grid grid-cols-1 sm:grid-cols-2 gap-x-6 divide-y sm:divide-y-0 border-y border-stone-200 dark:border-stone-800 text-sm mb-6 py-4 gap-y-3">
                <div>
                    <dt class="text-xs text-stone-500 dark:text-stone-400">Subject</dt>
                    <dd class="font-medium text-stone-900 dark:text-stone-100">
                        <c:out value="${applicationScope.categoryLabels[selectedBook.category]}" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-stone-500 dark:text-stone-400">Publication Year</dt>
                    <dd class="font-medium text-stone-900 dark:text-stone-100">
                        <jsp:getProperty name="selectedBook" property="year" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-stone-500 dark:text-stone-400">ISBN / ISSN</dt>
                    <dd class="font-mono text-xs text-stone-900 dark:text-stone-100 pt-0.5">
                        <jsp:getProperty name="selectedBook" property="isbn" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-stone-500 dark:text-stone-400">Copies on Shelf</dt>
                    <dd class="font-medium text-stone-900 dark:text-stone-100">
                        <jsp:getProperty name="selectedBook" property="copies" />
                    </dd>
                </div>
            </dl>

            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser and selectedBook.copies gt 0}">
                    <form method="post" action="${pageContext.request.contextPath}/library" class="flex flex-wrap items-center gap-4">
                        <input type="hidden" name="action" value="reserve">
                        <input type="hidden" name="bookId" value="<c:out value='${selectedBook.id}' />">
                        <button type="submit"
                                class="px-5 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                            Hold Copy
                        </button>
                        <span class="text-xs text-stone-500 dark:text-stone-400">
                            Limit: <c:out value="${initParam.maxBorrowLimit}" /> active holds per reader (14-day loan).
                        </span>
                    </form>
                </c:when>
                <c:when test="${selectedBook.copies le 0}">
                    <div class="rounded border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-900 dark:border-amber-900 dark:bg-amber-950/40 dark:text-amber-200">
                        All copies are currently borrowed. Please check back once a copy is returned.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="flex flex-wrap items-center gap-3 text-sm text-stone-600 dark:text-stone-300">
                        <span>Sign in with your library account to hold a copy.</span>
                        <a href="${pageContext.request.contextPath}/login.jsp"
                           class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 text-white text-sm font-medium">
                            Sign In
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </article>
    </c:otherwise>
</c:choose>

<jsp:include page="/includes/footer.jsp" />
