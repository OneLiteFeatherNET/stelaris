import 'package:async_redux/async_redux.dart';
import 'package:flutter/services.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/edit_card/edit_section_card.dart';
import 'package:stelaris/feature/expression/expression_formula_controller.dart';
import 'package:stelaris/feature/expression/expression_general_page.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/model_kinds.dart';

import '../../support/pump_in_app.dart';

const _suggestions = ValueKey('expression_suggestions');
const _signature = ValueKey('expression_signature');
const _formulaKey = ValueKey('expression_formula_text');
final _formula = find.byKey(_formulaKey);
final _formulaEditable = find.descendant(
  of: _formula,
  matching: find.byType(EditableText),
);

const _catalog = ExpressionCatalog(
  functions: [
    CatalogFunction(
      name: 'ROUND',
      category: CatalogFunctionCategory.basic,
      parameters: [
        CatalogParameter(name: 'value'),
        CatalogParameter(name: 'precision'),
      ],
    ),
  ],
  constants: [CatalogConstant(name: 'PI', value: '3.14159')],
);

ExpressionModel _expression({
  String text = '',
  List<ExpressionVariable> variables = const [
    ExpressionVariable(name: 'radius'),
    ExpressionVariable(name: 'rate', type: ExpressionValueType.boolean),
    ExpressionVariable(name: 'height'),
  ],
}) => ExpressionModel(
  uiName: 'Damage',
  id: 'e1',
  expression: text,
  variables: variables,
);

Future<Store<AppState>> _pump(
  WidgetTester tester, {
  ExpressionModel? expression,
  ExpressionCatalog? catalog,
  Size size = const Size(1400, 1600),
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final store = Store<AppState>(
    initialState: AppState(
      selectedExpression: expression ?? _expression(),
      expressionCatalog: catalog,
    ),
  );
  await pumpInApp(tester, store, const ExpressionGeneralPage());
  return store;
}

/// Opens the function picker with the button of the operator toolbar.
Future<void> _openPicker(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('expression_insert_function')));
  await tester.pumpAndSettle();
}

/// Types [query] into the picker's search field.
Future<void> _search(WidgetTester tester, String query) async {
  await tester.enterText(
    find.byKey(const ValueKey('expression_function_search')),
    query,
  );
  await tester.pumpAndSettle();
}

/// Taps the formula field, types [text] and leaves the caret at its end.
Future<void> _type(WidgetTester tester, String text) async {
  await tester.tap(_formula);
  await tester.pumpAndSettle();
  await tester.enterText(_formula, text);
  await tester.pumpAndSettle();
}

