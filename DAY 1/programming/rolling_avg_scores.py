scores = [70, 80, 90, 60, 85, 95]

window_sum = scores[0] + scores[1] + scores[2]
averages = []

averages.append(round(window_sum / 3, 2))

for i in range(3, len(scores)):
    window_sum = window_sum - scores[i - 3] + scores[i]

    average = round(window_sum / 3, 2)
    averages.append(average)

print(averages)