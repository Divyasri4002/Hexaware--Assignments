
# 1. Create an adjacency list (Graph)

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print("Adjacency List:")
print(graph)


# 2. Print connected courses for Python Basics

print("\nConnected courses for Python Basics:")

print(graph["Python Basics"])


# 3. Print all vertices (Course Names)

print("\nAll Vertices:")

for course in graph:
    print(course)


# 4. Create an adjacency matrix

vertices = list(graph.keys())

matrix = []

for course in vertices:

    row = []

    for connected_course in vertices:

        if connected_course in graph[course]:
            row.append(1)
        else:
            row.append(0)

    matrix.append(row)


# Print adjacency matrix

print("\nAdjacency Matrix:")

for row in matrix:
    print(row)
