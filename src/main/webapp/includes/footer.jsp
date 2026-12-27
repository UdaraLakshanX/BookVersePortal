<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
        </main>

        <footer class="border-t border-stone-200 dark:border-stone-800 bg-white dark:bg-stone-900 mt-auto">
            <div class="max-w-5xl mx-auto px-5 py-4 flex flex-col sm:flex-row items-center justify-between gap-2 text-xs text-stone-500 dark:text-stone-400">
                <div>
                    <span class="font-semibold text-stone-700 dark:text-stone-200"><c:out value="${initParam.libraryName}" /></span>
                    <span class="mx-2 text-stone-300 dark:text-stone-600">|</span>
                    <span>Hours: <c:out value="${initParam.libraryHours}" /></span>
                </div>
                <div>
                    Desk Email:
                    <a href="mailto:<c:out value='${initParam.supportEmail}' />"
                       class="text-emerald-800 hover:underline dark:text-emerald-400">
                        <c:out value="${initParam.supportEmail}" />
                    </a>
                </div>
            </div>
        </footer>
    </div>
</div>

</body>
</html>
