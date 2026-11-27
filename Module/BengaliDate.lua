local p = {}

-- Conversion for Bengali Numerals
local bn_digits = {'০','১','২','৩','৪','৫','৬','৭','৮','৯'}
local function toBengali(num)
    local str = tostring(num)
    return str:gsub('%d', function(d) return bn_digits[tonumber(d)+1] end)
end

-- Arrays for Month and Day Names
local days_of_week = {"রবিবার", "সোমবার", "মঙ্গলবার", "বুধবার", "বৃহস্পতিবার", "শুক্রবার", "শনিবার"}
local greg_months = {"জানুয়ারি", "ফেব্রুয়ারি", "মার্চ", "এপ্রিল", "মে", "জুন", "জুলাই", "আগস্ট", "সেপ্টেম্বর", "অক্টোবর", "নভেম্বর", "ডিসেম্বর"}
local bn_months = {"বৈশাখ", "জ্যৈষ্ঠ", "আষাঢ়", "শ্রাবণ", "ভাদ্র", "আশ্বিন", "কার্তিক", "অগ্রহায়ণ", "পৌষ", "মাঘ", "ফাল্গুন", "চৈত্র"}
local hijri_months = {"মুহররম", "সফর", "রবিউল আউয়াল", "রবিউস সানি", "জমাদিউল আউয়াল", "জমাদিউস সানি", "রজব", "শাবান", "রমজান", "শাওয়াল", "জিলকদ", "জিলহজ"}

-- Helper: Gregorian to Julian Day Number (JDN)
local function gregorianToJDN(y, m, d)
    local a = math.floor((14 - m) / 12)
    local y2 = y + 4800 - a
    local m2 = m + 12 * a - 3
    return d + math.floor((153 * m2 + 2) / 5) + 365 * y2 + math.floor(y2 / 4) - math.floor(y2 / 100) + math.floor(y2 / 400) - 32045
end

-- Helper: Hijri to JDN (Microsoft Kuwaiti Algorithm)
-- Leap years in 30-year cycle: 2, 5, 7, 10, 13, 16, 18, 21, 24, 26, 29
local function hijriToJDN(y, m, d)
    return math.floor((11 * y + 3) / 30) + 354 * y + 30 * m - math.floor((m - 1) / 2) + d + 1948440 - 385
end

-- Helper: JDN to Hijri (Using the exact Kuwaiti Algorithm)
local function jdnToHijri(jdn)
    -- 1. Approximate the year
    local y = math.floor((30 * (jdn - 1948440) + 10646) / 10631)
    
    -- 2. Adjust the year to be exact
    while hijriToJDN(y + 1, 1, 1) <= jdn do y = y + 1 end
    while hijriToJDN(y, 1, 1) > jdn do y = y - 1 end

    -- 3. Find the month
    local m = 1
    while hijriToJDN(y, m + 1, 1) <= jdn do m = m + 1 end

    -- 4. Find the day
    local d = jdn - hijriToJDN(y, m, 1) + 1

    return y, m, d
end

local function isLeapYear(year)
    return (year % 4 == 0 and year % 100 ~= 0) or (year % 400 == 0)
end

function p.main(frame)
    -- Get current time in UTC+6 (Bangladesh Time)
    local now = os.time() + (6 * 3600)
    local t = os.date("*t", now)

    -- Allow manual date input for testing
    local gy = tonumber(frame.args.year) or t.year
    local gm = tonumber(frame.args.month) or t.month
    local gd = tonumber(frame.args.day) or t.day

    -- Day of week
    local dow = tonumber(os.date("%w", os.time({year=gy, month=gm, day=gd, hour=12})))
    local dow_bn = days_of_week[dow + 1]

    -- Gregorian Formatting
    local greg_month_bn = greg_months[gm]
    local greg_year_bn = toBengali(gy)
    local greg_day_bn = toBengali(gd)

    -- Bengali Calendar Calculation (2019-present rule)
    local by
    if gm < 4 or (gm == 4 and gd < 14) then
        by = gy - 594
    else
        by = gy - 593
    end

    local gy_bn_start = by + 593
    local jdn_current = gregorianToJDN(gy, gm, gd)
    local jdn_bn_start = gregorianToJDN(gy_bn_start, 4, 14)
    local diff = jdn_current - jdn_bn_start

    local leap = isLeapYear(gy_bn_start)
    local falgun_days = leap and 30 or 29

    local bm, bd
    if diff < 31 then bm, bd = 1, diff + 1
    elseif diff < 62 then bm, bd = 2, diff - 30
    elseif diff < 93 then bm, bd = 3, diff - 61
    elseif diff < 124 then bm, bd = 4, diff - 92
    elseif diff < 155 then bm, bd = 5, diff - 123
    elseif diff < 186 then bm, bd = 6, diff - 154
    elseif diff < 216 then bm, bd = 7, diff - 185
    elseif diff < 246 then bm, bd = 8, diff - 215
    elseif diff < 276 then bm, bd = 9, diff - 245
    elseif diff < 306 then bm, bd = 10, diff - 275
    elseif diff < 306 + falgun_days then bm, bd = 11, diff - 305
    else bm, bd = 12, diff - (305 + falgun_days)
    end

    local bn_month_name = bn_months[bm]
    local by_bn = toBengali(by)
    local bd_bn = toBengali(bd)

    -- Hijri Calendar Calculation
    local hy, hm, hd = jdnToHijri(jdn_current)
    local hijri_month_bn = hijri_months[hm]
    local hy_bn = toBengali(hy)
    local hd_bn = toBengali(hd)

    -- Final output string
    local result = string.format("আজ %s, %s %s %s সাধারণ অব্দ; %s %s, %s বঙ্গাব্দ; %s %s %s হিজরি।",
        dow_bn, greg_day_bn, greg_month_bn, greg_year_bn,
        bd_bn, bn_month_name, by_bn,
        hd_bn, hijri_month_bn, hy_bn
    )

    return result
end

return p
