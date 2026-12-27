<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bv" tagdir="/WEB-INF/tags" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Book List" />
    <jsp:param name="activePage" value="books" />
</jsp:include>

<c:choose>
    <c:when test="${requestScope.filteredBooks ne null}">
        <c:set var="bookList" value="${requestScope.filteredBooks}" scope="page" />
    </c:when>
    <c:otherwise>
        <c:set var="bookList" value="${applicationScope.libraryStore.books}" scope="page" />
    </c:otherwise>
</c:choose>

<c:set var="itemsLimit" value="${empty sessionScope.itemsPerPage ? 8 : sessionScope.itemsPerPage}" scope="page" />
<c:set var="totalFound" value="${bookList.size()}" scope="page" />
<c:set var="isTruncated" value="${param.showAll ne 'true' and totalFound gt itemsLimit}" scope="page" />

<div class="border-b border-stone-200 dark:border-stone-800 pb-3 mb-6">
    <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100">Book List</h1>
    <p class="text-sm text-stone-600 dark:text-stone-300 mt-0.5">Filter print books, journals, magazines, and digital editions.</p>
</div>

<div class="flex flex-col lg:flex-row gap-6 items-start">
    <form method="get" action="${pageContext.request.contextPath}/library"
          class="w-full lg:w-64 lg:shrink-0 bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-4 space-y-4">
        <input type="hidden" name="action" value="books">

        <div>
            <label for="keyword" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">
                Search
            </label>
            <input type="text" id="keyword" name="keyword"
                   value="<c:out value='${param.keyword}' />"
                   placeholder="Title, author, or ISBN"
                   class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
        </div>

        <div>
            <label for="category" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">
                Subject
            </label>
            <select id="category" name="category"
                    class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                <option value="all" ${empty param.category or param.category eq 'all' ? 'selected' : ''}>All Subjects</option>
                <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                    <option value="<c:out value='${entry.key}' />" ${param.category eq entry.key ? 'selected' : ''}>
                        <c:out value="${entry.value}" />
                    </option>
                </c:forEach>
            </select>
        </div>

        <div>
            <span class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-2">Material Type</span>
            <div class="space-y-1.5 text-sm text-stone-700 dark:text-stone-300">
                <label class="flex items-center gap-2">
                    <input type="checkbox" name="type" value="Book"
                           ${requestScope.selectedTypeMap['Book'] ? 'checked' : ''}
                           class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                    <span>Book</span>
                </label>
                <label class="flex items-center gap-2">
                    <input type="checkbox" name="type" value="Journal"
                           ${requestScope.selectedTypeMap['Journal'] ? 'checked' : ''}
                           class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                    <span>Journal</span>
                </label>
                <label class="flex items-center gap-2">
                    <input type="checkbox" name="type" value="Magazine"
                           ${requestScope.selectedTypeMap['Magazine'] ? 'checked' : ''}
                           class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                    <span>Magazine</span>
                </label>
                <label class="flex items-center gap-2">
                    <input type="checkbox" name="type" value="E-Resource"
                           ${requestScope.selectedTypeMap['E-Resource'] ? 'checked' : ''}
                           class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                    <span>E-Resource</span>
                </label>
            </div>
        </div>

        <div class="pt-2 border-t border-stone-200 dark:border-stone-800 flex items-center gap-2">
            <button type="submit"
                    class="flex-1 px-3 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                Apply
            </button>
            <a href="${pageContext.request.contextPath}/library?action=books"
               class="px-3 py-2 rounded border border-stone-300 dark:border-stone-700 text-stone-700 dark:text-stone-200 text-sm hover:bg-stone-100 dark:hover:bg-stone-800">
                Clear
            </a>
        </div>
    </form>

    <div class="flex-1 min-w-0 w-full">
        <div class="mb-3 flex flex-wrap items-center justify-between gap-2 text-xs text-stone-600 dark:text-stone-400">
            <div>
                <c:choose>
                    <c:when test="${isTruncated}">
                        Showing <span class="font-semibold text-stone-800 dark:text-stone-200"><c:out value="${itemsLimit}" /></span> of
                        <span class="font-semibold text-stone-800 dark:text-stone-200"><c:out value="${totalFound}" /></span> titles
                    </c:when>
                    <c:otherwise>
                        Showing <span class="font-semibold text-stone-800 dark:text-stone-200"><c:out value="${totalFound}" /></span> matching title(s)
                    </c:otherwise>
                </c:choose>
                <c:if test="${not empty param.keyword}">
                    for "<span class="font-medium text-stone-800 dark:text-stone-200"><c:out value="${param.keyword}" /></span>"
                </c:if>
                <c:if test="${not empty paramValues.type}">
                    &middot; Types:
                    <c:forEach var="selectedType" items="${paramValues.type}" varStatus="st">
                        <c:out value="${selectedType}" /><c:if test="${not st.last}">, </c:if>
                    </c:forEach>
                    (first: <c:out value="${paramValues['type'][0]}" />)
                </c:if>
            </div>

            <c:if test="${isTruncated}">
                <c:url var="showAllUrl" value="/library">
                    <c:param name="action" value="books" />
                    <c:param name="showAll" value="true" />
                    <c:if test="${not empty param.keyword}">
                        <c:param name="keyword" value="${param.keyword}" />
                    </c:if>
                    <c:if test="${not empty param.category}">
                        <c:param name="category" value="${param.category}" />
                    </c:if>
                    <c:forEach var="selectedType" items="${paramValues.type}">
                        <c:param name="type" value="${selectedType}" />
                    </c:forEach>
                </c:url>
                <a href="<c:out value='${showAllUrl}' />"
                   class="text-emerald-800 hover:underline dark:text-emerald-400 font-medium">
                    Show all items
                </a>
            </c:if>
        </div>

        <c:choose>
            <c:when test="${empty bookList}">
                <div class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-8 text-center">
                    <p class="text-lg font-semibold text-stone-800 dark:text-stone-100 mb-1">No matching items found</p>
                    <p class="text-sm text-stone-500 dark:text-stone-400 mb-4">Adjust your filters or clear the search to browse the full shelf list.</p>
                    <a href="${pageContext.request.contextPath}/library?action=books"
                       class="inline-block px-4 py-2 rounded border border-stone-300 dark:border-stone-700 text-sm text-stone-700 dark:text-stone-200 hover:bg-stone-100 dark:hover:bg-stone-800">
                        Reset Filters
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="space-y-3">
                    <c:choose>
                        <c:when test="${isTruncated}">
                            <c:forEach var="book" items="${bookList}" begin="0" end="${itemsLimit - 1}">
                                <bv:bookCard book="${book}" categoryLabel="${applicationScope.categoryLabels[book.category]}" showDescription="true">
                                    <jsp:attribute name="detailsUrl" trim="true">
                                        <c:url value="/library">
                                            <c:param name="action" value="details" />
                                            <c:param name="id" value="${book.id}" />
                                        </c:url>
                                    </jsp:attribute>
                                </bv:bookCard>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="book" items="${bookList}">
                                <bv:bookCard book="${book}" categoryLabel="${applicationScope.categoryLabels[book.category]}" showDescription="true">
                                    <jsp:attribute name="detailsUrl" trim="true">
                                        <c:url value="/library">
                                            <c:param name="action" value="details" />
                                            <c:param name="id" value="${book.id}" />
                                        </c:url>
                                    </jsp:attribute>
                                </bv:bookCard>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
