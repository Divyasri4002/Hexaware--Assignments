scores = [10, 20, 30, 40, 50, 60]

target = 70

left = 0
right = len(scores) - 1

found = False

while left < right:

    total = scores[left] + scores[right]

    if total == target:
        print("Pair found:", scores[left], scores[right])
        found = True
        break

    elif total < target:
        left = left + 1

    else:
        right = right - 1

if found == False:
    print("No pair found")