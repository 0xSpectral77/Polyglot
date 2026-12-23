

def normalize_threads(threads):
    if threads is None:
        threads = 1
    return threads

def clean_line(url, line):
    return f"{url}/{line.strip()}"

def add_extesion(url, ext):
    return f"{url}.{ext}"

def count_wordlist_lines(path):
    total = 0
    with open(path, "r") as f:
        for line in f:
            total+=1
    return total

