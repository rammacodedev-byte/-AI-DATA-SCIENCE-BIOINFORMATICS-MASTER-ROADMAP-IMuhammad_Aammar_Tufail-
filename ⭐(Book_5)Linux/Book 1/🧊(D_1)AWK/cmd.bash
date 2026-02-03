# ♦️ Basic Field Extraction

# Print names of all Computer Science students
awk -F"," '$3 == "Computer Science" {print $1}' "🔸(T_01).txt"

# Print Name and Age columns
awk -F"," '{print $1, $2}' "🔸(T_01).txt"

# Print CSV nicely with separators
awk -F"," 'BEGIN {print "Name | Age | Department | Grade"} {print $1 " | " $2 " | " $3 " | " $4}' "🔸(T_01).txt"

# ♦️ Aggregations

# Sum of all ages
awk -F"," '{sum += $2} END {print "Sum of Ages =", sum}' "🔸(T_01).txt"

# Count total students
awk -F"," '{count++} END {print "Total Students =", count}' "🔸(T_01).txt"

# Average age (skip header)
awk -F"," 'NR>1 {sum += $2; count++} END {print "Average Age =", sum/count}' "🔸(T_01).txt"

# Average age minus 1 (optional)
awk -F"," '{sum += $2; count++} END {print "Adjusted Average Age =", sum/count-1}' "🔸(T_01).txt"

# Sum and count together (skip header)
awk -F"," 'NR>1 {sum += $2; count++} END {print "Sum =", sum, "Count =", count}' "🔸(T_01).txt"

# ♦️ Filtering / Conditions

# Students with Age > 21 and Grade B
awk -F"," '$2 > 21 && $4 == "B" {print $1 " | " $2 " | " $3 " | " $4}' "🔸(T_01).txt"

# Students in Mechanical Engineering
awk -F"," '$3 == "Mechanical Engineering" {print $1, $2}' "🔸(T_01).txt"

# Students younger than 22
awk -F"," '$2 < 22 {print $1, $2}' "🔸(T_01).txt"

# ♦️ Sorting / Maximum / Minimum

# Find oldest student
awk -F"," 'NR>1 {if($2>max){max=$2; name=$1}} END {print "Oldest:", name, max}' "🔸(T_01).txt"

# Find youngest student
awk -F"," 'NR>1 {if($2<min || NR==2){min=$2; name=$1}} END {print "Youngest:", name, min}' "🔸(T_01).txt"

# ♦️ Multiple Column Conditions

# Computer Science students older than 21
awk -F"," '$3=="Computer Science" && $2>21 {print $1, $2, $4}' "🔸(T_01).txt"

# Electrical Engineering students with grade A
awk -F"," '$3=="Electrical Engineering" && $4=="A" {print $1, $2}' "🔸(T_01).txt"

# ♦️ Formatting & Pretty Printing

# Tab-separated output for better readability (skip header)
awk -F"," 'BEGIN {OFS="\t"; print "Name","Age","Dept","Grade"} NR>1 {print $1,$2,$3,$4}' "🔸(T_01).txt"

# Print only first 3 rows (head equivalent)
awk -F"," 'NR<=3 {print $0}' "🔸(T_01).txt"

# Print last 2 rows (tail equivalent)
awk -F"," 'NR>=(NR-1) {print $0}' "🔸(T_01).txt"

# ♦️ End of Script

