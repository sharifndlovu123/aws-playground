`yq` is a command-line tool used for processing YAML, similar to how `jq` works for JSON. Here are some examples of how to use `yq` for various tasks with YAML files.

Assume you have the following YAML file named `data.yaml`:

```yaml
users:
  - id: 1
    name: John
    age: 30
    city: New York
  - id: 2
    name: Jane
    age: 25
    city: Chicago
  - id: 3
    name: Bob
    age: 22
    city: San Francisco
```

### 1. Extract all user names
To extract just the `name` field from each user:

```bash
yq '.users[].name' data.yaml
```

Output:
```bash
John
Jane
Bob
```

### 2. Extract specific fields (name and city) for each user
To extract both the `name` and `city` fields for each user:

```bash
yq '.users[] | {name, city}' data.yaml
```

Output:
```yaml
name: John
city: New York
---
name: Jane
city: Chicago
---
name: Bob
city: San Francisco
```

### 3. Filter users based on a condition (age > 25)
To filter and display users where the `age` is greater than 25:

```bash
yq '.users[] | select(.age > 25)' data.yaml
```

Output:
```yaml
id: 1
name: John
age: 30
city: New York
```

### 4. Update a field (change city to "Los Angeles" for user with id 3)
To update the `city` of the user with `id: 3` to "Los Angeles":

```bash
yq '(.users[] | select(.id == 3)).city = "Los Angeles"' data.yaml
```

Output:
```yaml
users:
  - id: 1
    name: John
    age: 30
    city: New York
  - id: 2
    name: Jane
    age: 25
    city: Chicago
  - id: 3
    name: Bob
    age: 22
    city: Los Angeles
```

### 5. Add a new user to the list
To add a new user to the list:

```bash
yq '.users += [{"id": 4, "name": "Alice", "age": 28, "city": "Miami"}]' data.yaml
```

Output:
```yaml
users:
  - id: 1
    name: John
    age: 30
    city: New York
  - id: 2
    name: Jane
    age: 25
    city: Chicago
  - id: 3
    name: Bob
    age: 22
    city: Los Angeles
  - id: 4
    name: Alice
    age: 28
    city: Miami
```

### 6. Merge two YAML files
Suppose you have another file, `additional_users.yaml`, that looks like this:

```yaml
users:
  - id: 5
    name: Emma
    age: 31
    city: Boston
```

You can merge it with `data.yaml` like this:

```bash
yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' data.yaml additional_users.yaml
```

Output:
```yaml
users:
  - id: 1
    name: John
    age: 30
    city: New York
  - id: 2
    name: Jane
    age: 25
    city: Chicago
  - id: 3
    name: Bob
    age: 22
    city: Los Angeles
  - id: 5
    name: Emma
    age: 31
    city: Boston
```

### 7. Convert YAML to JSON
To convert a YAML file into JSON format:

```bash
yq eval -j data.yaml
```

Output (in JSON format):
```json
{
  "users": [
    {
      "id": 1,
      "name": "John",
      "age": 30,
      "city": "New York"
    },
    {
      "id": 2,
      "name": "Jane",
      "age": 25,
      "city": "Chicago"
    },
    {
      "id": 3,
      "name": "Bob",
      "age": 22,
      "city": "San Francisco"
    }
  ]
}
```

### 8. Delete a field (remove all `age` fields)
To remove the `age` field from all users:

```bash
yq 'del(.users[].age)' data.yaml
```

Output:
```yaml
users:
  - id: 1
    name: John
    city: New York
  - id: 2
    name: Jane
    city: Chicago
  - id: 3
    name: Bob
    city: San Francisco
```

These examples show how versatile `yq` is for working with YAML, allowing you to select, filter, update, and merge YAML data effortlessly.