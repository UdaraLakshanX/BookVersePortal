<%@ tag pageEncoding="UTF-8" body-content="empty" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bvt" uri="http://bookverse.lk/tags" %>

<%@ attribute name="book" required="true" type="lk.jiat.bookverseportal.model.BookBean" %>
<%@ attribute name="categoryLabel" required="true" type="java.lang.String" %>
<%@ attribute name="detailsUrl" required="true" type="java.lang.String" %>
<%@ attribute name="showDescription" required="false" type="java.lang.Boolean" %>

<c:set var="accentClass" value="border-l-emerald-800 dark:border-l-emerald-600" scope="page" />
<c:choose>
    <c:when test="${book.type eq 'Journal'}">
        <c:set var="accentClass" value="border-l-amber-600 dark:border-l-amber-500" scope="page" />
    </c:when>
    <c:when test="${book.type eq 'Magazine'}">
        <c:set var="accentClass" value="border-l-stone-500 dark:border-l-stone-400" scope="page" />
    </c:when>
    <c:when test="${book.type eq 'E-Resource'}">
        <c:set var="accentClass" value="border-l-emerald-600 dark:border-l-emerald-500" scope="page" />
    </c:when>
</c:choose>

<article class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 border-l-4 ${accentClass} rounded p-4 flex flex-col sm:flex-row sm:justify-between sm:items-start gap-4">
    <div class="min-w-0 flex-1">
        <div class="flex flex-wrap items-center gap-2 text-xs text-stone-500 dark:text-stone-400 mb-1.5">
            <span class="px-1.5 py-0.5 font-medium rounded border border-stone-200 bg-stone-100 text-stone-700 dark:border-stone-700 dark:bg-stone-800 dark:text-stone-300">
                <c:out value="${book.type}" />
            </span>
            <span><c:out value="${categoryLabel}" /></span>
            <span>&middot;</span>
            <span><c:out value="${book.year}" /></span>
        </div>

        <h3 class="text-lg font-semibold text-stone-900 dark:text-stone-100 leading-snug">
            <c:out value="${book.title}" />
        </h3>

        <p class="text-sm text-stone-600 dark:text-stone-300 mt-0.5">
            <c:out value="${book.author}" />
        </p>

        <c:if test="${showDescription and not empty book.description}">
            <p class="text-sm text-stone-500 dark:text-stone-400 mt-2 leading-relaxed">
                <c:out value="${book.description}" />
            </p>
        </c:if>
    </div>

    <div class="flex sm:flex-col items-center sm:items-end justify-between gap-2.5 shrink-0 pt-2 sm:pt-0 border-t sm:border-t-0 border-stone-100 dark:border-stone-800 w-full sm:w-auto">
        <bvt:statusBadge copies="${book.copies}" />
        <a href="<c:out value='${detailsUrl}' />"
           class="px-3 py-1.5 text-xs font-medium rounded border border-emerald-800 text-emerald-800 hover:bg-emerald-800 hover:text-white dark:border-emerald-600 dark:text-emerald-300 dark:hover:bg-emerald-700 dark:hover:text-white whitespace-nowrap">
            Open Item
        </a>
    </div>
</article>
