attendance = [20, 18, 22, 19, 21, 25, 23]

window_sum = attendance[0] + attendance[1] + attendance[2]
max_sum = window_sum

for i in range(3, len(attendance)):
    window_sum = window_sum - attendance[i - 3] + attendance[i]

    if window_sum > max_sum:
        max_sum = window_sum

print("Maximum three-day attendance:", max_sum)