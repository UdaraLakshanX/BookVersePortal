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
        <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-8 text-center">
            <h1 class="text-xl font-semibold text-slate-900 dark:text-white mb-2">No item selected</h1>
            <p class="text-sm text-slate-600 dark:text-slate-300 mb-5">
                Please choose a resource from the catalogue to view its full details.
            </p>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="inline-block px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                Back to Catalogue
            </a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="mb-4">
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="text-sm text-indigo-600 hover:underline dark:text-indigo-400">
                &larr; Back to Catalogue
            </a>
        </div>

        <c:if test="${not empty requestScope.errorMessage}">
            <div class="mb-6 rounded-md border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700 dark:border-red-800 dark:bg-red-900/30 dark:text-red-300">
                <c:out value="${requestScope.errorMessage}" />
            </div>
        </c:if>

        <div class="bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-6">
            <div class="flex flex-wrap items-start justify-between gap-3 mb-4">
                <div>
                    <div class="flex flex-wrap items-center gap-2 mb-2">
                        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded bg-slate-100 text-slate-700 border border-slate-200 dark:bg-slate-700 dark:text-slate-200 dark:border-slate-600">
                            <jsp:getProperty name="selectedBook" property="type" />
                        </span>
                        <span class="text-xs text-slate-500 dark:text-slate-400">
                            ID: <c:out value="${selectedBook.id}" />
                        </span>
                    </div>
                    <h1 class="text-2xl font-semibold text-slate-900 dark:text-white">
                        <jsp:getProperty name="selectedBook" property="title" />
                    </h1>
                    <p class="text-sm text-slate-600 dark:text-slate-300 mt-1">
                        by <jsp:getProperty name="selectedBook" property="author" />
                    </p>
                </div>

                <div>
                    <bvt:statusBadge copies="${selectedBook.copies}" labelPrefix="Availability" />
                </div>
            </div>

            <c:if test="${not empty selectedBook.description}">
                <p class="text-sm text-slate-700 dark:text-slate-300 leading-relaxed mb-6">
                    <jsp:getProperty name="selectedBook" property="description" />
                </p>
            </c:if>

            <dl class="grid grid-cols-1 sm:grid-cols-2 gap-4 py-4 border-y border-slate-200 dark:border-slate-700 text-sm mb-6">
                <div>
                    <dt class="text-xs text-slate-500 dark:text-slate-400">Category</dt>
                    <dd class="font-medium text-slate-900 dark:text-slate-100">
                        <c:out value="${applicationScope.categoryLabels[selectedBook.category]}" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-slate-500 dark:text-slate-400">Publication Year</dt>
                    <dd class="font-medium text-slate-900 dark:text-slate-100">
                        <jsp:getProperty name="selectedBook" property="year" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-slate-500 dark:text-slate-400">ISBN / ISSN</dt>
                    <dd class="font-medium text-slate-900 dark:text-slate-100">
                        <jsp:getProperty name="selectedBook" property="isbn" />
                    </dd>
                </div>
                <div>
                    <dt class="text-xs text-slate-500 dark:text-slate-400">Available Copies</dt>
                    <dd class="font-medium text-slate-900 dark:text-slate-100">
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
                                class="px-5 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                            Reserve This Item
                        </button>
                        <span class="text-xs text-slate-500 dark:text-slate-400">
                            Borrow limit: <c:out value="${initParam.maxBorrowLimit}" /> active items per member (14-day loan).
                        </span>
                    </form>
                </c:when>
                <c:when test="${selectedBook.copies le 0}">
                    <div class="rounded-md border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-800 dark:border-amber-800 dark:bg-amber-900/30 dark:text-amber-200">
                        No copies are currently available for reservation. Please check back later.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="flex flex-wrap items-center gap-3 text-sm text-slate-600 dark:text-slate-300">
                        <span>Sign in to reserve this item.</span>
                        <a href="${pageContext.request.contextPath}/login.jsp"
                           class="px-4 py-2 rounded-md bg-indigo-600 text-white text-sm font-medium hover:bg-indigo-700">
                            Sign In
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/includes/footer.jsp" />
