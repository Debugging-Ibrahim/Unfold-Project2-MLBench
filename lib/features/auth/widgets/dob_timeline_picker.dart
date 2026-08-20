import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../../../utils/constants/colors.dart';

/// UDobTimelinePicker: Themed horizontal Date of Birth timeline picker widget
/// with dedicated Month and Year selectors allowing instant selection of Day, Month, and Year.
class UDobTimelinePicker extends StatelessWidget {
  const UDobTimelinePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  /// Open Month Selection Modal
  void _openMonthPicker(BuildContext context, DateTime currentDate) {
    final currentMonth = currentDate.month;
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: UColors.background, // Big Stone #141D38
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.0)),
      ),
      builder: (context) {
        return Container(
          height: 320.0,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: [
              // Drag Handle
              Container(
                width: 40.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: UColors.coolGray.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              const SizedBox(height: 16.0),

              // Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select Birth Month',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16.0,
                      fontWeight: FontWeight.w700,
                      color: UColors.brightSun,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close,
                        color: UColors.coolGray, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),

              // 12-Month Grid
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 2.2,
                    crossAxisSpacing: 10.0,
                    mainAxisSpacing: 10.0,
                  ),
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    final monthNumber = index + 1;
                    final isSelected = monthNumber == currentMonth;

                    return GestureDetector(
                      onTap: () {
                        Get.back();
                        final newDate = DateTime(
                          currentDate.year,
                          monthNumber,
                          currentDate.day > 28 ? 28 : currentDate.day,
                        );
                        onDateSelected(newDate);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? UColors.brightSun
                              : UColors.surface, // Bright Sun vs Blue Slate
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Center(
                          child: Text(
                            months[index].substring(0, 3), // e.g. "Jan"
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14.0,
                              fontWeight: isSelected
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: isSelected
                                  ? UColors.background
                                  : UColors.softWhite,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Open Year Selection Modal
  void _openYearPicker(BuildContext context, DateTime currentDate) {
    final currentYear = currentDate.year;
    final nowYear = DateTime.now().year;

    showModalBottomSheet(
      context: context,
      backgroundColor: UColors.background, // Big Stone #141D38
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.0)),
      ),
      builder: (context) {
        return Container(
          height: 340.0,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: [
              // Drag Handle
              Container(
                width: 40.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: UColors.coolGray.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              const SizedBox(height: 16.0),

              // Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select Birth Year',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16.0,
                      fontWeight: FontWeight.w700,
                      color: UColors.brightSun,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close,
                        color: UColors.coolGray, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),

              // Year Grid (1920 to Present)
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 2.2,
                    crossAxisSpacing: 10.0,
                    mainAxisSpacing: 10.0,
                  ),
                  itemCount: nowYear - 1920 + 1,
                  itemBuilder: (context, index) {
                    final year = nowYear - index;
                    final isSelected = year == currentYear;

                    return GestureDetector(
                      onTap: () {
                        Get.back();
                        final newDate = DateTime(
                          year,
                          currentDate.month,
                          currentDate.day > 28 ? 28 : currentDate.day,
                        );
                        onDateSelected(newDate);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? UColors.brightSun
                              : UColors.surface, // Bright Sun vs Blue Slate
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Center(
                          child: Text(
                            '$year',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14.0,
                              fontWeight: isSelected
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: isSelected
                                  ? UColors.background
                                  : UColors.softWhite,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentDate = selectedDate ?? DateTime(2002, 1, 1);
    final monthNameStr = DateFormat('MMMM').format(currentDate);

    return Container(
      decoration: BoxDecoration(
        color: UColors.surface, // Blue Slate #222D49 container background
        borderRadius: BorderRadius.circular(24.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 12.0),
      child: Column(
        children: [
          // ── Top Header Row with Month & Year Selector Badges ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Tappable Month Selector Badge [ Month ▾ ]
              GestureDetector(
                onTap: () => _openMonthPicker(context, currentDate),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 7.0),
                  decoration: BoxDecoration(
                    color: UColors.background, // Big Stone #141D38
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(
                      color: UColors.brightSun.withValues(alpha: 0.4),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        monthNameStr,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: UColors.brightSun,
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      const Icon(
                        Icons.arrow_drop_down_rounded,
                        size: 18.0,
                        color: UColors.brightSun,
                      ),
                    ],
                  ),
                ),
              ),

              // Tappable Year Selector Badge [ 🗓️ 2002 ▾ ]
              GestureDetector(
                onTap: () => _openYearPicker(context, currentDate),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 7.0),
                  decoration: BoxDecoration(
                    color: UColors.brightSun, // Bright Sun #FCDB32
                    borderRadius: BorderRadius.circular(18.0),
                    boxShadow: [
                      BoxShadow(
                        color: UColors.brightSun.withValues(alpha: 0.3),
                        blurRadius: 8.0,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Iconsax.calendar_1,
                        size: 14.0,
                        color: UColors.background,
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        '${currentDate.year}',
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: UColors.background,
                        ),
                      ),
                      const SizedBox(width: 4.0),
                      const Icon(
                        Icons.arrow_drop_down_rounded,
                        size: 18.0,
                        color: UColors.background,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12.0),

          // ── Horizontal Day Timeline Picker ──
          EasyDateTimeLine(
            initialDate: currentDate,
            onDateChange: onDateSelected,
            headerProps: const EasyHeaderProps(
              showHeader:
                  false, // Custom header above provides Month & Year selection
            ),
            dayProps: EasyDayProps(
              height: 72.0,
              width: 58.0,
              dayStructure: DayStructure.dayStrDayNum,
              // ── Selected Day Card (Bright Sun #FCDB32 fill, Big Stone #141D38 text) ──
              activeDayStyle: DayStyle(
                decoration: BoxDecoration(
                  color: UColors.brightSun,
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: UColors.brightSun.withValues(alpha: 0.35),
                      blurRadius: 10.0,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                dayStrStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 12.0,
                  fontWeight: FontWeight.w700,
                  color: UColors.background,
                ),
                dayNumStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 18.0,
                  fontWeight: FontWeight.w800,
                  color: UColors.background,
                ),
              ),
              // ── Unselected Day Cards (Blue Slate #222D49 fill, Cool Gray text) ──
              inactiveDayStyle: DayStyle(
                decoration: BoxDecoration(
                  color: UColors.background.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                dayStrStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 12.0,
                  fontWeight: FontWeight.w500,
                  color: UColors.coolGray,
                ),
                dayNumStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 17.0,
                  fontWeight: FontWeight.w700,
                  color: UColors.softWhite,
                ),
              ),
              // ── Today's Date (Styled IDENTICALLY to unselected cards) ──
              todayStyle: DayStyle(
                decoration: BoxDecoration(
                  color: UColors.background.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                dayStrStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 12.0,
                  fontWeight: FontWeight.w500,
                  color: UColors.coolGray,
                ),
                dayNumStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 17.0,
                  fontWeight: FontWeight.w700,
                  color: UColors.softWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

typedef DobTimelinePicker = UDobTimelinePicker;
