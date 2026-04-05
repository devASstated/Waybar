#!/usr/bin/env python3
# cal_render.py — generates pango-marked-up calendar for rofi
import sys, calendar, datetime

offset = int(sys.argv[1]) if len(sys.argv) > 1 else 0
today  = datetime.date.today()

year  = today.year
month = today.month + offset
while month > 12: year += 1; month -= 12
while month < 1:  year -= 1; month += 12

month_name = datetime.date(year, month, 1).strftime("%B %Y")
cal_weeks  = calendar.monthcalendar(year, month)

C_MONTH  = "#00d4aa"
C_WDAY   = "#4895ef"
C_DAY    = "#8899aa"
C_TODAY  = "#00d4aa"
C_EMPTY  = "#313244"
C_WEEK   = "#1a2233"
C_HINT   = "#45475a"

def fg(color, text, bold=False):
    b, be = ("<b>", "</b>") if bold else ("", "")
    return f'<span foreground="{color}">{b}{text}{be}</span>'

lines = []
lines.append(fg(C_MONTH, f"    {month_name:^18s}    ", bold=True))
lines.append(
    fg(C_WEEK, "   ") +
    "  ".join(fg(C_WDAY, d, bold=True) for d in ["Mo","Tu","We","Th","Fr","Sa","Su"])
)

for week in cal_weeks:
    first_day = next((d for d in week if d), None)
    if first_day is None:
        continue
    iso_week = datetime.date(year, month, first_day).isocalendar()[1]
    row = fg(C_WEEK, f"{iso_week:>2} ")
    for day in week:
        if day == 0:
            row += fg(C_EMPTY, "   ")
        elif (day == today.day and month == today.month and year == today.year):
            row += fg(C_TODAY, f"{day:>2}", bold=True) + " "
        else:
            row += fg(C_DAY, f"{day:>2}") + " "
    lines.append(row)

lines.append("")
lines.append(fg(C_HINT, "    ←  prev          next  →    "))

print("\n".join(lines))
