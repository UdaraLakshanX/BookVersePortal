<%@ tag pageEncoding="UTF-8" body-content="empty" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="bvt" uri="http://bookverse.lk/tags" %>

<%@ attribute name="book" required="true" type="lk.jiat.bookverseportal.model.BookBean" %>
<%@ attribute name="categoryLabel" required="true" type="java.lang.String" %>
<%@ attribute name="detailsUrl" required="true" type="java.lang.String" %>
<%@ attribute name="showDescription" required="false" type="java.lang.Boolean" %>

<div class="flex flex-col h-full bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-lg p-4">
    <div class="flex items-center justify-between gap-2 mb-2">
        <span class="inline-block px-2 py-0.5 text-xs font-medium rounded bg-slate-100 text-slate-700 border border-slate-200 dark:bg-slate-700 dark:text-slate-200 dark:border-slate-600">
            <c:out value="${book.type}" />
        </span>
        <span class="text-xs text-slate-500 dark:text-slate-400">
            <c:out value="${book.year}" />
        </span>
    </div>

    <h3 class="text-base font-semibold text-slate-900 dark:text-slate-100 leading-snug mb-1">
        <c:out value="${book.title}" />
    </h3>

    <p class="text-sm text-slate-600 dark:text-slate-300 mb-1">
        <c:out value="${book.author}" />
    </p>

    <p class="text-xs text-slate-500 dark:text-slate-400 mb-3">
        <c:out value="${categoryLabel}" />
    </p>

    <c:if test="${showDescription}">
        <p class="text-sm text-slate-600 dark:text-slate-300 mb-4 line-clamp-3">
            <c:out value="${book.description}" />
        </p>
    </c:if>

    <div class="mt-auto pt-3 border-t border-slate-100 dark:border-slate-700 flex items-center justify-between gap-2">
        <bvt:statusBadge copies="${book.copies}" />
        <a href="<c:out value='${detailsUrl}' />"
           class="text-sm font-medium text-indigo-600 hover:text-indigo-700 dark:text-indigo-400 dark:hover:text-indigo-300 whitespace-nowrap">
            View Details
        </a>
    </div>
</div>
