#define DOCTEST_CONFIG_IMPLEMENT_WITH_MAIN
#include <doctest.h>

#include <up_forever/version.hpp>
#include <up_forever/version_dev.hpp>

#include <cstdint>
#include <string>

using up_forever::Version;

static_assert(Version::name == "up_forever");
static_assert(Version::numeric == ((uint64_t{Version::major} << 32U) | (uint64_t{Version::minor} << 16U) | uint64_t{Version::patch}));
static_assert(Version::at_least(Version::major, Version::minor, Version::patch));
static_assert(Version::at_least(0));
static_assert(!Version::at_least(Version::major + 1));
static_assert(Version::suffix.empty(), "a plain release has no suffix");

TEST_CASE("the version strings agree with the numbers") {
  const std::string expected = std::to_string(Version::major) + "." + std::to_string(Version::minor) + "." + std::to_string(Version::patch);
  CHECK(Version::version == expected);
  CHECK(Version::full_string == std::string(Version::name) + " v" + expected);
}

// Generated with VERSION_FULL "<project version>.dev7": the strings carry the pre-release part, the numbers don't.
using DevVersion = up_forever_dev::Version;

static_assert(DevVersion::suffix == "dev7");
static_assert(DevVersion::numeric == Version::numeric, "a dev build compares by its numbers, like the release");
static_assert(DevVersion::at_least(Version::major, Version::minor, Version::patch));

TEST_CASE("a dev version keeps its suffix in the strings") {
  const std::string numbers = std::to_string(Version::major) + "." + std::to_string(Version::minor) + "." + std::to_string(Version::patch);
  CHECK(DevVersion::version == numbers + ".dev7");
  CHECK(DevVersion::full_string == std::string(DevVersion::name) + " v" + numbers + ".dev7");
}
