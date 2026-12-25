<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
</main>

<footer class="bg-white border-t border-slate-200 dark:bg-slate-800 dark:border-slate-700 mt-auto">
    <div class="max-w-6xl mx-auto px-4 py-4 flex flex-col sm:flex-row items-center justify-between gap-2 text-xs text-slate-500 dark:text-slate-400">
        <div>
            <span class="font-medium text-slate-700 dark:text-slate-200"><c:out value="${initParam.libraryName}" /></span>
            <span class="mx-2">|</span>
            <span>Hours: <c:out value="${initParam.libraryHours}" /></span>
        </div>
        <div>
            Support:
            <a href="mailto:<c:out value='${initParam.supportEmail}' />"
               class="text-indigo-600 hover:underline dark:text-indigo-400">
                <c:out value="${initParam.supportEmail}" />
            </a>
        </div>
    </div>
</footer>

</body>
</html>
