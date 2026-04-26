import os
import re

files = [
    'product_details_toys.dart',
    'product_details_mobile.dart',
    'product_details_jewellery.dart',
    'product_details_furniture.dart',
    'product_details_footwear.dart',
    'product_details_fashion.dart',
    'product_details_electronics.dart',
    'product_details_beauty.dart'
]

for f_name in files:
    path = os.path.join('lib', f_name)
    if not os.path.exists(path): continue
    
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
        
    if "import 'cart_page.dart';" not in content:
        content = content.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'cart_page.dart';")
        
    # We want to replace the onPressed for the ADD TO CHART button
    # It looks like:
    # onPressed: () {},
    # style: ...
    # child: const Text(
    #   'ADD TO CHART',
    
    # We will use regex to find this block and replace onPressed
    # Because there are other buttons, we find the entire block
    
    pattern = re.compile(r'(ElevatedButton\(\s*)onPressed:\s*\(\)\s*\{\},(.*?child:\s*const\s*Text\(\s*\'ADD TO CHART\')', re.DOTALL)
    
    replacement = r'\1onPressed: () { \n        Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage()));\n      },\2'
    
    new_content = pattern.sub(replacement, content)
    
    # Also some files might have Text( instead of const Text( because flutter
    pattern2 = re.compile(r'(ElevatedButton\(\s*)onPressed:\s*\(\)\s*\{\},(.*?child:\s*Text\(\s*\'ADD TO CHART\')', re.DOTALL)
    new_content = pattern2.sub(replacement, new_content)
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(new_content)
        
    print(f"Updated {f_name}")
