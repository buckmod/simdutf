#include <simdutf.h>
#include <string_view>

int main() {
    constexpr std::string_view utf8 = "db\xe2\x82\xac\xf0\x9f\x8c\x8d";
    if (!simdutf::validate_utf8(utf8.data(), utf8.size()) ||
        simdutf::validate_utf8("\xc0\xaf", 2))
        return 1;
    char16_t utf16[8];
    const auto n = simdutf::convert_utf8_to_utf16(utf8.data(), utf8.size(), utf16);
    char data[32];
    const auto len = simdutf::convert_utf16_to_utf8(utf16, n, data);
    return std::string_view(data, len) != utf8;
}
