learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"},
    {"id": 105, "name": "Karan", "course": "Python"}
]


def search_by_course(learners, course_name):
    result = []

    for learner in learners:
        if learner["course"] == course_name:
            result.append(learner)

    return result


print(search_by_course(learners, "Python"))
print(search_by_course(learners, "Java"))
print(search_by_course(learners, "C++"))