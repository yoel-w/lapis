import 'package:highlight/highlight_core.dart';
import 'package:highlight/languages/bash.dart' as lang_bash;
import 'package:highlight/languages/cpp.dart' as lang_cpp;
import 'package:highlight/languages/cs.dart' as lang_cs;
import 'package:highlight/languages/css.dart' as lang_css;
import 'package:highlight/languages/dart.dart' as lang_dart;
import 'package:highlight/languages/go.dart' as lang_go;
import 'package:highlight/languages/java.dart' as lang_java;
import 'package:highlight/languages/javascript.dart' as lang_javascript;
import 'package:highlight/languages/json.dart' as lang_json;
import 'package:highlight/languages/kotlin.dart' as lang_kotlin;
import 'package:highlight/languages/php.dart' as lang_php;
import 'package:highlight/languages/plaintext.dart' as lang_plaintext;
import 'package:highlight/languages/python.dart' as lang_python;
import 'package:highlight/languages/ruby.dart' as lang_ruby;
import 'package:highlight/languages/rust.dart' as lang_rust;
import 'package:highlight/languages/sql.dart' as lang_sql;
import 'package:highlight/languages/swift.dart' as lang_swift;
import 'package:highlight/languages/typescript.dart' as lang_typescript;
import 'package:highlight/languages/xml.dart' as lang_xml;
import 'package:highlight/languages/yaml.dart' as lang_yaml;

class CodeLanguage {
  const CodeLanguage(this.id, this.label, this.mode);

  final String id;
  final String label;
  final Mode mode;
}

final codeLanguages = <CodeLanguage>[
  CodeLanguage('plaintext', 'Plain Text', lang_plaintext.plaintext),
  CodeLanguage('dart', 'Dart', lang_dart.dart),
  CodeLanguage('python', 'Python', lang_python.python),
  CodeLanguage('javascript', 'JavaScript', lang_javascript.javascript),
  CodeLanguage('typescript', 'TypeScript', lang_typescript.typescript),
  CodeLanguage('java', 'Java', lang_java.java),
  CodeLanguage('kotlin', 'Kotlin', lang_kotlin.kotlin),
  CodeLanguage('swift', 'Swift', lang_swift.swift),
  CodeLanguage('cpp', 'C / C++', lang_cpp.cpp),
  CodeLanguage('cs', 'C#', lang_cs.cs),
  CodeLanguage('go', 'Go', lang_go.go),
  CodeLanguage('rust', 'Rust', lang_rust.rust),
  CodeLanguage('ruby', 'Ruby', lang_ruby.ruby),
  CodeLanguage('php', 'PHP', lang_php.php),
  CodeLanguage('html', 'HTML', lang_xml.xml),
  CodeLanguage('css', 'CSS', lang_css.css),
  CodeLanguage('json', 'JSON', lang_json.json),
  CodeLanguage('yaml', 'YAML', lang_yaml.yaml),
  CodeLanguage('sql', 'SQL', lang_sql.sql),
  CodeLanguage('bash', 'Bash', lang_bash.bash),
];

CodeLanguage codeLanguageById(String id) {
  return codeLanguages.firstWhere(
    (language) => language.id == id,
    orElse: () => codeLanguages.first,
  );
}
