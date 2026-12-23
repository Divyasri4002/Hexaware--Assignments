#create dict for learners
learners = {
    11: "A",
    12: "B",
    13: "C",
    14: "D",
    15: "E"
}

print(learners)

#search by id

learner_id = 12

if learner_id in learners:
    print("Name: ", learners[learner_id])
else:
    print("Not found")

#update learner's name

learner_id = 14

if learner_id in learners:
    new_name = "S"

    learners[learner_id] = new_name
    print("Name updated")

else:
    print("Learner id not found")

print(learners)

#set to identify duplicate learner IDs

learner_ids = [11, 12, 13, 12, 14, 15, 11, 13]

unique_ids = set(learner_ids)

print("unique ids: ",unique_ids)