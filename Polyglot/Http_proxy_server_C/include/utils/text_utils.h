#ifndef TEXT_UTILS_H
#define TEXT_UTILS_H

#include <stdlib.h>

int obtain_content_length(char buffer[], size_t buffer_size);
int convert_str_to_int(char buffer[]);
int headers_complete(const char *buffer, size_t size);

#endif