import src.printer as printer
import src.utils as utils
import src.request_maker as request_maker

def fuzz(line, args):
    valid_extensions = []
    clean_line = utils.clean_line(args.url, line)
    valid_extensions.append("")

    if args.extensions is not None:
        for extension in args.extensions:
            valid_extensions.append(extension)

    for valid_extension in valid_extensions:
        if valid_extension != "":
            clean_line2 = utils.add_extesion(clean_line, valid_extension)
        else:
            clean_line2 = clean_line
        r = request_maker.make_request(args, clean_line2)
        not_valid_request = request_maker.filter_request(args, r)
        if not_valid_request == False:
            printer.print_route(r)
    

        


