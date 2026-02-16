import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';
import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/error/error.dart';

final plugin = EmptyPlugin();

class EmptyPlugin extends Plugin {
  @override
  String get name => 'empty_plugin';

  @override
  void register(PluginRegistry registry) {
    // Register diagnostics, quick fixes, and assists.

    registry.registerWarningRule(Rule());
  }
}

class Rule extends MultiAnalysisRule {
  Rule() : super(name: 'rule', description: 'empty rule');

  @override
  List<DiagnosticCode> get diagnosticCodes => const [];

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    // _log('registerNodeProcessors $registry $context');
  }
}
