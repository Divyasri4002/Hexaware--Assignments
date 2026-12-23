scores = [10, 20, 30, 40, 50, 60, 70]

target = 90

left = 0
right = len(scores) - 1

found = False

while left < right:

    total = scores[left] + scores[right]

    if total == target:
        print("Scores:", scores[left], scores[right])
        print("Positions:", left, right)
        found = True
        break

    elif total < target:
        left += 1

    else:
        right -= 1

if not found:
    print("Pair not found")