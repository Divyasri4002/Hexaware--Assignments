from collections import deque


# 1. ENTITIES (Dictionaries & Sets)
learners = {101: "Amit", 102: "Bhagya", 103: "Chetna"}
trainers = {"T1": "Ravi"}
courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
}
batches = {"B1": {"course": "Python Basics", "trainer": "T1"}}
enrollments = {"B1": set()}  # Set prevents duplicate learner IDs
attendance = {"B1": [20, 18, 22, 19, 21, 25]}
assessments = {101: 85, 102: 92, 103: 78}



# 2. ENROLLMENT (Set - Unique Values)
def enroll(batch_id, learner_id):
    if learner_id in enrollments[batch_id]:
        print(f"Duplicate blocked: {learners[learner_id]} already in {batch_id}")
    else:
        enrollments[batch_id].add(learner_id)
        print(f"Enrolled: {learners[learner_id]} in {batch_id}")


# 3. PREREQUISITE PATH (Graph + BFS)
def find_path(graph, start, target):
    visited = {start}
    queue = deque([[start]])
    while queue:
        path = queue.popleft()
        node = path[-1]
        if node == target:
            return path
        for nxt in graph.get(node, []):
            if nxt not in visited:
                visited.add(nxt)
                queue.append(path + [nxt])
    return None


# 4. COURSE CATEGORIES (BST - Sorted Order)
class Node:
    def __init__(self, val):
        self.val = val
        self.left = None
        self.right = None


def insert_bst(root, val):
    if root is None:
        return Node(val)
    if val < root.val:
        root.left = insert_bst(root.left, val)
    elif val > root.val:
        root.right = insert_bst(root.right, val)
    return root


def inorder(root):
    if root:
        inorder(root.left)
        print(root.val, end=" ")
        inorder(root.right)


# 5. PEAK ATTENDANCE (Sliding Window)
def peak_attendance(days, k=3):
    curr = sum(days[:k])
    best = curr
    for i in range(k, len(days)):
        curr += days[i] - days[i - k]
        best = max(best, curr)
    return best


# 6. LEADERBOARD (Sorting)
def leaderboard(scores):
    return sorted(scores.items(), key=lambda x: x[1], reverse=True)


# RUN TMS
print("1. Enrollments:")
enroll("B1", 101)
enroll("B1", 102)
enroll("B1", 101)

print("\n2. Course Path (BFS):")
print(find_path(courses, "Python Basics", "Machine Learning"))

print("\n3. Sorted Categories (BST):")
root = None
for c in ["Python", "AI", "Cloud", "SQL"]:
    root = insert_bst(root, c)
inorder(root)

print("\n\n4. Peak 3-Day Attendance (Sliding Window):")
print(peak_attendance(attendance["B1"], 3))

print("\n5. Score Leaderboard (Sorting):")
for lid, score in leaderboard(assessments):
    print(f"{learners[lid]}: {score}")