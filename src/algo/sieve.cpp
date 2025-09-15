#include "algo/sieve.hpp"
#include <vector>

std::pair<long long,long long> sieve_count_sum(long long N) {
  if (N < 2) return {0,0};
  std::vector<unsigned char> is(N+1,1);
  is[0]=0; is[1]=0;

  // вырубим все чётные (>2)
  for (long long i=4; i<=N; i+=2) is[i]=0;

  // p и шаг — только нечётные
  for (long long p=3; p*p<=N; p+=2) if (is[p]) {
    long long step = 2*p;
    for (long long i=p*p; i<=N; i+=step) is[i]=0;
  }

  long long cnt=0, sum=0;
  for (long long i=2;i<=N;++i) if (is[i]) { ++cnt; sum+=i; }
  return {cnt,sum};
}
