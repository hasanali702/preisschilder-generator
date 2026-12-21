<!doctype html>
<html lang="de">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#f5f4ef">
  <title>Preisschilder & Preisliste</title>
  <style>
    :root {
      color-scheme: light;
      --paper: #f5f4ef;
      --surface: #fff;
      --ink: #20231f;
      --muted: #6d716a;
      --line: #dedfd8;
      --accent: #245c45;
      --accent-hover: #194733;
      --soft-green: #e9f1eb;
      --danger: #a33b32;
      --shadow: 0 12px 32px rgb(34 42 35 / 7%);
    }

    * { box-sizing: border-box; }
    body {
      margin: 0;
      padding: 32px 22px 60px;
      background: var(--paper);
      color: var(--ink);
      font: 15px/1.5 Arial, Helvetica, sans-serif;
    }
    button, input, select, textarea { font: inherit; }
    button { cursor: pointer; }
    .app { max-width: 1160px; margin: 0 auto; }
    .eyebrow {
      margin: 0 0 7px;
      color: var(--accent);
      font-size: 12px;
      font-weight: 700;
      letter-spacing: .12em;
      text-transform: uppercase;
    }
    h1 { margin: 0; font-size: clamp(27px, 4vw, 38px); letter-spacing: -.04em; line-height: 1.12; }
    .subtitle { max-width: 680px; margin: 11px 0 27px; color: var(--muted); }
    .panel {
      margin: 0 0 18px;
      padding: 22px;
      border: 1px solid var(--line);
      border-radius: 14px;
      background: var(--surface);
      box-shadow: var(--shadow);
    }
    .panel-heading {
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      gap: 16px;
      margin-bottom: 18px;
    }
    h2 { margin: 0; font-size: 18px; letter-spacing: -.02em; }
    .hint { margin: 4px 0 0; color: var(--muted); font-size: 13px; }
    .grid {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 16px;
      align-items: end;
    }
    label { display: block; margin-bottom: 6px; font-size: 12px; font-weight: 700; }
    input, select, textarea {
      width: 100%;
      min-height: 43px;
      padding: 10px 12px;
      border: 1px solid #cfd2c9;
      border-radius: 7px;
      outline: none;
      background: #fff;
      color: var(--ink);
    }
    input:focus, select:focus, textarea:focus {
      border-color: var(--accent);
      box-shadow: 0 0 0 3px rgb(36 92 69 / 13%);
    }
    input[type="number"] { font-variant-numeric: tabular-nums; }
    .actions { display: flex; flex-wrap: wrap; gap: 9px; margin-top: 18px; }
    .btn {
      min-height: 40px;
      padding: 9px 13px;
      border: 1px solid var(--line);
      border-radius: 7px;
      background: #fff;
      color: var(--ink);
      font-size: 13px;
      font-weight: 700;
      transition: background .15s, border-color .15s, transform .15s;
    }
    .btn:hover { border-color: #aeb4aa; background: #f8f9f6; }
    .btn:active { transform: translateY(1px); }
    .btn-primary { border-color: var(--accent); background: var(--accent); color: #fff; }
    .btn-primary:hover { border-color: var(--accent-hover); background: var(--accent-hover); }
    .btn-soft { border-color: #d3e2d6; background: var(--soft-green); color: var(--accent); }
    .btn-danger { min-height: 30px; padding: 5px 9px; border-color: #ead4d1; color: var(--danger); }
    .btn-danger:hover { border-color: #d5aaa4; background: #fff7f6; }
    .divider { height: 1px; margin: 18px 0; background: var(--line); }
    textarea { min-height: 95px; resize: vertical; }
    .table-wrap { overflow-x: auto; }
    table { width: 100%; border-collapse: collapse; font-size: 13px; }
    th, td { padding: 11px 10px; border-bottom: 1px solid var(--line); text-align: left; vertical-align: middle; }
    th { color: var(--muted); font-size: 11px; letter-spacing: .045em; text-transform: uppercase; }
    tbody tr:last-child td { border-bottom: 0; }
    .empty { padding: 26px 12px; color: var(--muted); text-align: center; }
    .pill {
      display: inline-block;
      padding: 3px 8px;
      border-radius: 20px;
      background: var(--soft-green);
      color: var(--accent);
      font-size: 11px;
      font-weight: 700;
      white-space: nowrap;
    }
    .price { font-weight: 700; white-space: nowrap; }
    .print-section { margin-top: 30px; }
    .section-title {
      margin: 25px 0 14px;
      padding-bottom: 8px;
      border-bottom: 1px solid var(--line);
      font-size: 20px;
    }
    .labels-grid {
      display: grid;
      grid-template-columns: repeat(2, 105mm);
      gap: 0;
      justify-content: start;
    }
    .schild {
      display: flex;
      width: 105mm;
      height: 40mm;
      padding: 3mm 4mm;
      flex-direction: column;
      justify-content: space-between;
      overflow: hidden;
      border: 1px solid #222;
      background: #fff;
      color: #000;
      break-inside: avoid;
      page-break-inside: avoid;
    }
    .schild-top { display: flex; justify-content: space-between; align-items: flex-start; gap: 4mm; }
    .schild-name { max-height: 14mm; overflow: hidden; font-size: 13pt; font-weight: 700; line-height: 1.15; overflow-wrap: anywhere; }
    .schild-meta { padding: .5mm 1.5mm; border: 1px solid #000; font-size: 7.5pt; white-space: nowrap; }
    .schild-bottom {
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      gap: 3mm;
      padding-top: 1.5mm;
      border-top: 1px solid #000;
    }
    .schild-unit { max-width: 55mm; font-size: 8pt; line-height: 1.25; }
    .schild-price { font-size: 21pt; font-weight: 700; line-height: 1; white-space: nowrap; }
    .preisliste-section { margin-top: 28px; }
    .sr-only {
      position: absolute;
      width: 1px;
      height: 1px;
      padding: 0;
      margin: -1px;
      overflow: hidden;
      clip: rect(0, 0, 0, 0);
      white-space: nowrap;
      border: 0;
    }

    @page { size: A4 portrait; margin: 0; }
    @media (max-width: 760px) {
      body { padding: 22px 14px 40px; }
      .grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
      .panel { padding: 17px; }
      .labels-grid { grid-template-columns: 105mm; }
    }
    @media (max-width: 480px) {
      .grid { grid-template-columns: 1fr; }
      .panel-heading { display: block; }
      .actions .btn { flex: 1 1 auto; }
    }
    @media print {
      body { margin: 0; padding: 0; background: #fff; color: #000; }
      .no-print { display: none !important; }
      .print-section { max-width: none; margin: 0; }
      .section-title.hide-on-print { display: none !important; }
      .labels-grid { grid-template-columns: repeat(2, 105mm); gap: 0; padding-top: 8mm; }
      .schild { width: 105mm !important; height: 40mm !important; border: .4mm solid #000 !important; }
      .preisliste-section { margin-top: 0; padding: 10mm; }
      .preisliste-table th { background: #000 !important; color: #fff !important; print-color-adjust: exact; }
      body.print-only-labels .preisliste-section { display: none !important; }
      body.print-only-list .labels-wrapper { display: none !important; }
      body.print-both .preisliste-section { page-break-before: always; break-before: page; }
    }
  </style>
</head>
<body>
  <main class="app">
    <header class="no-print">
      <p class="eyebrow">Einfach kalkulieren & drucken</p>
      <h1>Preisschilder & Preisliste</h1>
      <p class="subtitle">Verkaufspreise für Stück- und Gewichtsartikel berechnen, übersichtlich verwalten und direkt drucken.</p>

      <section class="panel" aria-labelledby="item-heading">
        <div class="panel-heading">
          <div>
            <h2 id="item-heading">Artikel anlegen</h2>
            <p class="hint">Deine Artikel werden automatisch in diesem Browser gespeichert.</p>
          </div>
        </div>
        <form id="itemForm">
          <div class="grid">
            <div>
              <label for="name">Artikelname</label>
              <input id="name" name="name" type="text" placeholder="z. B. Olivenöl extra nativ" required>
            </div>
            <div>
              <label for="tax">Kategorie & MwSt.</label>
              <select id="tax" name="tax">
                <option value="7">Lebensmittel · 7 % MwSt.</option>
                <option value="19">Getränke · 19 % MwSt.</option>
              </select>
            </div>
            <div>
              <label for="mode">Verkaufsart</label>
              <select id="mode" name="mode">
                <option value="piece">Stück (Einheit)</option>
                <option value="weight">Gewicht (kg / 100 g)</option>
              </select>
            </div>
            <div>
              <label for="ek">Einkaufspreis netto (€)</label>
              <input id="ek" name="ek" type="number" step="0.01" min="0.01" placeholder="z. B. 6,50" required>
            </div>
            <div id="weightBox" hidden>
              <label for="kg">Einkaufsgewicht (kg)</label>
              <input id="kg" name="kg" type="number" step="0.01" min="0.01" value="1">
            </div>
            <div>
              <label for="margin">Marge auf Netto-Verkaufspreis (%)</label>
              <input id="margin" name="margin" type="number" step="1" min="1" max="80" value="35" required>
            </div>
          </div>
          <div class="actions">
            <button class="btn btn-primary" type="submit">+ Artikel hinzufügen</button>
            <button class="btn btn-soft" type="button" data-margin="30">Marge 30 %</button>
            <button class="btn btn-soft" type="button" data-margin="35">Marge 35 %</button>
            <button class="btn btn-soft" type="button" data-margin="40">Marge 40 %</button>
          </div>
        </form>

        <div class="divider"></div>
        <label for="bulkText">Schnellimport aus Rechnungstext</label>
        <p class="hint">Format pro Zeile: Name | 7 oder 19 | Stück oder kg | Einkaufspreis | kg</p>
        <textarea id="bulkText" placeholder="Olivenöl 1L | 7 | stueck | 6,50 | 1&#10;Minzwasser 6er | 19 | stueck | 3,20 | 1&#10;Reis Basmati | 7 | kg | 12,00 | 5"></textarea>
        <div class="actions">
          <button class="btn" id="importButton" type="button">Zeilen importieren</button>
          <span id="importStatus" class="hint" role="status" aria-live="polite"></span>
        </div>
      </section>

      <section class="panel" aria-labelledby="items-heading">
        <div class="panel-heading">
          <div>
            <h2 id="items-heading">Deine Artikel</h2>
            <p class="hint" id="itemCount">Noch keine Artikel angelegt.</p>
          </div>
          <button class="btn" id="exportButton" type="button">CSV exportieren</button>
        </div>
        <div class="table-wrap">
          <table>
            <thead>
              <tr>
                <th scope="col">Artikel</th>
                <th scope="col">MwSt.</th>
                <th scope="col">Art</th>
                <th scope="col">EK netto</th>
                <th scope="col">Marge</th>
                <th scope="col">VK brutto</th>
                <th scope="col">Grundpreis / Einheit</th>
                <th scope="col"><span class="sr-only">Aktion</span></th>
              </tr>
            </thead>
            <tbody id="calcBody"></tbody>
          </table>
        </div>
        <div class="actions">
          <button class="btn btn-primary" id="printLabels" type="button">Preisschilder drucken</button>
          <button class="btn btn-primary" id="printList" type="button">Preisliste drucken</button>
          <button class="btn" id="printBoth" type="button">Beides drucken</button>
        </div>
      </section>
    </header>

    <section class="print-section">
      <div class="labels-wrapper">
        <h2 class="section-title hide-on-print">Preisschilder · 105 × 40 mm</h2>
        <div id="labelsGrid" class="labels-grid"></div>
      </div>
      <div class="preisliste-section">
        <h2 class="section-title">Preisliste</h2>
        <div class="table-wrap">
          <table class="preisliste-table">
            <thead>
              <tr>
                <th scope="col">Artikel</th>
                <th scope="col">MwSt.</th>
                <th scope="col">Verkaufspreis (brutto)</th>
                <th scope="col">Einheit / Grundpreis</th>
              </tr>
            </thead>
            <tbody id="preislisteBody"></tbody>
          </table>
        </div>
      </div>
    </section>
  </main>

  <script>
    "use strict";

    const STORAGE_KEY = "mt_items_bw_105x40";
    const euro = new Intl.NumberFormat("de-DE", { style: "currency", currency: "EUR" });
    const number = new Intl.NumberFormat("de-DE", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    const elements = {
      form: document.getElementById("itemForm"),
      name: document.getElementById("name"),
      tax: document.getElementById("tax"),
      mode: document.getElementById("mode"),
      ek: document.getElementById("ek"),
      kg: document.getElementById("kg"),
      margin: document.getElementById("margin"),
      weightBox: document.getElementById("weightBox"),
      bulkText: document.getElementById("bulkText"),
      importStatus: document.getElementById("importStatus"),
      itemCount: document.getElementById("itemCount"),
      calcBody: document.getElementById("calcBody"),
      labelsGrid: document.getElementById("labelsGrid"),
      preislisteBody: document.getElementById("preislisteBody")
    };

    function loadItems() {
      try {
        const stored = JSON.parse(localStorage.getItem(STORAGE_KEY) || "[]");
        return Array.isArray(stored) ? stored.filter(item =>
          item && typeof item.name === "string" &&
          Number.isFinite(Number(item.ek)) &&
          ["piece", "weight"].includes(item.mode)
        ) : [];
      } catch (error) {
        console.error("Gespeicherte Artikel konnten nicht geladen werden.", error);
        return [];
      }
    }

    let items = loadItems();

    function calculate(item) {
      const margin = Math.min(0.8, Math.max(0.01, Number(item.margin) / 100));
      const tax = Number(item.tax) / 100;
      const weight = item.mode === "weight" ? Math.max(0.01, Number(item.kg) || 1) : 1;
      const gross = (Number(item.ek) / weight / (1 - margin)) * (1 + tax);
      const unitHtml = item.mode === "weight"
        ? `Grundpreis: ${number.format(gross)} €/kg<br>${number.format(gross / 10)} €/100 g`
        : `Preis pro Stück<br>inkl. ${item.tax} % MwSt.`;
      const unitText = item.mode === "weight"
        ? `Grundpreis: ${number.format(gross)} € / kg · ${number.format(gross / 10)} € / 100 g`
        : `Preis pro Stück (inkl. ${item.tax} % MwSt.)`;
      return { gross, unitHtml, unitText };
    }

    function appendTextCell(row, text, className = "") {
      const cell = document.createElement("td");
      cell.textContent = text;
      if (className) cell.className = className;
      row.append(cell);
      return cell;
    }

    function saveAndRender() {
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(items));
      } catch (error) {
        console.error("Artikel konnten nicht gespeichert werden.", error);
        alert("Die Artikel konnten nicht im Browser gespeichert werden.");
      }

      elements.calcBody.replaceChildren();
      elements.labelsGrid.replaceChildren();
      elements.preislisteBody.replaceChildren();
      elements.itemCount.textContent = items.length
        ? `${items.length} Artikel gespeichert`
        : "Noch keine Artikel angelegt.";

      if (items.length === 0) {
        const row = document.createElement("tr");
        const cell = document.createElement("td");
        cell.colSpan = 8;
        cell.className = "empty";
        cell.textContent = "Noch keine Artikel. Lege oben deinen ersten Artikel an.";
        row.append(cell);
        elements.calcBody.append(row);
        return;
      }

      for (const item of items) {
        const result = calculate(item);
        const row = document.createElement("tr");
        appendTextCell(row, item.name);
        const taxCell = appendTextCell(row, `${item.tax} %`);
        taxCell.innerHTML = "";
        const taxPill = document.createElement("span");
        taxPill.className = "pill";
        taxPill.textContent = `${item.tax} %`;
        taxCell.append(taxPill);
        appendTextCell(row, item.mode === "weight" ? "Gewicht" : "Stück");
        appendTextCell(row, `${number.format(Number(item.ek))} €`);
        appendTextCell(row, `${number.format(Number(item.margin))} %`);
        appendTextCell(row, euro.format(result.gross), "price");
        appendTextCell(row, result.unitText);
        const actionCell = document.createElement("td");
        const removeButton = document.createElement("button");
        removeButton.type = "button";
        removeButton.className = "btn btn-danger";
        removeButton.textContent = "Löschen";
        removeButton.setAttribute("aria-label", `${item.name} löschen`);
        removeButton.addEventListener("click", () => removeItem(item.id));
        actionCell.append(removeButton);
        row.append(actionCell);
        elements.calcBody.append(row);

        const label = document.createElement("article");
        label.className = "schild";
        const top = document.createElement("div");
        top.className = "schild-top";
        const labelName = document.createElement("div");
        labelName.className = "schild-name";
        labelName.textContent = item.name;
        const labelTax = document.createElement("div");
        labelTax.className = "schild-meta";
        labelTax.textContent = `${item.tax} % MwSt.`;
        top.append(labelName, labelTax);
        const bottom = document.createElement("div");
        bottom.className = "schild-bottom";
        const unit = document.createElement("div");
        unit.className = "schild-unit";
        if (item.mode === "weight") {
          unit.textContent = `Grundpreis: ${number.format(result.gross)} €/kg · ${number.format(result.gross / 10)} €/100 g`;
        } else {
          unit.textContent = `Preis pro Stück · inkl. ${item.tax} % MwSt.`;
        }
        const price = document.createElement("div");
        price.className = "schild-price";
        price.textContent = euro.format(result.gross);
        bottom.append(unit, price);
        label.append(top, bottom);
        elements.labelsGrid.append(label);

        const listRow = document.createElement("tr");
        appendTextCell(listRow, item.name);
        appendTextCell(listRow, `${item.tax} %`);
        appendTextCell(listRow, euro.format(result.gross), "price");
        appendTextCell(listRow, result.unitText);
        elements.preislisteBody.append(listRow);
      }
    }

    function removeItem(id) {
      items = items.filter(item => item.id !== id);
      saveAndRender();
    }

    function toggleWeight() {
      const isWeight = elements.mode.value === "weight";
      elements.weightBox.hidden = !isWeight;
      elements.kg.required = isWeight;
    }

    function addItem(event) {
      event.preventDefault();
      const name = elements.name.value.trim();
      const ek = Number(elements.ek.value);
      const kg = Number(elements.kg.value);
      const margin = Number(elements.margin.value);
      if (!name || !Number.isFinite(ek) || ek <= 0 ||
          !Number.isFinite(margin) || margin < 1 || margin > 80 ||
          (elements.mode.value === "weight" && (!Number.isFinite(kg) || kg <= 0))) {
        alert("Bitte prüfe Artikelname, Einkaufspreis, Marge und Gewicht.");
        return;
      }
      items.push({
        id: (globalThis.crypto?.randomUUID?.() || `${Date.now()}-${Math.random()}`),
        name,
        tax: Number(elements.tax.value),
        mode: elements.mode.value,
        ek,
        kg: elements.mode.value === "weight" ? kg : 1,
        margin
      });
      elements.name.value = "";
      elements.ek.value = "";
      elements.name.focus();
      saveAndRender();
    }

    function importBulk() {
      let added = 0;
      let skipped = 0;
      for (const line of elements.bulkText.value.split(/\r?\n/)) {
        if (!line.trim()) continue;
        const parts = line.split("|").map(part => part.trim());
        const name = parts[0];
        const tax = Number(parts[1]);
        const mode = /kg|gewicht/i.test(parts[2] || "") ? "weight" : "piece";
        const ek = Number((parts[3] || "").replace(",", "."));
        const kg = Number((parts[4] || "1").replace(",", "."));
        const margin = Number(elements.margin.value);
        if (parts.length < 4 || !name || ![7, 19].includes(tax) ||
            !Number.isFinite(ek) || ek <= 0 ||
            (mode === "weight" && (!Number.isFinite(kg) || kg <= 0))) {
          skipped++;
          continue;
        }
        items.push({
          id: globalThis.crypto?.randomUUID?.() || `${Date.now()}-${Math.random()}`,
          name, tax, mode, ek, kg: mode === "weight" ? kg : 1, margin
        });
        added++;
      }
      elements.importStatus.textContent = `${added} importiert${skipped ? ` · ${skipped} übersprungen (Eingabe prüfen)` : ""}`;
      if (added) saveAndRender();
    }

    function exportCSV() {
      const quote = value => `"${String(value).replaceAll('"', '""')}"`;
      const rows = [["Name", "MwSt", "Art", "EK_Netto", "Marge_Pct", "VK_Brutto"]];
      for (const item of items) {
        rows.push([item.name, `${item.tax}%`, item.mode, number.format(Number(item.ek)),
          `${item.margin}%`, number.format(calculate(item).gross)]);
      }
      const csv = "\uFEFF" + rows.map(row => row.map(quote).join(";")).join("\r\n");
      const url = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
      const link = document.createElement("a");
      link.href = url;
      link.download = "preisliste.csv";
      link.click();
      URL.revokeObjectURL(url);
    }

    function printSection(target) {
      document.body.classList.remove("print-only-labels", "print-only-list", "print-both");
      document.body.classList.add(`print-${target === "labels" ? "only-labels" : target === "list" ? "only-list" : "both"}`);
      window.print();
    }

    elements.mode.addEventListener("change", toggleWeight);
    elements.form.addEventListener("submit", addItem);
    document.getElementById("importButton").addEventListener("click", importBulk);
    document.getElementById("exportButton").addEventListener("click", exportCSV);
    document.getElementById("printLabels").addEventListener("click", () => printSection("labels"));
    document.getElementById("printList").addEventListener("click", () => printSection("list"));
    document.getElementById("printBoth").addEventListener("click", () => printSection("both"));
    document.querySelectorAll("[data-margin]").forEach(button => {
      button.addEventListener("click", () => {
        const margin = Number(button.dataset.margin);
        elements.margin.value = margin;
        items = items.map(item => ({ ...item, margin }));
        saveAndRender();
      });
    });

    window.addEventListener("afterprint", () => {
      document.body.classList.remove("print-only-labels", "print-only-list", "print-both");
    });
    toggleWeight();
    saveAndRender();
  </script>
</body>
</html>
