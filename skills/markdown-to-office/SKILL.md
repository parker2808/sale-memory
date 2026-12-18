---
name: markdown-to-office
---
What: how to ask Claude to turn an approved Markdown draft into an Office file and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

Vietnamese reference: [SKILL.vi.md](SKILL.vi.md)

**When:** an approved Markdown draft must become a Word, PowerPoint, Excel, or PDF file. For a proposal document use docx-proposal, and for a pricing sheet use xlsx-pricing-sheet.

**Inputs:** the approved Markdown file, the output type, and any company template.

**What to ask Claude**

1. Read [../../rules/COMMON_RULES.md](../../rules/COMMON_RULES.md) and [../../templates/office/DELIVERABLE_SPECS.md](../../templates/office/DELIVERABLE_SPECS.md).
2. Attach or paste the approved Markdown and say which file type you need.
3. Say: "Keep the Markdown as the source. Do not add, remove, or reword content. Keep the headings, lists, and tables in the same order."
4. Attach the company template when you have one.
5. Ask Claude to list any part it could not convert.

**How to check the result**

- Open the file and compare it with the Markdown section by section.
- Headings, lists, tables, and figures match the approved text.
- Tables are complete, and no text is cut off.
- The file opens in the Office app or viewer the client will use.

If something differs and the Markdown is wrong, fix the Markdown first, then ask Claude to make the file again.

**Done when:** the Office file matches the approved Markdown, and a reviewer has approved it before the client receives it.
