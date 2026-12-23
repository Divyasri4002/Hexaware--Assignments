enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]


def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicates = []

    for enrollment in enrollments:
        if enrollment in seen:
            if enrollment not in duplicates:
                duplicates.append(enrollment)
        else:
            seen.add(enrollment)

    return duplicates


print(find_duplicate_enrollments(enrollments))