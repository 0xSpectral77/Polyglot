import src.argparser as argparser
import src.printer as printer
import src.checker as checker
import src.utils as utils
import src.error_handler as error_handler
import src.multiworker as multiworker


def main():
    args = argparser.parse_args()
    printer.print_banner()
    messages, no_errors = checker.args_errors(args)
    error_handler.handle_initial_errors(no_errors, messages)
    
    args.threads = utils.normalize_threads(args.threads)
    printer.print_preview_table(args)

    multiworker.consumer(args)
            
    

if __name__ == '__main__':
    main()