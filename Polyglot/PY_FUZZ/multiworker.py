import queue, threading
import src.fuzzer as fuzzer
import src.utils as utils

def multi_worker(q, args):
    while True:
        line = q.get()
        if line is None:
            q.task_done()
            break
        match args.mode.lower():
            case "fuzzer":
                fuzzer.fuzz(line, args)
        q.task_done()

def consumer(args):
    q = queue.Queue(maxsize=1000)

    total = utils.count_wordlist_lines(args.wordlist)

    for i in range(args.threads):
        threading.Thread(target=multi_worker, args=(q,args), daemon=True).start()
    
    with open(args.wordlist, encoding="UTF-8") as f:
        from pwn import log
        p = log.progress("Leyendo archivo: ")
        count = 0
        print("\n")
        for line in f:
            count+=1
            p.status(f"Linea {count}/{total} [ {(count/total * 100):.2f} %]")
            q.put(line.strip())

        for i in range(args.threads):
            q.put(None)
    q.join()