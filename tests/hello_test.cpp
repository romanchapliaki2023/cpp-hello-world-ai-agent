#include <gtest/gtest.h>

#include "hello.h"

TEST(HelloWorldTest, BasicAddition) {
    EXPECT_EQ(basic_addition(2, 3), 5);
}

TEST(HelloWorldTest, BasicMessage) {
    EXPECT_EQ(hello_message(), "Hello, World!");
}
