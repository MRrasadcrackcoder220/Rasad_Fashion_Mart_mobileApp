import 'dart:io';

void main() {
  final fileNames = [
    'product_details_toys.dart',
    'product_details_mobile.dart',
    'product_details_jewellery.dart',
    'product_details_furniture.dart',
    'product_details_footwear.dart',
    'product_details_fashion.dart',
    'product_details_electronics.dart',
    'product_details_beauty.dart'
  ];

  for (final name in fileNames) {
    final file = File('lib/\$name');
    if (!file.existsSync()) continue;
    
    var content = file.readAsStringSync();
    
    // add import if not exists
    if (!content.contains("import 'cart_page.dart';")) {
      content = content.replaceFirst(
        "import 'package:flutter/material.dart';", 
        "import 'package:flutter/material.dart';\nimport 'cart_page.dart';"
      );
    }

    final findRegex = RegExp(r"ElevatedButton\(\s*onPressed:\s*\(\)\s*\{\},\s*(style:\s*.*?)\s*child:\s*(const\s*)?Text\(\s*'ADD TO CHART'", dotAll: true);
    
    content = content.replaceAllMapped(findRegex, (match) {
      return '''ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const CartPage()),
                                );
                              },
                              \${match.group(1)}
                              child: \${match.group(2) ?? ''}Text(
                                'ADD TO CHART' ''';
    });

    file.writeAsStringSync(content);
    print('Updated \$name');
  }
}
