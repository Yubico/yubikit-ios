// Copyright 2018-2025 Yubico AB
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

#import <XCTest/XCTest.h>
#import "YKFTestCase.h"
#import "YKFNSMutableDataAdditions.h"

@interface YKFNSMutableDataAdditionsTests : XCTestCase

@end

@implementation YKFNSMutableDataAdditionsTests

- (void)testAppendShortWithTag_EncodesHighAndLowByte {
    NSMutableData *data = [[NSMutableData alloc] init];
    [data ykf_appendShortWithTag:0x03 data:0x023f];
    XCTAssertEqualObjects(data, [NSData dataFromHexString:@"0302023f"]);
}

- (void)testAppendShortWithTag_HighByteOnly {
    NSMutableData *data = [[NSMutableData alloc] init];
    [data ykf_appendShortWithTag:0x0e data:0x0100];
    XCTAssertEqualObjects(data, [NSData dataFromHexString:@"0e020100"]);
}

- (void)testAppendShortWithTag_LowByteOnly {
    NSMutableData *data = [[NSMutableData alloc] init];
    [data ykf_appendShortWithTag:0x03 data:0x0001];
    XCTAssertEqualObjects(data, [NSData dataFromHexString:@"03020001"]);
}

- (void)testAppendShortWithTag_IgnoresBitsAboveSixteen {
    NSMutableData *data = [[NSMutableData alloc] init];
    [data ykf_appendShortWithTag:0x03 data:0x12345];
    XCTAssertEqualObjects(data, [NSData dataFromHexString:@"03022345"]);
}

@end
