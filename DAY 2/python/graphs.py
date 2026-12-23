from collections import deque

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}

# Adjacency Matrix
vertices = list(graph.keys())

matrix = []

for vertex in vertices:
    row = []

    for neighbour in vertices:
        if neighbour in graph[vertex]:
            row.append(1)
        else:
            row.append(0)

    matrix.append(row)

print("Adjacency Matrix:")

for row in matrix:
    print(row)


# BFS
def bfs(graph, start):
    visited = set()
    queue = deque([start])

    visited.add(start)

    while queue:
        node = queue.popleft()
        print(node, end=" ")

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)


# DFS
def dfs(graph, node, visited=None):
    if visited is None:
        visited = set()

    visited.add(node)
    print(node, end=" ")

    for neighbour in graph[node]:
        if neighbour not in visited:
            dfs(graph, neighbour, visited)


# BFS Path Finding
def bfs_path(graph, start, target):
    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        node, path = queue.popleft()

        if node == target:
            return path

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))

    return None


print("\nBFS:")
bfs(graph, "Python Basics")

print("\nDFS:")
dfs(graph, "Python Basics")

print("\n\nPath:")
print(bfs_path(graph, "Python Basics", "Machine Learning"))