from pystyle import Colors, Colorate

SEPARATOR = "━" * 118

def print_separator():
    print(Colorate.Horizontal(
            Colors.red_to_purple,
            SEPARATOR
        ))

def print_banner():

    title = r"""
██████╗ ██╗   ██╗      ███████╗██╗   ██╗███████╗███████╗██╗
██╔══██╗╚██╗ ██╔╝      ██╔════╝██║   ██║╚══███╔╝╚══███╔╝██║
██████╔╝ ╚████╔╝ █████╗█████╗  ██║   ██║  ███╔╝   ███╔╝ ██║
██╔═══╝   ╚██╔╝  ╚════╝██╔══╝  ██║   ██║ ███╔╝   ███╔╝  ╚═╝
██║        ██║         ██║     ╚██████╔╝███████╗███████╗██╗
╚═╝        ╚═╝         ╚═╝      ╚═════╝ ╚══════╝╚══════╝╚═╝
"""

    

    print(Colorate.Diagonal(
        Colors.red_to_purple,
        title,
        1
    ))

    print_separator()

    print(Colorate.Horizontal(
        Colors.red_to_purple,
        "              PYTHON  WEB  FUZZER\n\n"
    ))

    print("        \n         v1.0  •  Desarrollado por 0xSpectral77\n")

    print_separator()

    print()

def print_preview_table(args):
    print(Colorate.Horizontal(
            Colors.red_to_purple,
            "               \n            OPCIONES SELECIONADAS\n\n\n"
        ))
    print(f"\n[+] URL BASE: {args.url}")
    print(f"[+] Wordlist utilizada: {args.wordlist}")
    print(f"[+] Tareas en paralelo: {args.threads}")
    print(f"[+] Método HTTP utilizado: {args.xmethod}")
    print(f"[+] Modo: {args.mode}")
    if args.block_codes is not None:
        codes = ",".join(args.block_codes)
        print(f"[+] Códigos de estado a ocultar: {codes}")

    if args.block_sizes is not None:
        sizes = ",".join(args.block_sizes)
        print(f"[+] Tamaños de respuesta a ocultar: {sizes}")

    if args.cookies is not None:
        cookies = ",".join(args.cookies)
        print(f"[+] Cookies cargadas: {cookies}")

    if args.extensions is not None:
        extensions = ",".join(args.extensions)
        print(f"[+] Extensiones a buscar: {extensions}")

    print("\n")
    print_separator()


def print_route(route):
    print(
    f"{Colors.green}[+]{Colors.reset} "
    f"{route.request.url:<50} | "
    f"{Colors.cyan}CÓDIGO:{Colors.reset} {route.status_code:>3} | "
    f"{Colors.yellow}TAMAÑO:{Colors.reset} {len(route.content):>8} B | "
    f"{Colors.cyan}TIEMPO:{Colors.reset} {route.elapsed} s"
)
def print_error_message(message):
    print(Colors.red + f"[!] Error: {message}\n")

def print_success_message(message):
    print(Colors.green + f"[+] Éxito: {message}\n" + Colors.reset)
    