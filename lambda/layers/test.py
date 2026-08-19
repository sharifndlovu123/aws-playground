import faker

fake = faker.Faker()

name = fake.name()
address = fake.address()
print(f"{name}\n{address}")