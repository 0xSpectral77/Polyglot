import re
from pathlib import Path

def check_for__valid_wordlist(wordlist):
    file = Path(wordlist)
    if (file.exists() == False):
        return 1
    elif (file.is_dir()):
        return 2
    else:
        return 0

def check_for_valid_url(url):
    expression = r"(?i)\Ahttps?://(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.)*[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?::[0-9]{1,5})?(?:[/?#][^\s]*)?\Z"
    result = re.fullmatch(expression, url)
    if result is not None: 
        return 0
    else: 
        return 1


def check_for_method(method):
    valid_methods = ["GET", "POST", "PUT", "PATCH", "DELETE", "HEAD", "OPTIONS", "CONNECT", "TRACE", "QUERY"]
    if method not in valid_methods:
        return 1
    else: 
        return 0

def check_for_mode(mode):
    valid_modes = ["fuzzer", "subfinder"]    
    if mode not in valid_modes:
        return 1
    else:
        return 0

def check_args(args):
    errors = {}
    valid_url = check_for_valid_url(args.url)
    errors.update({"valid_url": valid_url})
    valid_wordlist = check_for__valid_wordlist(args.wordlist)
    errors.update({"valid_wordlist" : valid_wordlist})
    valid_xmethod = check_for_method(args.xmethod)
    errors.update({"valid_xmethod" : valid_xmethod})
    valid_mode = check_for_mode(args.mode)
    errors.update({"valid_mode" : valid_mode})

    return errors

def args_errors(args):
    no_errors = False
    errors = check_args(args)
    messages = []
    for k,v in errors.items():
        match k:
            case "valid_url": 
                if (v == 1):
                    messages.append("No es una url válida")
            case "valid_wordlist":
                if (v == 1):
                    messages.append("El archivo seleccionado como wordlist no existe")
                elif (v == 2):
                    messages.append("El archivo es un directorio, no se puede utilizar")
            case "valid_mode":
                if(v == 1):
                    messages.append("El modo de funcionamiento no existe")
            case "valid_xmethod":
                if(v == 1):
                    messages.append("El método HTTP seleccionado no existe")

    if len(messages) == 0:
        no_errors = True
    return messages, no_errors