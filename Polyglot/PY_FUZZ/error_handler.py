import sys
import src.printer as printer

def handle_initial_errors(no_errors, messages):
    if (no_errors == False):
        for message in messages:
            printer.print_error_message(message)
        printer.print_separator()
        sys.exit(1)
    else:
            message = "Los argumentos proporcionados son válidos"
            printer.print_success_message(message)
    printer.print_separator()
    
