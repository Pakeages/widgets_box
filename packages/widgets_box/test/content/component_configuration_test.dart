import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  testWidgets('focused defaults merge in nested scopes and local zero wins', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              components: [
                WBIconBoxTheme(size: 64, radius: 17, color: Colors.red),
              ],
            ),
            child: Column(
              children: [
                const WBIconBox(key: ValueKey('sibling'), icon: Icons.add),
                WBTheme(
                  data: const WBThemeData(
                    components: [WBIconBoxTheme(color: Colors.blue)],
                  ),
                  child: const WBIconBox(
                    key: ValueKey('nested'),
                    icon: Icons.add,
                    radius: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final sibling = t.widget<Container>(
      find
          .descendant(
            of: find.byKey(const ValueKey('sibling')),
            matching: find.byType(Container),
          )
          .first,
    );
    final nested = t.widget<Container>(
      find
          .descendant(
            of: find.byKey(const ValueKey('nested')),
            matching: find.byType(Container),
          )
          .first,
    );
    expect(sibling.constraints!.maxWidth, 64);
    expect(nested.constraints!.maxWidth, 64);
    expect(
      (sibling.decoration! as BoxDecoration).borderRadius,
      BorderRadius.circular(17),
    );
    expect(
      (nested.decoration! as BoxDecoration).borderRadius,
      BorderRadius.zero,
    );
    expect(
      t
          .widget<Icon>(
            find.descendant(
              of: find.byKey(const ValueKey('nested')),
              matching: find.byType(Icon),
            ),
          )
          .color,
      Colors.blue,
    );
  });
  testWidgets(
    'card inherits explicit tokens and media configuration without changing defaults',
    (t) async {
      Widget page(WBThemeData data) => MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: data,
            child: WBCard.media(
              image: const Icon(Icons.home),
              child: const Text('card'),
            ),
          ),
        ),
      );
      await t.pumpWidget(page(const WBThemeData()));
      BoxDecoration decoration() => t
          .widgetList<Container>(find.byType(Container))
          .map((w) => w.decoration)
          .whereType<BoxDecoration>()
          .first;
      expect(decoration().borderRadius, BorderRadius.circular(16));
      await t.pumpWidget(
        page(
          const WBThemeData(
            tokens: WBTokens(radius: 3, cardPadding: EdgeInsets.zero),
            cards: WBCardTheme(
              style: WBCardStyle.bordered,
              imageSize: 30,
              borderWidth: 0,
            ),
          ),
        ),
      );
      expect(decoration().borderRadius, BorderRadius.circular(3));
      expect(decoration().border!.top.width, 0);
      expect(
        t.widget<ClipRRect>(find.byType(ClipRRect)).borderRadius,
        BorderRadius.zero,
      );
      expect(
        t
            .widget<SizedBox>(
              find
                  .descendant(
                    of: find.byType(ClipRRect),
                    matching: find.byType(SizedBox),
                  )
                  .first,
            )
            .width,
        30,
      );
    },
  );

  testWidgets(
    'focused changes rebuild existing widgets and preserve siblings',
    (t) async {
      final color = ValueNotifier<Color>(Colors.red);
      addTearDown(color.dispose);
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                const WBArrow(key: ValueKey('outside')),
                ValueListenableBuilder<Color>(
                  valueListenable: color,
                  builder: (_, color, child) => WBTheme(
                    data: WBThemeData(
                      components: [WBArrowTheme(color: color, size: 31)],
                    ),
                    child: child!,
                  ),
                  child: const WBArrow(key: ValueKey('inside')),
                ),
              ],
            ),
          ),
        ),
      );
      Icon arrow(String key) => t.widget<Icon>(
        find.descendant(
          of: find.byKey(ValueKey(key)),
          matching: find.byType(Icon),
        ),
      );
      expect(arrow('inside').color, Colors.red);
      expect(arrow('inside').size, 31);
      color.value = Colors.green;
      await t.pump();
      expect(arrow('inside').color, Colors.green);
      expect(arrow('outside').color, isNull);
      expect(arrow('outside').size, 18);
    },
  );

  testWidgets(
    'false overrides configured badge borders and backend semantic color remains instance-owned',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: const WBThemeData(
                components: [
                  WBStatusBadgeTheme(
                    color: Colors.purple,
                    outlined: true,
                    leadingDot: true,
                  ),
                ],
              ),
              child: const WBStatusBadge(
                label: 'Paid',
                colorValue: 'success',
                outlined: false,
                leadingDot: false,
              ),
            ),
          ),
        ),
      );
      final status = t.widget<WBStatus>(find.byType(WBStatus));
      expect(status.outlined, false);
      expect(status.leadingDot, false);
      expect(status.textColor, const Color(0xFF2E7D4F));
    },
  );

  testWidgets(
    'images and avatars resolve geometry and retain instance content',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: const WBThemeData(
                components: [
                  WBAvatarTheme(
                    size: 71,
                    backgroundColor: Colors.red,
                    textStyle: TextStyle(fontSize: 23),
                  ),
                  WBImageTheme(width: 82, height: 41, radius: 9),
                ],
              ),
              child: const Column(
                children: [
                  WBAvatar(displayName: 'Ada Lovelace'),
                  WBImage(radius: 0, child: Text('photo')),
                ],
              ),
            ),
          ),
        ),
      );
      expect(t.getSize(find.byType(WBAvatar)), const Size(71, 71));
      expect(t.getSize(find.byType(WBImage)), const Size(82, 41));
      expect(t.widget<Text>(find.text('AL')).style!.fontSize, 23);
      expect(
        t.widget<ClipRRect>(find.byType(ClipRRect)).borderRadius,
        BorderRadius.zero,
      );
      expect(find.text('photo'), findsOneWidget);
    },
  );

  testWidgets('horizontal list applies dimensions padding and zero separator', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              components: [
                WBHorizontalListTheme(
                  height: 77,
                  spacing: 26,
                  padding: EdgeInsets.all(3),
                ),
              ],
            ),
            child: WBHorizontalList<int>(
              items: const [1, 2],
              spacing: 0,
              itemBuilder: (_, item, _) => Text('$item'),
            ),
          ),
        ),
      ),
    );
    expect(t.getSize(find.byType(WBHorizontalList<int>)).height, 77);
    expect(
      t.widget<ListView>(find.byType(ListView)).padding,
      const EdgeInsets.all(3),
    );
    expect(
      t.widgetList<SizedBox>(find.byType(SizedBox)).any((w) => w.width == 0),
      true,
    );
  });

  testWidgets(
    'sliver list configured separator and empty presentation are used',
    (t) async {
      Widget page(List<int> items) => MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              components: [
                WBSliverListTheme(
                  spacing: 13,
                  emptyPadding: EdgeInsets.zero,
                  emptyStyle: TextStyle(fontSize: 29),
                ),
              ],
            ),
            child: CustomScrollView(
              slivers: [
                WBSliverList<int>(
                  items: items,
                  emptyText: 'empty',
                  itemBuilder: (_, item, _) => Text('$item'),
                ),
              ],
            ),
          ),
        ),
      );
      await t.pumpWidget(page([1, 2]));
      expect(
        t
            .widgetList<SizedBox>(find.byType(SizedBox))
            .any((w) => w.height == 13),
        true,
      );
      await t.pumpWidget(page([]));
      expect(t.widget<Text>(find.text('empty')).style!.fontSize, 29);
    },
  );

  testWidgets(
    'feedback composes inherited empty-state presentation and explicit errors',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: const WBThemeData(
                components: [
                  WBEmptyStateTheme(
                    titleStyle: TextStyle(fontSize: 27),
                    spacing: 19,
                  ),
                  WBErrorStateTheme(iconSize: 36, iconColor: Colors.purple),
                ],
              ),
              child: const WBErrorState(message: 'failure'),
            ),
          ),
        ),
      );
      expect(t.widget<Text>(find.text('failure')).style!.fontSize, 27);
      expect(t.widget<Icon>(find.byIcon(Icons.error_outline)).size, 36);
      expect(
        t.widget<Icon>(find.byIcon(Icons.error_outline)).color,
        Colors.purple,
      );
    },
  );

  testWidgets(
    'progress and refresh retain callbacks and configured indicators',
    (t) async {
      var refreshed = false;
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: WBTheme(
              data: const WBThemeData(
                components: [
                  WBProgressTheme(
                    size: 32,
                    strokeWidth: 6,
                    color: Colors.green,
                  ),
                  WBRefreshIndicatorTheme(
                    displacement: 64,
                    edgeOffset: 9,
                    strokeWidth: 5,
                    color: Colors.purple,
                  ),
                ],
              ),
              child: WBRefreshIndicator(
                onRefresh: () async {
                  refreshed = true;
                },
                child: ListView(children: const [WBProgress()]),
              ),
            ),
          ),
        ),
      );
      final refresh = t.widget<RefreshIndicator>(find.byType(RefreshIndicator));
      expect(refresh.displacement, 64);
      expect(refresh.edgeOffset, 9);
      expect(refresh.color, Colors.purple);
      await refresh.onRefresh();
      expect(refreshed, true);
      final progress = t.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(progress.strokeWidth, 6);
      expect(progress.valueColor!.value, Colors.green);
    },
  );

  testWidgets('page dot animation respects reduced motion and local duration', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: WBTheme(
            data: const WBThemeData(
              components: [
                WBPageDotsTheme(
                  dotSize: 13,
                  activeWidth: 40,
                  duration: Duration(seconds: 2),
                ),
              ],
            ),
            child: const WBPageDots(
              count: 2,
              currentIndex: 0,
              duration: Duration(seconds: 1),
            ),
          ),
        ),
      ),
    );
    final dots = t
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .toList();
    expect(dots.first.duration, Duration.zero);
    expect(dots.first.constraints!.maxWidth, 40);
    expect(dots.last.constraints!.maxWidth, 13);
  });

  testWidgets(
    'gap presets inherit while explicit gap remains local including zero',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: WBTheme(
            data: const WBThemeData(
              tokens: WBTokens(gap: 9),
              components: [WBGapTheme(md: 21)],
            ),
            child: const Column(
              children: [WBGap.md(), WBGap.lg(), WBGap.vertical(0)],
            ),
          ),
        ),
      );
      final gaps = t
          .widgetList<SizedBox>(find.byType(SizedBox))
          .map((w) => w.height)
          .toList();
      expect(gaps, containsAllInOrder([21, 9, 0]));
    },
  );
  final presentations = <(String, WBComponentTheme<dynamic>, Widget, String)>[
    (
      'amount',
      const WBAmountTextTheme(
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
      ),
      const WBAmountText(amount: 12, format: _amount),
      'amount',
    ),
    (
      'detail',
      const WBDetailRowTheme(labelStyle: TextStyle(fontSize: 24)),
      const WBDetailRow(label: 'label', value: 'value'),
      'label',
    ),
    (
      'divider',
      const WBDividerTextTheme(textStyle: TextStyle(fontSize: 24)),
      const WBDividerText(text: 'divide'),
      'divide',
    ),
    (
      'list row',
      const WBListRowTheme(titleStyle: TextStyle(fontSize: 24)),
      const WBListRow(title: 'row'),
      'row',
    ),
    (
      'section',
      const WBSectionHeaderTheme(titleStyle: TextStyle(fontSize: 24)),
      const WBSectionHeader(title: 'section'),
      'section',
    ),
    (
      'tag',
      const WBTagTheme(style: TextStyle(fontSize: 24)),
      const WBTag(text: 'tag'),
      'tag',
    ),
    (
      'welcome',
      const WBWelcomeTheme(dateStyle: TextStyle(fontSize: 24)),
      WBWelcome(
        displayName: 'Ada',
        reference: DateTime(2026, 12, 11),
        dateLabel: 'date',
      ),
      'date',
    ),
    (
      'status',
      const WBStatusTheme(style: TextStyle(fontSize: 24)),
      const WBStatus(text: 'status'),
      'status',
    ),
  ];
  for (final (name, config, widget, text) in presentations) {
    testWidgets('$name consumes focused typography', (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Material(
              child: WBTheme(
                data: WBThemeData(components: [config]),
                child: widget,
              ),
            ),
          ),
        ),
      );
      expect(t.widget<Text>(find.text(text)).style!.fontSize, 24);
      if (name == 'amount') {
        expect(
          t.widget<Text>(find.text(text)).style!.fontWeight,
          FontWeight.w300,
        );
      }
    });
  }

  testWidgets('partial typography merges global nested and instance fields', (
    t,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WBTheme(
            data: const WBThemeData(
              components: [
                WBTagTheme(
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            child: WBTheme(
              data: const WBThemeData(
                components: [WBTagTheme(style: TextStyle(color: Colors.blue))],
              ),
              child: const Material(
                child: WBTag(
                  text: 'merged',
                  style: TextStyle(letterSpacing: 2),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final style = t.widget<Text>(find.text('merged')).style!;
    expect(style.fontSize, 21);
    expect(style.fontWeight, FontWeight.w600);
    expect(style.color, Colors.blue);
    expect(style.letterSpacing, 2);
  });

  testWidgets(
    'rating and positioned status consume focused visual parameters in RTL',
    (t) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: WBTheme(
                data: const WBThemeData(
                  components: [
                    WBRatingBarTheme(count: 3, size: 31, color: Colors.green),
                    WBPositionedStatusTheme(end: 7, top: 5, height: 30),
                  ],
                ),
                child: const Column(
                  children: [
                    WBRatingBar(rating: 3),
                    WBPositionedStatus(
                      text: 'position',
                      child: SizedBox(width: 100, height: 60),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      expect(find.byIcon(Icons.star_rounded), findsNWidgets(3));
      expect(t.widget<Icon>(find.byIcon(Icons.star_rounded).first).size, 31);
      final position = t.widget<PositionedDirectional>(
        find.byType(PositionedDirectional),
      );
      expect(position.end, 7);
      expect(position.top, 5);
      expect(position.height, 30);
    },
  );
}

String _amount(num _) => "amount";
