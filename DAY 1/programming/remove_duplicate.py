def remove_duplicates(ids):

    i = 0

    for j in range(1, len(ids)):

        if ids[i] != ids[j]:

            i = i + 1

            ids[i] = ids[j]

    return ids[:i+1]


ids = [101, 101, 102, 103, 104, 105]

result = remove_duplicates(ids)

print("Unique IDs:", result)