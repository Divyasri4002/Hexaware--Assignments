
learner_ids = [101, 105, 109, 112, 115, 120, 125, 130, 135, 140]

def binary_search(arr, target):
    low = 0
    high = len(arr) - 1

    while low <= high:
        mid = (low + high) // 2

        if arr[mid] == target:
            return mid

        elif arr[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1


print(binary_search(learner_ids, 125))  # 6
print(binary_search(learner_ids, 115))  # 4
print(binary_search(learner_ids, 200))  # -1
