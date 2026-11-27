# Bengali Wiktionary Date Template (আজকের তারিখ)

This repository contains the source code for the Bengali Date template used on the Bengali Wiktionary (bn.wiktionary.org).

## Features
- Displays the current date in three calendars: Gregorian (সাধারণ অব্দ), Bengali (বঙ্গাব্দ - 2019-present rule), and Hijri (হিজরি).
- Uses the **Microsoft Kuwaiti algorithm** for precise Islamic date conversion.
- Automatically formats numbers into Bengali numerals (০-৯).
- Handles time zone conversion to Bangladesh Standard Time (UTC+6).
- Includes a cache-buster to ensure dates update automatically.

## File Structure
- `Module/BengaliDate.lua`: The core Lua logic (Scribunto module) for date calculations.
- `Template/আজকের তারিখ.wikitext`: The template that invokes the module.
- `.../নথি.wikitext`: Documentation pages for both the module and the template.

## Usage
On Bengali Wiktionary, simply add:
`{{আজকের তারিখ}}`

To test a specific date:
`{{আজকের তারিখ|year=2026|month=11|day=27}}`
