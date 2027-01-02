// The search keeps its term when it's closed, so remember it to avoid sending it again when the search is only opened and closed:
let lastSearchTerm;

// Zensical's search field isn't part of a form, so its Google Analytics integration doesn't send search events as Material for MkDocs did.
// The search is inside a shadow root, so "focusout" reaches the document when the focus leaves the search, but not when it moves from the field to a result:
document.addEventListener("focusout", function (event) {
    const field = event.target.shadowRoot?.querySelector("input[name=search]");

    // The data layer only exists when the visitor has accepted analytics cookies:
    if (window.dataLayer && field?.value && field.value !== lastSearchTerm) {
        lastSearchTerm = field.value;
        sendToAnalytics("event", "search", { search_term: field.value });
    }
});

// Google Analytics expects the arguments object and not an array:
function sendToAnalytics() {
    window.dataLayer.push(arguments);
}
