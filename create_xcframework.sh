#!/bin/bash
set -e

PRODUCTS_DIR="Products"
OUTPUT_DIR="Products/XCFrameworks"

rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

# 从 Release-iphoneos 目录中找出所有 framework 名称
for fw in "$PRODUCTS_DIR/Release-iphoneos/"*.framework; do
    [ -d "$fw" ] || continue
    name=$(basename "$fw" .framework)
    echo "Creating $name.xcframework..."

    args=()
    for platform_dir in "$PRODUCTS_DIR"/Release-*; do
        [ -d "$platform_dir" ] || continue
        fw_path="$platform_dir/$name.framework"
        dsym_path="$platform_dir/$name.framework.dSYM"

        if [ -d "$fw_path" ]; then
            args+=(-framework "$fw_path")
            if [ -d "$dsym_path" ]; then
                args+=(-debug-symbols "$(cd "$dsym_path" && pwd)")
            fi
        fi
    done

    echo "xcodebuild -create-xcframework "${args[@]}" -output "$OUTPUT_DIR/$name.xcframework""
    xcodebuild -create-xcframework "${args[@]}" -output "$OUTPUT_DIR/$name.xcframework"
    echo "✅ $name.xcframework created in: $OUTPUT_DIR"
done

echo ""
echo "All xcframeworks are in $OUTPUT_DIR/"
