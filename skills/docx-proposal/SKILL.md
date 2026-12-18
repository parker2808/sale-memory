---
name: docx-proposal
---
What: how to ask Claude for a Word proposal from an approved Markdown draft and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

Vietnamese reference: [SKILL.vi.md](SKILL.vi.md)

**When:** a proposal drafted with the proposal-and-rfp skill is approved in Markdown and the client expects a Word or PDF document.

**Inputs:** the approved proposal Markdown, the company proposal template when one exists, and the approved figures.

**What to ask Claude**

1. Read [../../rules/COMMON_RULES.md](../../rules/COMMON_RULES.md). Ask Claude to read it too.
2. Attach the approved Markdown and say: "Make a Word proposal from this text. Keep every section and the wording as approved."
3. Attach the company template when you have one, and ask Claude to use its cover, headings, and footer.
4. Ask for a table of contents when the proposal is long, and for page numbers.
5. Ask for a PDF copy only after the Word file is approved.
6. Ask Claude to list any placeholder it left, such as a name, date, or figure.

**How to check the result**

- All six proposal sections are present and in order.
- Prices match [../../company/PRODUCTS_AND_PRICING.md](../../company/PRODUCTS_AND_PRICING.md) or an internally approved figure, and sample figures say they illustrate only.
- No placeholder, comment, or tracked change is left.
- Page breaks, tables, and the header and footer look right in print view.
- The PDF copy matches the approved Word file.

**Done when:** the Word file matches the approved Markdown, placeholders are gone, and a reviewer has approved it before the client receives it.
