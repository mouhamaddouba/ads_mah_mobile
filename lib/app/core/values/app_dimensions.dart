import 'package:flutter/material.dart';

abstract class AppDimensions {
  static const Size minDesktopSize = Size(800, 1000);

  static const collapsedBarHeight = 60.0;
  static const logoOffset = 40.0;

  static const selectedBorderWidth = 1.0;
  static const borderWidth = 1.0;
  static const sectionBorderWidth = 2.0;

  // For whole item
  static const selectedItemBorderWidth = 1.0;
  static const requiredIndicatorWidth = 3.0;

  static const editChecklistNavHeight01 = 60.0;
  static const editChecklistNavHeight02 = 45.0;

  static const zero = 0.0;

  static const sectionHeight = 42.0;

  static const portraitVideoPlayerMaxHeight = 400;
  static const landscapeVideoPlayerMaxHeight = 200;
  static const videoBottomSheetsWithHeaderHeightOffset = 47;
  static const videoBottomSheetsWithoutHeaderHeightOffset = 10;
  static const videoBottomSheetsHeightRatio = 0.65;

  static const appBottomSheetTemplateHeightFullScreenRatio = 0.95;
  static const appBottomSheetTemplateHeightFullScreenMarginTop = 150.0;
  static const appBottomSheetTemplateHeight = 700.00;

  static const attachButtonSize = 50.0;
  static const attachButtonContainerSize = 80.0;

  static const dotSize05 = 5.0;
  static const dotSize07 = 7.0;
  static const desktopDotSize = 6.0;

  static const elevation01 = 1.0;
  static const elevation02 = 2.0;
  static const elevation04 = 4.0;
  static const elevation08 = 8.0;
  static const elevation10 = 10.0;
  static const elevation16 = 16.0;
  static const appElevation = 0.0;

  static const minFontSize = 09.0;
  static const maxFontSize = fontSize26;

  static const chipHeight = 34.0;

  static const fontSizeScale = 0.0;
  static const fontSize06 = 06.0 - fontSizeScale;
  static const fontSize08 = 08.0 - fontSizeScale;
  static const fontSize09 = 09.0 - fontSizeScale;
  static const fontSize10 = 10.0 - fontSizeScale;
  static const fontSize12 = 12.0 - fontSizeScale;
  static const fontSize14 = 14.0 - fontSizeScale;
  static const fontSize16 = 16.0 - fontSizeScale;
  static const fontSize18 = 18.0 - fontSizeScale;
  static const fontSize20 = 20.0 - fontSizeScale;
  static const fontSize22 = 22.0 - fontSizeScale;
  static const fontSize24 = 24.0 - fontSizeScale;
  static const fontSize26 = 26.0 - fontSizeScale;
  static const fontSize32 = 32.0 - fontSizeScale;
  static const fontSize34 = 34.0 - fontSizeScale;
  static const fontSize42 = 42.0 - fontSizeScale;
  static const fontSize48 = 48.0 - fontSizeScale;
  static const fontSize60 = 60.0 - fontSizeScale;
  static const fontSize80 = 80.0 - fontSizeScale;
  static const fontSize96 = 96.0 - fontSizeScale;

  static const marginOrPadding00 = 0.0;
  static const marginOrPadding01 = 1.0;
  static const marginOrPadding02 = 2.0;
  static const marginOrPadding03 = 3.0;
  static const marginOrPadding04 = 4.0;
  static const marginOrPadding05 = 5.0;
  static const marginOrPadding06 = 6.0;
  static const marginOrPadding08 = 8.0;
  static const marginOrPadding10 = 10.0;
  static const marginOrPadding11 = 11.0;
  static const marginOrPadding12 = 12.0;
  static const marginOrPadding14 = 14.0;
  static const marginOrPadding15 = 15.0;
  static const marginOrPadding16 = 16.0;
  static const marginOrPadding20 = 20.0;
  static const marginOrPadding24 = 24.0;
  static const marginOrPadding26 = 26.0;
  static const marginOrPadding30 = 30.0;
  static const marginOrPadding32 = 32.0;
  static const marginOrPadding36 = 36.0;
  static const marginOrPadding40 = 40.0;
  static const marginOrPadding48 = 48.0;
  static const marginOrPadding50 = 50.0;
  static const marginOrPadding60 = 60.0;
  static const marginOrPadding70 = 70.0;
  static const marginOrPadding80 = 80.0;
  static const marginOrPadding100 = 100.0;
  static const marginOrPadding120 = 120.0;
  static const marginOrPadding137 = 137.0;
  static const marginOrPadding140 = 140.0;
  static const marginOrPadding150 = 150.0;
  static const marginOrPadding200 = 200.0;
  static const marginOrPadding210 = 210.0;
  static const marginOrPadding225 = 225.0;
  static const marginOrPadding280 = 280.0;
  static const marginOrPadding300 = 300.0;
  static const marginOrPadding320 = 320.0;

