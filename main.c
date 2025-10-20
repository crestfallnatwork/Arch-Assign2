#include "memory_utils.h"
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
  if (argc != 2) {
    fprintf(stderr, "Usage: %s <5-digit SRNO>\n", argv[0]);
    return 1;
  }

  int srno = atoi(argv[1]);

  // Initialize memory
  memory_init(srno);
// Do not make changes above
#include "addrs.txt"
  // Make changes here to allocate huge pages to specific addresses
  // You can call allocate_huge_page with the desired addresses or write your
  // own logic Example usage for allocating huge page at address addr
  // allocate_huge_page(addr);

  // Do not make changes below
  // Benchmark memory
  memory_benchmark();

  return 0;
}
