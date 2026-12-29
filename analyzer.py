import csv

count = 0
with open("log.csv") as file:
    reader = csv.DictReader(file)
    for row in reader:
        hour, minute = row["pickup"].split(":")
        pickup_minutes = int(hour) * 60 + int(minute)
        count = count + 1

        d_hour, d_minute = row["delivered"].split(":")
        delivered_minutes = int(d_hour) * 60 + int(d_minute)
        minutes_taken = delivered_minutes - pickup_minutes
        print(row["hawb"], "-", row["driver"], "-", minutes_taken, "minutes")

print("Total deliveries:", count)