  static const radius02 = 02.0;
  static const radius04 = 04.0;
  static const radius05 = 05.0;
  static const radius06 = 06.0;
  static const radius08 = 08.0;
  static const radius10 = 10.0;
  static const radius12 = 12.0;
  static const radius14 = 14.0;
  static const radius15 = 15.0;
  static const radius16 = 16.0;
  static const radius20 = 20.0;
  static const radius24 = 24.0;
  static const radius28 = 28.0;
  static const radius30 = 30.0;
  static const radius40 = 40.0;
  static const radius50 = 50.0;
  static const radius60 = 60.0;
  static const radius70 = 70.0;
  static const radius80 = 80.0;
  static const radius100 = 100.0;

  static const iconSize04 = 04.0;
  static const iconSize06 = 06.0;
  static const iconSize08 = 08.0;
  static const iconSize10 = 10.0;
  static const iconSize12 = 12.0;
  static const iconSize14 = 14.0;
  static const iconSize16 = 16.0;
  static const iconSize17 = 17.0;
  static const iconSize18 = 18.0;
  static const iconSize20 = 20.0;
  static const iconSize22 = 22.0;
  static const iconSize24 = 24.0;
  static const iconSize26 = 26.0;
  static const iconSize28 = 28.0;
  static const iconSize30 = 30.0;
  static const iconSize32 = 32.0;
  static const iconSize34 = 34.0;
  static const iconSize36 = 36.0;
  static const iconSize40 = 40.0;
  static const iconSize44 = 44.0;
  static const iconSize46 = 46.0;
  static const iconSize48 = 48.0;
  static const iconSize50 = 50.0;
  static const iconSize60 = 60.0;
  static const iconSize64 = 64.0;
  static const iconSize80 = 80.0;
  static const iconSize100 = 100.0;

  static const fieldHeight40 = 40.0;
  static const fieldHeight48 = 48.0;
  static const fieldHeight52 = 52.0;
  static const fieldHeight60 = 60.0;

  static const itemGridSpacing01 = 16.0;
  static const itemGridSpacing02 = 8.0;

  static const photoOptionImageWidth = 134;
  static const photoOptionImageHeight = 134;

  static const bottomSheetHandleWidth = 36.0;
  static const bottomSheetHandleHeight = 3.0;

  static const iconHorizontalOffset = 10.0;
  static const iconVerticalOffset = 10.0;

  static const attachmentSectionHeight01 = 70; // As attachmentPhotoWidth02
  static const attachmentSectionHeight02 = 60;
  static const attachmentPhotoWidth01 = 200;
  static const attachmentPhotoHeight01 = 80;
  static const attachmentPhotoWidth02 = 70;
  static const attachmentPhotoHeight02 = 70;
  static const attachmentFileHeight = 60; // For one file

  static const attachmentImageOperationOffset = 10;

  static const imageMarkerMaxHeight = 300.0;
  static const imageMarkerSectionHeight = 200;
  static const imageMarkerArrowsMargin = 10;

  static const signatureControlsHeight = 60; // For one file

  // Grouped items
  static const groupedMaxItemsCountInRow = 3.0;
  static const groupedItemPadding = 10.0;
  static const groupedPaddingBetweenItem = marginOrPadding08;

  static const sliderHeight01 = 01.0;
  static const sliderHeight02 = 02.0;
  static const sliderHeight03 = 03.0;
  static const sliderHeight04 = 04.0;
  static const sliderHeight06 = 06.0;
  static const sliderHeight08 = 08.0;
  static const sliderHeight10 = 10.0;
  static const sliderHeight12 = 12.0;
  static const sliderHeight16 = 16.0;
  static const sliderHeight40 = 40.0;

  static const stateHeight = 24.0;
  static const stateWidth = 60.0;

  static const buttonHeight32 = 32.0;
  static const buttonHeight40 = 40.0;
  static const buttonWidth80 = 80.0;
  static const buttonWidth100 = 100.0;
  static const buttonWidth120 = 120.0;

  static const minFontSize04 = 4.0;
  static const minFontSize08 = 8.0;
  static const minFontSize10 = 10.0;
  static const minFontSize12 = 12.0;
  static const minFontSize14 = 14.0;
  static const minFontSize16 = 16.0;
  static const minFontSize24 = 24.0;
  static const minFontSize32 = 32.0;

  static const dotSize01 = 8.0;
  static const dotSize02 = 8.0;
  static const desktopDotSize01 = 4.0;
  static const desktopDotSize02 = 4.0;

  static const circleSize20 = 20.0;
  static const circleSize30 = 30.0;
  static const circleSize44 = 44.0;
  static const circleSize45 = 45.0;
  static const circleSize50 = 50.0;
  static const circleSize70 = 70.0;

  static const chipsGroupHeight = 30.0;

  static const imageEditorToolsHeight = 60.0;

  static const spinSize10 = 10.0;
  static const spinSize14 = 14.0;
  static const spinSize16 = 16.0;
  static const spinSize18 = 18.0;
  static const spinSize20 = 20.0;
  static const spinSize22 = 22.0;
  static const spinSize24 = 24.0;
  static const spinSize25 = 25.0;
  static const spinSize26 = 26.0;
  static const spinSize30 = 30.0;
  static const spinSize40 = 40.0;
  static const spinSize50 = 50.0;
  static const spinSize100 = 100.0;
  static const spinSize150 = 150.0;