Future<void> _key(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the formula is shown typeset below the editor', (tester) async {
    await _pump(tester, expression: _expression(text: 'a * 2'));

    final l10n = lookupAppLocalizations(const Locale('en'));
    final label = find.text(l10n.expression_rendered_formula_label);
    expect(label, findsOneWidget);
    expect(
      find.byType(Math),
      findsWidgets,
      reason: 'the rendered line is drawn as math',
    );
    expect(
      tester.getTopLeft(label).dy,
      greaterThan(tester.getBottomLeft(_formula).dy),
      reason: 'a growing formula must not push the line being typed',
    );
  });

  testWidgets('the suggestions float and leave the page below in place', (
    tester,
  ) async {
    await _pump(tester);
    final chip = find.widgetWithText(ActionChip, 'radius');

    await _type(tester, '2 * r');
    expect(find.byKey(_suggestions), findsOneWidget);
    final open = tester.getTopLeft(chip);

    await _key(tester, LogicalKeyboardKey.escape);

    expect(find.byKey(_suggestions), findsNothing);
    expect(tester.getTopLeft(chip), open);
  });

  testWidgets('the formula and the variables are each in a section card', (
    tester,
  ) async {
    await _pump(tester, expression: _expression(text: 'a * 2'));

    final cards = find.byType(EditSectionCard);
    expect(cards, findsNWidgets(2));
    expect(
      find.descendant(of: cards.first, matching: _formula),
      findsOneWidget,
      reason: 'the editor is in the Formula card',
    );
    expect(
      find.descendant(
        of: cards.last,
        matching: find.widgetWithText(ActionChip, 'radius'),
      ),
      findsOneWidget,
      reason: 'the variable chips are in the Insert a variable card',
    );
  });

  testWidgets('typing the formula stages it in the store as unsaved', (
    tester,
  ) async {
    final store = await _pump(tester, expression: _expression(text: 'a * 2'));

    await _type(tester, 'a * 2 + sqrt(b)');

    expect(store.state.selectedExpression?.expression, 'a * 2 + sqrt(b)');
    expect(store.state.unsavedChanges, NavigationEntry.expression);
  });

  testWidgets('typing a prefix shows the declared variables that match it', (
    tester,
  ) async {
    await _pump(tester);

    await _type(tester, 'r');

    expect(
      find.descendant(
        of: find.byKey(_suggestions),
        matching: find.text('radius'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(_suggestions),
        matching: find.text('rate'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(_suggestions),
        matching: find.text('height'),
      ),
      findsNothing,
    );
  });

  testWidgets(
    'Enter accepts the highlighted suggestion and completes the name',
    (tester) async {
      final store = await _pump(tester);
      await _type(tester, 'ra');

      await _key(tester, LogicalKeyboardKey.enter);

      expect(store.state.selectedExpression?.expression, 'radius');
    },
  );

  testWidgets('Escape closes the suggestion list', (tester) async {
    await _pump(tester);
    await _type(tester, 'ra');

    await _key(tester, LogicalKeyboardKey.escape);

    expect(find.byKey(_suggestions), findsNothing);
  });

  testWidgets('arrow down then Enter picks the second match', (tester) async {
    final store = await _pump(tester);
    await _type(tester, 'ra');

    await _key(tester, LogicalKeyboardKey.arrowDown);
    await _key(tester, LogicalKeyboardKey.enter);

    expect(store.state.selectedExpression?.expression, 'rate');
  });

  testWidgets('tapping a suggestion completes the name', (tester) async {
    final store = await _pump(tester);
    await _type(tester, 'he');

    await tester.tap(
      find.descendant(
        of: find.byKey(_suggestions),
        matching: find.text('height'),
      ),
    );
    await tester.pumpAndSettle();

    expect(store.state.selectedExpression?.expression, 'height');
  });

  testWidgets('no suggestion list appears without declared variables', (
    tester,
  ) async {
    await _pump(tester, expression: _expression(variables: const []));

    await _type(tester, 'ra');

    expect(find.byKey(_suggestions), findsNothing);
  });

  testWidgets('tapping a variable chip inserts its name at the caret', (
    tester,
  ) async {
    final store = await _pump(tester);
    await _type(tester, 'ab');
    await _key(tester, LogicalKeyboardKey.arrowLeft);

    await tester.tap(find.widgetWithText(ActionChip, 'radius'));
    await tester.pumpAndSettle();

    expect(store.state.selectedExpression?.expression, 'aradiusb');
  });

  testWidgets('inserting a chip keeps the focus in the formula field', (
    tester,
  ) async {
    await _pump(tester);
    await _type(tester, 'a');

    await tester.tap(find.widgetWithText(ActionChip, 'height'));
    await tester.pumpAndSettle();

    final editable = tester.state<EditableTextState>(_formulaEditable);
    expect(editable.widget.focusNode.hasFocus, isTrue);
  });

  testWidgets(
    'typing a function prefix suggests the function with its signature',
    (tester) async {
      await _pump(tester, catalog: _catalog);

      await _type(tester, 'ro');

      expect(
        find.descendant(
          of: find.byKey(_suggestions),
          matching: find.text('ROUND(value, precision)'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Enter on a function stages its name with an opening parenthesis',
    (tester) async {
      final store = await _pump(tester, catalog: _catalog);
      await _type(tester, 'ro');

      await _key(tester, LogicalKeyboardKey.enter);

      expect(store.state.selectedExpression?.expression, 'ROUND(');
    },
  );

  testWidgets('the signature highlights the parameter after the comma', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);

    await _type(tester, 'ROUND(a, ');

    final signature = tester.widget<Text>(
      find.descendant(of: find.byKey(_signature), matching: find.byType(Text)),
    );
    final root = signature.textSpan! as TextSpan;
    final bold = [
      for (final span in root.children!.cast<TextSpan>())
        if (span.style?.fontWeight == FontWeight.bold) span.text,
    ];
    expect(root.toPlainText(), 'ROUND(value, precision)');
    expect(bold, ['precision']);
  });

  testWidgets('without the catalog a function prefix suggests nothing', (
    tester,
  ) async {
    await _pump(tester);

    await _type(tester, 'ro');

    expect(find.byKey(_suggestions), findsNothing);
  });

  testWidgets('the catalog is not listed inline below the editor', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);

    expect(
      find.byKey(const ValueKey('expression_function_search')),
      findsNothing,
      reason: 'the functions are reached through the picker, not scrolling',
    );
  });

  testWidgets('the Insert function button opens the picker with a search', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);

    await _openPicker(tester);

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.byKey(const ValueKey('expression_function_search')),
      findsOneWidget,
    );
  });

  testWidgets('the picker search hides functions whose name does not match', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);
    await _openPicker(tester);

    await _search(tester, 'PI');

    expect(
      find.byKey(const ValueKey('expression_function_ROUND')),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey('expression_constant_PI')),
      findsOneWidget,
    );
  });

  testWidgets(
    'clicking a function in the picker inserts its call at the caret',
    (tester) async {
      final store = await _pump(tester, catalog: _catalog);
      await _type(tester, 'a');
      await _openPicker(tester);
      await _search(tester, 'round');

      await tester.tap(find.byKey(const ValueKey('expression_function_ROUND')));
      await tester.pumpAndSettle();

      expect(store.state.selectedExpression?.expression, 'aROUND(');
      expect(store.state.unsavedChanges, NavigationEntry.expression);
    },
  );

  testWidgets('a tap in the picker closes it', (tester) async {
    await _pump(tester, catalog: _catalog);
    await _type(tester, 'a');
    await _openPicker(tester);
    await _search(tester, 'round');

    await tester.tap(find.byKey(const ValueKey('expression_function_ROUND')));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('the formula field has the focus again after a picker insert', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);
    await _type(tester, 'a');
    await _openPicker(tester);
    await _search(tester, 'round');

    await tester.tap(find.byKey(const ValueKey('expression_function_ROUND')));
    await tester.pumpAndSettle();

    final editable = tester.state<EditableTextState>(_formulaEditable);
    expect(editable.widget.focusNode.hasFocus, isTrue);
  });

  testWidgets('clicking a constant in the picker inserts its name', (
    tester,
  ) async {
    final store = await _pump(tester, catalog: _catalog);
    await _type(tester, '2 * ');
    await _openPicker(tester);
    await _search(tester, 'pi');

    await tester.tap(find.byKey(const ValueKey('expression_constant_PI')));
    await tester.pumpAndSettle();

    expect(store.state.selectedExpression?.expression, '2 * PI');
  });

  testWidgets('without a search the picker lists every entry under a header', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);
    await _openPicker(tester);

    expect(find.text('Basic'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('expression_function_ROUND')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('expression_constant_PI')),
      findsOneWidget,
    );
  });

  testWidgets(
    'without the catalog the picker says the functions are unavailable',
    (tester) async {
      await _pump(tester);

      await _openPicker(tester);

      final l10n = AppLocalizations.of(
        tester.element(find.byType(ExpressionGeneralPage)),
      )!;
      expect(find.text(l10n.expression_functions_unavailable), findsOneWidget);
    },
  );

  testWidgets('on a narrow screen the picker fills the screen', (tester) async {
    await _pump(tester, catalog: _catalog, size: const Size(420, 900));

    await _openPicker(tester);

    expect(
      find.descendant(of: find.byType(Dialog), matching: find.byType(AppBar)),
      findsOneWidget,
      reason: 'a full-screen picker has an app bar with a close button',
    );
  });

  testWidgets('on a wide screen the picker floats over the page', (
    tester,
  ) async {
    await _pump(tester, catalog: _catalog);

    await _openPicker(tester);

    expect(
      find.descendant(of: find.byType(Dialog), matching: find.byType(AppBar)),
      findsNothing,
    );
  });

  testWidgets('the + button inserts the operator with spaces at the caret', (
    tester,
  ) async {
    final store = await _pump(tester, catalog: _catalog);
    await _type(tester, 'a');

    await tester.ensureVisible(
      find.byKey(const ValueKey('expression_operator_+')),
    );
    await tester.tap(find.byKey(const ValueKey('expression_operator_+')));
    await tester.pumpAndSettle();

    expect(store.state.selectedExpression?.expression, 'a + ');
  });

  testWidgets('without the catalog the toolbar offers the fixed operators', (
    tester,
  ) async {
    await _pump(tester);

    for (final symbol in [
      '+',
      '-',
      '*',
      '/',
      '^',
      '%',
      '==',
      '!=',
      '<=',
      '>=',
      '&&',
      '||',
      '!',
    ]) {
      expect(
        find.byKey(ValueKey('expression_operator_$symbol')),
        findsOneWidget,
        reason: 'operator $symbol',
      );
    }
  });

  testWidgets('the toolbar shows one of two equal operators, naming both', (
    tester,
  ) async {
    const catalog = ExpressionCatalog(
      operators: [
        CatalogOperator(
          symbol: '==',
          kind: CatalogOperatorKind.infix,
          precedence: 7,
        ),
        CatalogOperator(
          symbol: '=',
          kind: CatalogOperatorKind.infix,
          precedence: 7,
        ),
      ],
    );
    await _pump(tester, catalog: catalog);

    expect(find.byKey(const ValueKey('expression_operator_==')), findsOne);
    expect(find.byKey(const ValueKey('expression_operator_=')), findsNothing);
    final tooltip = tester.widget<Tooltip>(
      find.ancestor(
        of: find.byKey(const ValueKey('expression_operator_==')),
        matching: find.byType(Tooltip),
      ),
    );
    expect(tooltip.message, contains('also written ='));
  });

  testWidgets('a variable chip has the variable color and its type icon', (
    tester,
  ) async {
    await _pump(tester);

    final context = tester.element(_formula);
    final colors = Theme.of(context).colorScheme;
    final chip = tester.widget<ActionChip>(
      find.widgetWithText(ActionChip, 'radius'),
    );
    expect(chip.backgroundColor, colors.tertiaryContainer);
    expect((chip.avatar! as Icon).icon, Icons.tag);
  });

  testWidgets('the long formula hint is behind the info icon', (tester) async {
    await _pump(tester);

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.expression_hint_expression_short), findsOneWidget);
    expect(find.text(l10n.expression_hint_expression), findsNothing);
    expect(
      tester
          .widget<Tooltip>(find.byKey(const ValueKey('expression_hint_more')))
          .message,
      l10n.expression_hint_expression,
    );
  });

  testWidgets(
    'a function and a variable get distinct styles in the highlighting',
    (tester) async {
      await _pump(tester, catalog: _catalog);
      await _type(tester, 'ROUND(radius, 2)');

      final context = tester.element(_formulaEditable);
      final controller =
          tester.state<EditableTextState>(_formulaEditable).widget.controller
              as ExpressionFormulaController;
      final root = controller.buildTextSpan(
        context: context,
        withComposing: false,
        style: const TextStyle(),
      );
      final spans = {
        for (final span in root.children!.cast<TextSpan>())
          span.text!: span.style,
      };
      final colors = Theme.of(context).colorScheme;

      expect(spans['ROUND']?.color, colors.primary);
      expect(spans['radius']?.color, colors.tertiary);
      expect(spans['ROUND']?.color, isNot(spans['radius']?.color));
    },
  );

  testWidgets('a store text change with the same id replaces the field text', (
    tester,
  ) async {
    final store = await _pump(tester, expression: _expression(text: 'a'));

    store.dispatch(
      SelectModelAction(expressionKind, _expression(text: 'radius * 2')),
    );
    await tester.pumpAndSettle();

    final editable = tester.state<EditableTextState>(_formulaEditable);
    expect(editable.widget.controller.text, 'radius * 2');
  });

  testWidgets('a shorter store text keeps the caret inside the new text', (
    tester,
  ) async {
    final store = await _pump(tester, expression: _expression(text: ''));
    await _type(tester, 'radius * 2');

    store.dispatch(SelectModelAction(expressionKind, _expression(text: 'r')));
    await tester.pumpAndSettle();

    final editable = tester.state<EditableTextState>(_formulaEditable);
    expect(editable.widget.controller.selection.baseOffset, 1);
  });
}
