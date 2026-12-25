#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_map>

using VertexMask = std::uint32_t;

bool is_prime(int candidate) {
    if (candidate < 2) return false;
    for (int d = 2; d * d <= candidate; ++d)
        if (candidate % d == 0) return false;
    return true;
}

class AlternatingPaths {
public:
    explicit AlternatingPaths(int order) {
        if (order < 1 || order > 27 || order % 2 == 0) {
            throw std::invalid_argument("order must be positive, odd and at most 27");
        }
        for (int v = 1; v <= order; ++v) {
            if (v % 2) odds |= VertexMask{1} << v;
            else evens |= VertexMask{1} << v;
            for (int w = 1; w <= order; ++w) {
                if ((v + w) % 2 && is_prime(v * w + 1)) {
                    neighbors[v] |= VertexMask{1} << w;
                }
            }
        }
    }

    std::uint64_t count() {
        std::uint64_t result = 0;
        for (VertexMask starts = odds; starts; starts &= starts - 1) {
            const int start = std::countr_zero(starts);
            result += complete(start, odds ^ (VertexMask{1} << start), evens);
        }
        return result;
    }

    std::size_t states() const { return cache.size(); }

private:
    VertexMask odds = 0;
    VertexMask evens = 0;
    std::array<VertexMask, 28> neighbors{};
    std::unordered_map<std::uint64_t, std::uint64_t> cache;

    std::uint64_t complete(int end, VertexMask remaining_odds, VertexMask remaining_evens) {
        if (!remaining_odds) return 1;
        const auto key = (static_cast<std::uint64_t>(remaining_odds | remaining_evens) << 5) | end;
        if (auto entry = cache.find(key); entry != cache.end()) return entry->second;

        std::uint64_t ways = 0;
        for (VertexMask options = neighbors[end] & remaining_evens; options; options &= options - 1) {
            const int even = std::countr_zero(options);
            for (VertexMask next = neighbors[even] & remaining_odds; next; next &= next - 1) {
                const int odd = std::countr_zero(next);
                ways += complete(odd, remaining_odds ^ (VertexMask{1} << odd),
                                 remaining_evens ^ (VertexMask{1} << even));
            }
        }
        cache.emplace(key, ways);
        return ways;
    }
};

int main() {
    for (const int n : {5, 17, 19, 21}) {
        AlternatingPaths paths(n);
        const auto count = paths.count();
        std::cout << n << ' ' << count << ' ' << paths.states() << '\n';
    }
}
