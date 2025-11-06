# Homebrew Tap for TOSE Tools

This tap contains formulas for installing TOSE (Token-Optimized SQL Exchange) command-line tools.

## Installation

```bash
brew tap jeecabs/tose
brew install tose_converter
```

## Available Formulas

### tose_converter

CSV to TOSE format converter - a high-performance Rust CLI tool for LLM data pipelines.

**Features:**
- Token-efficient format (60-80% reduction vs JSON)
- RFC 4180 compliant CSV preservation
- Streaming architecture (handles gigabytes of data)
- Zero configuration required

**Usage:**
```bash
# Pipeline with PostgreSQL
psql -d my_db -c "\copy (SELECT sku, qty, price FROM order_items) TO STDOUT WITH (FORMAT CSV, HEADER FALSE)" \
| tose_converter orderItems sku qty price

# Simple conversion
echo -e "A1,2,9.99\nB2,1,14.50" | tose_converter orderItems sku qty price
```

**Output:**
```
orderItems[2]{sku,qty,price}:
A1,2,9.99
B2,1,14.50
```

## Documentation

- [TOSE Converter GitHub](https://github.com/Jeecabs/tose_converter)
- [TOSE Specification](https://github.com/Jeecabs/tose_converter/blob/master/TOSE_SPECIFICATION.md)

## Contributing

To add new formulas to this tap:

1. Fork this repository
2. Add your formula to the `Formula/` directory
3. Test locally: `brew install --build-from-source ./Formula/yourformula.rb`
4. Submit a pull request

## Support

For issues with formulas in this tap, please open an issue at:
https://github.com/Jeecabs/homebrew-tose/issues

For issues with tose_converter itself, please use:
https://github.com/Jeecabs/tose_converter/issues
