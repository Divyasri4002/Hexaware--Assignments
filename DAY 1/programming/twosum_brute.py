numbers = [2, 7, 11, 15]

target = 9

for i in range(len(numbers)):  # will go to each number one by one
    for j in range(i + 1, len(numbers)):  # will add first number chosen to remaining
        # ones one by one to receive target
        if numbers[i] + numbers[j] == target:
            print(numbers[i], numbers[j])