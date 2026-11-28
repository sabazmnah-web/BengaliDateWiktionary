# Bengali Wiktionary Date Template (আজকের তারিখ)

This repository contains the complete source code (Lua module and Wikitext templates) for the **আজকের তারিখ** (Today's Date) template used on the [Bengali Wiktionary](https://bn.wiktionary.org/). 

The purpose of this project is to dynamically calculate and display the current date in three different calendars simultaneously: **Gregorian** (সাধারণ অব্দ), **Bengali** (বঙ্গাব্দ), and **Hijri** (হিজরি).

## ✨ Features

- **Tri-Calendar Display:** Shows the day of the week and the date in Gregorian, Bengali, and Hijri calendars in a single, localized sentence.
- **Bangladeshi Bengali Calendar (2019 Revision):** Accurately implements the modern Bangladeshi rule where the Bengali year starts on April 14th. It correctly handles the leap year rule where the month of Falgun (ফাল্গুন) has 30 days if the Gregorian year is a leap year, and 29 days otherwise.
- **Microsoft Kuwaiti Algorithm:** Uses the exact mathematical 30-year cycle for the Hijri calendar conversion, ensuring precision. The leap years in this cycle are the 2nd, 5th, 7th, 10th, 13th, 16th, 18th, 21st, 24th, 26th, and 29th years.
- **Full Localization:** Automatically converts all numbers into Bengali numerals (০-৯) and uses native Bengali names for days, Gregorian months, Bengali months, and Hijri months.
- **Timezone Correction:** Calculates the date based on Bangladesh Standard Time (UTC+6) instead of the server's default UTC time.
- **Cache-Busting:** Utilizes a dynamic timestamp parameter to bypass MediaWiki's parser cache, ensuring the date updates automatically every day for all users.

## 📂 File Structure

```text
├── README.md
├── Module/
│   ├── BengaliDate.lua          # Core Lua logic for date calculations
│   └── BengaliDate/
│       └── নথি.wikitext         # Documentation for the Lua module
└── Template/
    └── আজকের তারিখ/
        ├── আজকের তারিখ.wikitext # The main template invoking the module
        └── নথি.wikitext         # Documentation for the template
