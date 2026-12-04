import collections
import functools

def mul_ids(ids):
    ids_val = [id_ for id_, _ in ids]
    print(functools.reduce(lambda x,y: x*y, ids_val))

def solution():
    with open("input.txt") as f:
        ids_freq = collections.defaultdict(int)
        for l in f.readlines():
            nid = int(l.strip())
            ids_freq[nid] += 1

        ids_freq_sort = sorted(ids_freq.items(), key=lambda item: item[1])
        
    common_ids = ids_freq_sort[-3:]
    print("solution part 1")
    mul_ids(common_ids)
    
    print("solution part 2")
    mul_ids(ids_freq_sort[:3])

if __name__ == "__main__":
    solution()
