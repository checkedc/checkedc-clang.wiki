The tests in the `llvm/unittests` and the `clang/test/Unit` dirs are based on the Google Test Framework. This wiki details how to run a single tests from these dirs.

Let's assume we want to run the tests in the clang/test/Unit dir.

1. First run the unit tests through ninja. Make sure you redirect the output to a log file as we will need this later.
```
ninja -v check-clang-unit 2>&1 | tee log
```

2. Let's say the following clang-unit tests are failing:
```
Failed Tests (8):
  Clang-Unit :: ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/0
  Clang-Unit :: ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/1
  Clang-Unit :: ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/2
  Clang-Unit :: ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/3
  Clang-Unit :: Tooling/Syntax/./SyntaxTests/SyntaxTreeTests/SyntaxTreeTest.StringLiteral/0
  Clang-Unit :: Tooling/Syntax/./SyntaxTests/SyntaxTreeTests/SyntaxTreeTest.StringLiteral/1
  Clang-Unit :: Tooling/Syntax/./SyntaxTests/SyntaxTreeTests/SyntaxTreeTest.StringLiteral/2
  Clang-Unit :: Tooling/Syntax/./SyntaxTests/SyntaxTreeTests/SyntaxTreeTest.StringLiteral/3
```

3. Let's pick the first failing test: `ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/0`.

4. Search for the test name `ASTMatchersTest.IgnoringParens/0` in the log. You should see something like:
```
******************** TEST 'Clang-Unit :: ASTMatchers/./ASTMatchersTests/ASTMatchersTests/ASTMatchersTest.IgnoringParens/0' FAILED ********************
Note: Google Test filter = ASTMatchersTests/ASTMatchersTest.IgnoringParens/0
[==========] Running 1 test from 1 test case.
[----------] Global test environment set-up.
[----------] 1 test from ASTMatchersTests/ASTMatchersTest
[ RUN      ] ASTMatchersTests/ASTMatchersTest.IgnoringParens/0
/usr/magrang/tmp/src/clang/unittests/ASTMatchers/ASTMatchersNodeTest.cpp:1501: Failure
```

5. The above log tells us the following. Make a note of these.
a. The file containing the failing test is `ASTMatchersNodeTest.cpp`.
b. The Google Test filter is `ASTMatchersTests/ASTMatchersTest.IgnoringParens/0`.

6. Now we open our log file and search for compilation line for the file `ASTMatchersNodeTest.cpp` found in step 5.
If you do not find it then it means this file was compiled in a previous run of `ninja check-clang-unit`.
So we need to re-compile this file to get the name of the object file.

7. We will need to delete the dir containing the object file for the above file in order to force recompilation.
```
cd $BUILD_DIR
find . -name ASTMatchersNodeTest.cpp.o | xargs rm -rf
```

8. Now rebuild the tests:
```
ninja -v check-clang-unit 2>&1 | tee log
```

9. Now open the log file again and look for the compilation line for `ASTMatchersNodeTest.cpp`.
Get the name of the object file from the compile line. The name of the object file should be something like `ASTMatchersNodeTest.cpp.o`.

10. Now we need the name of the exe in which the above object file is linked. So we search for the name of the object file in the log and look at the link command line.

11. In the link command line the name of the exe should be the after following `-o`. Grab that exe name. We are now ready to execute our test.

12. Execute the test with the Google filter found in step 5.
```
tools/clang/unittests/ASTMatchers/ASTMatchersTests --gtest_filter=ASTMatchersTests/ASTMatchersTest.IgnoringParens/0
```