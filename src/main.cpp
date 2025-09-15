#include "app/version.hpp"
#include "util/cli.hpp"
#include "algo/sieve.hpp"
#include <iostream>

int main(int argc, char** argv) {
  auto opt = parse_args(argc, argv);

  if (opt.mode == Options::Help) {
    print_help();
    std::cout << APP_NAME << " v" << APP_VERSION << "\n";
    return 0;
  }

  if (opt.mode == Options::Primes) {
    auto [cnt, sum] = sieve_count_sum(opt.n);
    std::cout << "primes=" << cnt << " sum=" << sum << "\n";
    return 0;
  }

  return 1;
}