  static const height01 = 1.0;
  static const height02 = 2.0;
  static const height03 = 3.0;
  static const height04 = 4.0;
  static const height06 = 6.0;
  static const height08 = 8.0;
  static const height10 = 10.0;
  static const height12 = 12.0;
  static const height16 = 16.0;
  static const height18 = 18.0;
  static const height20 = 20.0;
  static const height22 = 22.0;
  static const height24 = 24.0;
  static const height26 = 26.0;
  static const height28 = 28.0;
  static const height30 = 30.0;
  static const height32 = 32.0;
  static const height36 = 36.0;
  static const height40 = 40.0;
  static const height48 = 48.0;
  static const height50 = 50.0;
  static const height56 = 56.0;
  static const height58 = 58.0;
  static const height59 = 59.0;
  static const height60 = 60.0;
  static const height64 = 64.0;
  static const height70 = 70.0;
  static const height72 = 72.0;
  static const height80 = 80.0;
  static const height94 = 94.0;
  static const height98 = 98.0;
  static const height100 = 100.0;
  static const height110 = 110.0;
  static const height112 = 112.0;
  static const height114 = 114.0;
  static const height120 = 120.0;
  static const height125 = 125.0;
  static const height140 = 140.0;
  static const height150 = 150.0;
  static const height160 = 160.0;
  static const height170 = 170.0;
  static const height200 = 200.0;
  static const height225 = 225.0;
  static const height240 = 240.0;
  static const height245 = 245.0;
  static const height250 = 250.0;
  static const height256 = 256.0;
  static const height260 = 260.0;
  static const height270 = 270.0;
  static const height276 = 276.0;
  static const height280 = 280.0;
  static const height300 = 300.0;
  static const height400 = 400.0;
  static const height500 = 500.0;
  static const height700 = 700.0;

  static const width01 = 01.0;
  static const width02 = 02.0;
  static const width04 = 04.0;
  static const width06 = 06.0;
  static const width08 = 08.0;
  static const width10 = 10.0;
  static const width12 = 12.0;
  static const width16 = 16.0;
  static const width18 = 18.0;
  static const width20 = 20.0;
  static const width22 = 22.0;
  static const width24 = 24.0;
  static const width25 = 25.0;
  static const width28 = 28.0;
  static const width30 = 30.0;
  static const width36 = 36.0;
  static const width40 = 40.0;
  static const width48 = 48.0;
  static const width50 = 50.0;
  static const width56 = 56.0;
  static const width60 = 60.0;
  static const width64 = 64.0;
  static const width70 = 70.0;
  static const width75 = 75.0;
  static const width80 = 80.0;
  static const width90 = 90.0;
  static const width100 = 100.0;
  static const width110 = 110.0;
  static const width115 = 115.0;
  static const width116 = 116.0;
  static const width120 = 120.0;
  static const width125 = 125.0;
  static const width140 = 140.0;
  static const width150 = 150.0;
  static const width156 = 156.0;
  static const width160 = 160.0;
  static const width200 = 200.0;
  static const width225 = 225.0;
  static const width240 = 240.0;
  static const width245 = 245.0;
  static const width250 = 250.0;
  static const width260 = 260.0;
  static const width270 = 270.0;
  static const width280 = 280.0;
  static const width290 = 290.0;
  static const width300 = 300.0;
  static const width304 = 304.0;
  static const height330 = 330.0;
  static const width400 = 400.0;
  static const width500 = 500.0;

  static const offset02 = 02.0;
  static const offset03 = 03.0;
  static const offset05 = 05.0;
  static const offset08 = 08.0;
  static const offset10 = 10.0;
  static const offset13 = 13.0;

  static const childAspectRatioMain = 1.13;

  static const textFieldLabelMargin = 04.0;

  static const logoWidth = 120.0;
  static const logoHeight = 120.0;
  static const spaceAboveLogoInAuthPages = 30.0;

  static const drawerWidthNormal = 106.0;

  static const shareIconsSize = 30.0;

  ///region Thickness
  static const thickness_0_1 = 0.1;
  static const thickness_0_3 = 0.3;
  static const thickness_0_8 = 0.8;
  static const thickness_1_5 = 1.5;
  static const thickness_1_8 = 1.8;
  static const thickness01 = 01.0;
  static const thickness02 = 02.0;
  static const thickness03 = 03.0;
  static const thickness04 = 04.0;
  static const thickness05 = 05.0;
  static const thickness06 = 06.0;
  static const thickness07 = 07.0;
  static const thickness08 = 08.0;
  static const thickness09 = 09.0;
  static const thickness10 = 10.0;

  ///endregion Thickness.

  ///region Zoom
  static const zoom10 = 10.0;
  static const zoom15 = 15.0;
  static const zoom20 = 20.0;

  ///endregion Zoom.

  static const int? maxAdImagesCount = null;
  static const adImageMaxWidth = 1080.0;
  static const adImageMaxHeight = 1080.0;
  static const adImageQuality = 80;
}
