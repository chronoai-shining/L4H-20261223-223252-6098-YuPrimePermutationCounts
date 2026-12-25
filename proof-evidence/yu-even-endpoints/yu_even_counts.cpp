#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <unordered_map>

using Mask = std::uint32_t;
using Count = std::uint64_t;

bool prime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; ++d)
        if (n % d == 0) return false;
    return true;
}

struct EvenPaths {
    Mask odd = 0, even = 0;
    std::array<Mask, 28> adj{};
    std::unordered_map<std::uint64_t, Count> memo;

    explicit EvenPaths(int n) {
        for (int i = 1; i <= n; ++i) {
            Mask bit = Mask{1} << i;
            (i % 2 ? odd : even) |= bit;
            for (int j = 1; j <= n; ++j)
                if (i != j && prime(i*j+1)) adj[i] |= Mask{1} << j;
        }
    }

    Count count(int end, Mask rest, bool needs_even_edge, bool finish_odd) {
        const bool last_is_odd = end % 2;
        if (!rest) return !needs_even_edge && last_is_odd == finish_odd;
        int odd_count = std::popcount(rest & odd) + last_is_odd;
        int even_count = std::popcount(rest & even) + !last_is_odd;
        int endpoints_odd = last_is_odd + finish_odd;
        // Number of even–even edges required by parity balance in this suffix.
        if (even_count - odd_count + endpoints_odd - 1 != needs_even_edge) return 0;
        auto key = (static_cast<std::uint64_t>(rest) << 7) |
                    (static_cast<std::uint64_t>(end) << 2) |
                    (unsigned(needs_even_edge) << 1) | unsigned(finish_odd);
        if (auto cached = memo.find(key); cached != memo.end()) return cached->second;
        Count total = 0;
        Mask next = adj[end] & rest;
        if (!last_is_odd && !needs_even_edge) next &= odd;
        for (; next; next &= next - 1) {
            int v = std::countr_zero(next);
            bool uses_even_edge = !last_is_odd && !(v % 2);
            total += count(v, rest ^ (Mask{1} << v), needs_even_edge && !uses_even_edge, finish_odd);
        }
        memo.emplace(key,total);
        return total;
    }

    std::array<Count, 2> classify() {
        Count opposite = 0, odd_endpoints = 0;
        for (Mask starts = odd; starts; starts &= starts - 1) {
            int start = std::countr_zero(starts);
            auto rest = (odd | even) ^ (Mask{1} << start);
            opposite += count(start, rest, false, false);
            odd_endpoints += count(start, rest, true, true);
        }
        return {2 * opposite, odd_endpoints};
    }
};

int main() {
    for (int n : {2,4,6,8,10,12,14,16,18,20,22}) {
        EvenPaths paths(n);
        auto [opposite, odd_endpoints] = paths.classify();
        std::cout << n << ' ' << opposite << ' ' << odd_endpoints << ' '
                  << opposite + odd_endpoints << ' ' << paths.memo.size() << std::endl;
    }
}
