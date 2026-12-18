---
name: xlsx-pricing-sheet
---
What: how to ask Claude for an Excel pricing sheet from approved figures and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

Vietnamese reference: [SKILL.vi.md](SKILL.vi.md)

**When:** a client asks for prices in a spreadsheet, and you have approved figures to share.

**Inputs:** the approved Markdown price table, [../../company/PRODUCTS_AND_PRICING.md](../../company/PRODUCTS_AND_PRICING.md) or internally approved figures, the currency, and the quantities the client asked for.

**What to ask Claude**

1. Read [../../rules/COMMON_RULES.md](../../rules/COMMON_RULES.md). Ask Claude to read it too.
2. Attach or paste the approved price table and say: "Make an Excel sheet from these figures. Do not add prices, discounts, or items that are not in the table."
3. Ask for clear column headings, one row per item, and the currency in the heading or a note.
4. Ask for totals to use spreadsheet formulas, so a changed quantity updates the total.
5. Ask Claude to mark sample figures as illustrative.
6. Ask Claude to list any figure it could not find in the approved source.

**How to check the result**

- Every price matches the approved source; no new figure appears.
- Change one quantity and confirm the total recalculates.
- Currency, units, and tax treatment match the approved source, or the sheet says they are not included.
- Discounts, SLA terms, and custom prices appear only when internally approved.
- Column widths show every value, with no cut-off text.

**Done when:** the sheet matches the approved figures, formulas work, and a reviewer has approved it before the client receives it.
