//
//  CardGetBorderUseCaseTests.swift
//  SparkComponentCardTests
//
//  Created by robin.lemaire on 01/12/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import Testing
@testable import SparkComponentCard
@testable @_spi(SI_SPI) import SparkThemingTesting

// MARK: - Tests

@Suite("Card Get Border Use Case Tests")
struct CardGetBorderUseCaseTests {

    // MARK: - Properties

    private let useCase = CardGetBorderUseCase()
    private let theme = ThemeGeneratedMock.mocked()

    // MARK: - Tests

    @Test("Execute with outlined variant and banner position")
    func executeWithOutlinedVariantAndBannerPosition() {
        // GIVEN
        let variant = CardVariant.outlined
        let headerPosition = CardHeaderPosition.banner

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.small)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.none)
    }

    @Test("Execute with outlined variant and border position")
    func executeWithOutlinedVariantAndBorderPosition() {
        // GIVEN
        let variant = CardVariant.outlined
        let headerPosition = CardHeaderPosition.border

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.small)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.large)
    }

    @Test("Execute with filled variant and banner position")
    func executeWithFilledVariantAndBannerPosition() {
        // GIVEN
        let variant = CardVariant.filled
        let headerPosition = CardHeaderPosition.banner

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.none)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.none)
    }

    @Test("Execute with filled variant and border position")
    func executeWithFilledVariantAndBorderPosition() {
        // GIVEN
        let variant = CardVariant.filled
        let headerPosition = CardHeaderPosition.border

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.none)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.large)
    }

    @Test("Execute with tinted variant and banner position")
    func executeWithTintedVariantAndBannerPosition() {
        // GIVEN
        let variant = CardVariant.tinted
        let headerPosition = CardHeaderPosition.banner

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.none)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.none)
    }

    @Test("Execute with tinted variant and border position")
    func executeWithTintedVariantAndBorderPosition() {
        // GIVEN
        let variant = CardVariant.tinted
        let headerPosition = CardHeaderPosition.border

        // WHEN
        let border = self.useCase.execute(
            theme: self.theme,
            variant: variant,
            headerPosition: headerPosition
        )

        // THEN
        #expect(border.width == self.theme.border.width.none)
        #expect(border.radius == self.theme.border.radius.large)
        #expect(border.headerRadius == self.theme.border.radius.large)
    }
}
