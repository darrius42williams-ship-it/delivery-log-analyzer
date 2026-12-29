import csv

count = 0
with open("log.csv") as file:
    reader = csv.DictReader(file)
    for row in reader:
        print(row["driver"])
        count = count + 1

print("Total deliveries:", count)
