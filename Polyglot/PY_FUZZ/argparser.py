import argparse

def parse_args():
    parser = argparse.ArgumentParser(prog="Herramienta de Fuzzing Web recursiva y multihilo")
    parser.add_argument("-t", "--threads", type=int, required=False, help="Número de hilos")
    parser.add_argument("-u", "--url", type=str, required=True, help="Url a auditar")
    parser.add_argument("-w", "--wordlist", type=str, required=True, help="Wordlist a utilizar")
    parser.add_argument("-m", "--mode", type=str, required=True, help="Modo de funcionamiento")
    parser.add_argument("-x", "--xmethod", type=str, required=True, help="Método HTTP")
    parser.add_argument("-bc", "--block-codes", nargs="+", required=False, help="Códigos a ocultar")
    parser.add_argument("-bs", "--block-sizes", nargs="+", required=False, help="Tamaños de respuesta a ocultar")
    parser.add_argument("-c", "--cookies", nargs="+", required=False, help="Cookies")
    parser.add_argument("-xt", "--extensions", nargs="+", required=False, help="Extensiones sobre las que buscar")
    args = parser.parse_args()

    
    return args

