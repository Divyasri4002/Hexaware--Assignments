attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]


def calculate_attendance_percentage(attendance):
    result = []

    for learner in attendance:
        if learner["total"] == 0:
            percentage = 0
        else:
            percentage = (learner["present"] / learner["total"]) * 100

        result.append((learner["name"], percentage))

    return result


print(calculate_attendance_percentage(attendance))