/*#include "core.h"
#include "cli_utils.h"
#include <stdlib.h>
#include <arpa/inet.h>
*/

#include "../include/cli.h"


int main(int argc, char *argv[]) {

    run_cli();
    /*int port = atoi(argv[2]);
    int initial_err = check_for_args(&argc, &port, argv[1]);
    if (initial_err != 0) {
        exit(1);
    }
    
    struct sockaddr_in server_address;

    run_server(argv[1], &port, &server_address);

    */
   
    return 0;
}