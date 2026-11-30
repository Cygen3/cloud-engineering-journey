# Lesson 19: Bash Arrays

## 1. Introduction to Bash Arrays

A Bash array is a variable that stores multiple values under one name.

Example:

```bash
servers=("MainServer" "DomainServer" "NetworkServer" "BackupServer")
echo "${servers[@]}"
```

Output:
```text
MainServer DomainServer NetworkServer BackupServer
```

## 2. Accessing and Updating Array Elements

Array indexes start from 0.

```bash
echo "${servers[0]}"
echo "${servers[2]}"
```

Update an element:

```bash
servers[1]="Database"
```

## 3. Array Operations

Count the existing elements:

```bash
echo "${#servers[@]}"
```

Add a new element:

```bash
servers+=("LinuxServer")
```

Remove an element:

```bash
unset 'servers[1]'
```

Display existing indexes:

```bash
echo "${!servers[@]}"
```

**Important:** Removing an element does not automatically renumber the remaining indexes. This creates a sparse array.

## 4. Functions with Arrays

Functions organize commands into reusable sections.

```bash
show_servers() {
    for server in "${servers[@]}"; do
        echo "Server: $server"
    done
}

show_servers
```

## 5. Conditions with Arrays

The `if` statement checks a condition.

Example:

```bash
if [[ -n "$new_server" ]]; then
    servers+=("$new_server")
    echo "Server added successfully"
else
    echo "Error: Server name is empty"
fi
```

The `-n` condition checks whether a string is non-empty.

The `-v` condition checks whether an array index exists.

```bash
if [[ -v "servers[$remove_index]" ]]; then
    echo "Server exists"
else
    echo "Server not found"
fi
```

## 6. Loops and Array Processing

### For loop

Processes elements from a list:

```bash
for server in "${servers[@]}"; do
    echo "$server"
done
```

### While loop

Repeats commands while a condition is true:

```bash
count=0

while [[ $count -lt 3 ]]; do
    echo "$count"
    count=$((count + 1))
done
```

### Break

Stops the entire loop.

### Continue

Skips the current iteration and moves to the next iteration.

## 7. Handling Sparse Array Indexes

When an array element is removed using `unset`, the remaining indexes may have gaps.

Example:

```bash
servers=("MainServer" "DomainServer" "NetworkServer" "BackupServer")
unset 'servers[1]'

echo "${!servers[@]}"
```

Output:

```text
0 2 3
```

To process all remaining elements correctly, use their actual indexes:

```bash
server_indexes=("${!servers[@]}")
count=0

while [[ $count -lt ${#server_indexes[@]} ]]; do
    index=${server_indexes[$count]}
    echo "Index: $index | Server: ${servers[$index]}"
    count=$((count + 1))
done
```

## 8. Practical Project: Server Management List

Project file: `bash/simple-server-manager.sh`

In this project, I practised:

1. Creating an array containing server names.
2. Displaying all servers.
3. Adding a new server.
4. Removing a server using its index.
5. Displaying remaining array indexes.
6. Counting existing array elements.
7. Creating and calling Bash functions.
8. Using `if` conditions for validation.
9. Processing arrays with `for` and `while` loops.
10. Using `break` and `continue`.
11. Handling sparse array indexes.
12. Skipping or stopping at selected servers.

## 9. Important Bash Array Syntax

| Syntax | Purpose |
|---|---|
| `${servers[@]}` | Display all array values |
| `${servers[0]}` | Access an element |
| `${#servers[@]}` | Count existing elements |
| `${!servers[@]}` | Display existing indexes |
| `servers+=("Name")` | Add an element |
| `unset 'servers[1]'` | Remove an element |
| `[[ -n "$value" ]]` | Check for a non-empty string |
| `[[ -v "servers[1]" ]]` | Check whether an index exists |
| `break` | Exit a loop |
| `continue` | Skip the current iteration |

## 10. Lesson Summary

In this lesson, I learned how Bash arrays store multiple values under one variable name. I practised accessing, updating, adding and removing array elements.

I also learned how to use array indexes, count elements, handle sparse arrays, and combine arrays with functions, conditions and loops.

Finally, I applied these concepts in a practical Server Management List project.

**Lesson 19 completed: Bash Arrays.**
