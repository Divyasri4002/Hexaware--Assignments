attendance = [1, 1, 0, 1, 1, 1, 0, 1]

count = 0
max_streak = 0

for day in attendance:

    if day == 1:
        count = count + 1

        if count > max_streak:
            max_streak = count

    else:
        count = 0

print("Longest attendance streak:", max_streak)