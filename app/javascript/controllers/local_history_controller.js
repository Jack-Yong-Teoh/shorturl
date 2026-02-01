import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["section", "tbody"];
  static values = {
    copyIcon: String,
  };

  connect() {
    this.storageKey = "my_short_urls";
    this.handleNewEntry();
    if (this.hasSectionTarget && this.hasTbodyTarget) {
      this.renderHistory();
    }
  }

  handleNewEntry() {
    const urlParams = new URLSearchParams(window.location.search);
    const newCode = urlParams.get("created_code");
    const newOriginal = urlParams.get("created_original");
    const newId = urlParams.get("created_id");

    if (newCode && newOriginal && newId) {
      this.saveToLocal(newCode, newOriginal, newId);
      window.history.replaceState({}, document.title, window.location.pathname);
    }
  }

  saveToLocal(code, original, id) {
    let history = this.getHistory();

    if (!history.some((item) => item.code === code)) {
      history.unshift({ id, code, original, date: new Date().toISOString() });
      if (history.length > 10) history = history.slice(0, 10);
      localStorage.setItem(this.storageKey, JSON.stringify(history));
    }
  }

  renderHistory() {
    if (!this.hasSectionTarget || !this.hasTbodyTarget) return;
    const history = this.getHistory();

    if (history.length === 0) {
      this.sectionTarget.style.display = "none";
      return;
    }

    this.sectionTarget.style.display = "block";
    this.tbodyTarget.innerHTML = "";

    history.forEach((item) => {
      const fullShortUrl = `${window.location.host}/${item.code}`;
      const shortUrlHref = `${window.location.origin}/${item.code}`;
      const statsUrl = `${window.location.origin}/urls/${item.id}`;

      const tr = document.createElement("tr");

      tr.innerHTML = `
        <td>
          <div style="display: flex; align-items: center;">
            <a href="${shortUrlHref}" target="_blank" class="history-short-link">
              ${fullShortUrl}
            </a>
            <span class="copy-icon-wrapper" 
                  data-action="click->local-history#copy" 
                  data-url="${shortUrlHref}"
                  data-tooltip="Copy">
              ${this.copyIconValue}
            </span>
          </div>
        </td>
        <td style="max-width: 250px;">
           <div style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis; color: #6b7280;">
             ${item.original}
           </div>
        </td>
        <td>
          <a href="${statsUrl}" class="short-url__table-wrapper__badge">Stats</a>
        </td>
      `;
      this.tbodyTarget.appendChild(tr);
    });
  }

  getHistory() {
    return JSON.parse(localStorage.getItem(this.storageKey) || "[]");
  }

  copy(event) {
    event.preventDefault();

    const wrapper = event.currentTarget;
    const url = wrapper.dataset.url;

    const originalTextSpan = wrapper.querySelector("span");
    const originalText = originalTextSpan ? originalTextSpan.innerText : "Copy";

    navigator.clipboard
      .writeText(url)
      .then(() => {
        wrapper.setAttribute("data-tooltip", "Copied!");

        if (originalTextSpan) {
          originalTextSpan.innerText = "Copied!";
        }

        setTimeout(() => {
          wrapper.setAttribute("data-tooltip", "Copy");
          if (originalTextSpan) {
            originalTextSpan.innerText = originalText;
          }
        }, 1500);
      })
      .catch((err) => console.error("Failed to copy", err));
  }
}
