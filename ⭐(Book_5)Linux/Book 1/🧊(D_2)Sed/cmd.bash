# ♦️ Basic Replacement

# Replace "Computer Science" with "CS"
sed 's/Computer Science/CS/' "🔸(T_01)sed.txt"

# Replace all occurrences of "B" with "Pass"
sed 's/ B/Pass/g' "🔸(T_01)sed.txt"

# Replace "C" with "Fail" only in lines 3 and 4
sed '3,4s/C/Fail/' "🔸(T_01)sed.txt"

# Replace multiple words (example: "Electrical Engineering" -> "EE", "Mechanical Engineering" -> "ME")
sed -e 's/Electrical Engineering/EE/' -e 's/Mechanical Engineering/ME/' "🔸(T_01)sed.txt"

---

# ♦️ Delete / Remove

# Delete line 2
sed '2d' "🔸(T_01)sed.txt"

# Delete empty lines
sed '/^$/d' "🔸(T_01)sed.txt"

# Delete lines containing a specific word (e.g., "Alice")
sed '/Alice/d' "🔸(T_01)sed.txt"

---

# ♦️ Insert / Add

# Insert a line at the beginning
sed '1i Student list:' "🔸(T_01)sed.txt"

# Append a line at the end
sed '$a End of list' "🔸(T_01)sed.txt"

# Insert before a specific line containing "John"
sed '/John/i Note: Top student' "🔸(T_01)sed.txt"

---

# ♦️ Print / Display Specific Lines

# Print first 5 lines
sed -n '1,5p' "🔸(T_01)sed.txt"

# Print lines matching "CS" (Computer Science)
sed -n '/CS/p' "🔸(T_01)sed.txt"

# Print line numbers along with content
sed '=' "🔸(T_01)sed.txt" | sed 'N;s/\n/ /'

---

# ♦️ Substitution with Case Sensitivity

# Replace "pass" or "Pass" with "PASSED" (ignore case)
sed 's/[Pp]ass/PASSED/g' "🔸(T_01)sed.txt"

# Replace only first occurrence per line
sed 's/Fail/FAILED/' "🔸(T_01)sed.txt"

# Replace all occurrences per line
sed 's/Fail/FAILED/g' "🔸(T_01)sed.txt"

---

# ♦️ Combining Multiple Edits (in-place optional)

# Multiple replacements + delete empty lines (without changing original file)
sed -e 's/Computer Science/CS/g' -e 's/B/Pass/g' -e '/^$/d' "🔸(T_01)sed.txt"

# To edit file in-place (overwrite original)
sed -i -e 's/Computer Science/CS/g' -e 's/B/Pass/g' -e '/^$/d' "🔸(T_01)sed.txt"

---

# ♦️ Advanced Patterns

# Replace column 4 grade "C" with "Fail" only for students older than 22 (using regex)
sed '/,[2-9][3-9],/s/C/Fail/' "🔸(T_01)sed.txt"

# Swap two words (e.g., swap first and last name if format is "John Doe")
sed -r 's/([A-Za-z]+) ([A-Za-z]+)/\2 \1/' "🔸(T_01)sed.txt"
