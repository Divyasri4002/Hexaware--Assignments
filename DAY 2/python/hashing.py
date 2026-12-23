learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]

# Duplicate detection
seen = set()
duplicates = []

for learner_id in learner_ids:
    if learner_id in seen:
        if learner_id not in duplicates:
            duplicates.append(learner_id)
    else:
        seen.add(learner_id)

print("Duplicates:", duplicates)


# Dictionary creation
learners = {
    101: "Amit",
    102: "Neha",
    103: "Raj",
    104: "Priya",
    105: "Karan",
    106: "Arun"
}

# Search
print("Search ID 103:", learners.get(103))

# Update
learners[103] = "Rahul"

print("Updated:", learners[103])

# Dictionary lookup
print("Dictionary lookup:", learners.get(105))

# List lookup
learner_list = [
    (101, "Amit"),
    (102, "Neha"),
    (103, "Rahul"),
    (104, "Priya"),
    (105, "Karan"),
    (106, "Arun")
]

target = 105
result = None

for learner in learner_list:
    if learner[0] == target:
        result = learner[1]
        break

print("List lookup:", result)