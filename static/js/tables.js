/* ==========================================================
   Endo-Nutri Explorer – interactive tables
   1) Live filter: <input data-filter-table="tableId"> hides the rows that don't match.
   2) Sorting: click a column header of a <table class="sortable">.
   ========================================================== */

// Lower-case and remove accents, so "garcia" also finds "García"
function normalize(text) {
  return text.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "");
}

// 1) Live filter: every word typed must appear somewhere in the row
function setupFilter(input) {
  const table = document.getElementById(input.dataset.filterTable);
  const rows = Array.from(table.tBodies[0].rows);
  const counter = document.getElementById(input.dataset.filterCount);

  input.addEventListener("input", () => {
    const words = normalize(input.value).split(/\s+/).filter(Boolean);
    let visible = 0;

    rows.forEach(row => {
      const text = normalize(row.textContent);
      const match = words.every(word => text.includes(word));
      row.hidden = !match;
      if (match) visible++;
    });

    if (counter) counter.textContent = `Showing ${visible} of ${rows.length}`;
  });
}

// 2) Sorting: first click A→Z, second click Z→A
function setupSorting(table) {
  const headers = Array.from(table.tHead.rows[0].cells);

  headers.forEach((th, column) => {
    th.addEventListener("click", () => {
      const ascending = th.dataset.order !== "asc";
      headers.forEach(h => delete h.dataset.order);
      th.dataset.order = ascending ? "asc" : "desc";      // CSS shows ▲ or ▼

      const body = table.tBodies[0];
      const rows = Array.from(body.rows);
      rows.sort((a, b) => {
        const x = a.cells[column].textContent.trim();
        const y = b.cells[column].textContent.trim();
        const result = x.localeCompare(y, "en", { numeric: true, sensitivity: "base" });
        return ascending ? result : -result;
      });
      rows.forEach(row => body.appendChild(row));          // re-insert in the new order
    });
  });
}

document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("input[data-filter-table]").forEach(setupFilter);
  document.querySelectorAll("table.sortable").forEach(setupSorting);
});
