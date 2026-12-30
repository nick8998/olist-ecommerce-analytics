import csv
from os import walk

files = next(walk("data/raw"), (None, None, []))[2]

for file in files:
    if ".csv" in file:
        with open("data/raw/" + file, "r", newline='') as csvfile:
            reader = csv.reader(csvfile)
            header =next(reader, None)
            str_counter = 0
            columns_counter = len(header) if header is not None else 0

            print("="*72)
            print(f"Аудит файла: {file}")
            print(f"Название заголовков: {header}")

            for row in reader:
                str_counter+=1

            print(f"Количество строк: {str_counter}, Количество колонок: {columns_counter}")
            print("="*72)