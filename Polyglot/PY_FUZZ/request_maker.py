import requests 

def make_request(args, line):
    
    match args.xmethod:
        case "GET":
            r = requests.get(line, allow_redirects=False)
            return r

def filter_request(args,r):
    not_allowed_request = False
    if args.block_codes is None or args.block_sizes is None:
        return not_allowed_request
    if str(r.status_code) in args.block_codes:
        not_allowed_request = True
    elif str(len(r.content)) in args.block_sizes:
        not_allowed_request = True
    return not_allowed_request