// AndroidParityTests.swift
// Category B tests verifying SwiftUI clock environment keys work correctly.
// These exercise the same code paths used on Android via SkipSwiftUI.

import Clocks
import XCTest

#if canImport(SwiftUI)
  import SwiftUI

  @available(macOS 13, iOS 16, watchOS 9, tvOS 16, *)
  final class ClockEnvironmentParityTests: XCTestCase {
    func testContinuousClockEnvironmentDefault() {
      // Verify EnvironmentValues.continuousClock returns a valid clock.
      let env = EnvironmentValues()
      let clock = env.continuousClock
      XCTAssertNotNil(clock)
    }

    func testSuspendingClockEnvironmentDefault() {
      // Verify EnvironmentValues.suspendingClock returns a valid clock.
      let env = EnvironmentValues()
      let clock = env.suspendingClock
      XCTAssertNotNil(clock)
    }

    func testContinuousClockEnvironmentDefaultIsContinuousClock() {
      // Verify the default value is actually a ContinuousClock.
      let env = EnvironmentValues()
      let clock = env.continuousClock
      XCTAssertTrue(clock is ContinuousClock)
    }

    func testSuspendingClockEnvironmentDefaultIsSuspendingClock() {
      // Verify the default value is actually a SuspendingClock.
      let env = EnvironmentValues()
      let clock = env.suspendingClock
      XCTAssertTrue(clock is SuspendingClock)
    }

    func testClockEnvironmentCanBeOverridden() {
      // Verify the environment values are settable (for dependency injection).
      var env = EnvironmentValues()
      let testClock = ImmediateClock()
      env.continuousClock = testClock
      // After override, the value should no longer be a ContinuousClock
      XCTAssertFalse(env.continuousClock is ContinuousClock)
    }

    func testClockEnvironmentSuspendingOverride() {
      // Verify round-trip for suspending clock override.
      var env = EnvironmentValues()
      let testClock = ImmediateClock()
      env.suspendingClock = testClock
      XCTAssertFalse(env.suspendingClock is SuspendingClock)
    }
  }
#endif
