import 'package:flutter/material.dart';
import 'package:flutter/src/rendering/viewport_offset.dart';
import 'package:lubeplant/src/plugin/two_scroll.dart';

// Data model for table columns
class CTableColumn {
  final String key;
  final String title;
  final bool sortable;
  final double? width;
  final TextAlign alignment;
  final Widget Function(dynamic value, Map<String, dynamic> rowData)?
      cellBuilder;

  CTableColumn({
    required this.key,
    required this.title,
    this.sortable = true,
    this.width,
    this.alignment = TextAlign.left,
    this.cellBuilder,
  });
}

// Data model for table rows
class CTableRow {
  final Map<String, dynamic> data;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  CTableRow({
    required this.data,
    this.backgroundColor,
    this.onTap,
  });
}

// Sort direction enum
enum SortDirection { ascending, descending, none }

// Controller for managing table state
class ComprehensiveTableController extends ChangeNotifier {
  List<CTableRow> _originalData = [];
  List<CTableRow> _filteredData = [];
  List<CTableRow> _paginatedData = [];

  String? _sortColumn;
  SortDirection _sortDirection = SortDirection.none;

  int _currentPage = 0;
  int _itemsPerPage = 10;
  String _searchQuery = '';

  // Getters
  List<CTableRow> get originalData => _originalData;
  List<CTableRow> get filteredData => _filteredData;
  List<CTableRow> get paginatedData => _paginatedData;
  String? get sortColumn => _sortColumn;
  SortDirection get sortDirection => _sortDirection;
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  String get searchQuery => _searchQuery;
  int get totalItems => _filteredData.length;
  int get totalPages => (_filteredData.length / _itemsPerPage).ceil();

  // Set data
  void setData(List<CTableRow> data) {
    _originalData = List.from(data);
    _applyFiltersAndPagination();
  }

  // Add single row
  void addRow(CTableRow row) {
    _originalData.add(row);
    _applyFiltersAndPagination();
  }

  // Remove row by index
  void removeRow(int index) {
    if (index >= 0 && index < _originalData.length) {
      _originalData.removeAt(index);
      _applyFiltersAndPagination();
    }
  }

  // Update row by index
  void updateRow(int index, CTableRow row) {
    if (index >= 0 && index < _originalData.length) {
      _originalData[index] = row;
      _applyFiltersAndPagination();
    }
  }

  // Clear all data
  void clearData() {
    _originalData.clear();
    _applyFiltersAndPagination();
  }

  // Sort functionality
  void sort(String column, {SortDirection? direction}) {
    if (direction != null) {
      _sortDirection = direction;
    } else {
      if (_sortColumn == column) {
        _sortDirection = _sortDirection == SortDirection.ascending
            ? SortDirection.descending
            : SortDirection.ascending;
      } else {
        _sortDirection = SortDirection.ascending;
      }
    }
    _sortColumn = column;
    _applyFiltersAndPagination();
  }

  // Search functionality
  void search(String query) {
    _searchQuery = query.toLowerCase();
    _currentPage = 0;
    _applyFiltersAndPagination();
  }

  // Pagination
  void setItemsPerPage(int items) {
    _itemsPerPage = items;
    _currentPage = 0;
    _applyFiltersAndPagination();
  }

  void goToPage(int page) {
    if (page >= 0 && page < totalPages) {
      _currentPage = page;
      _applyFiltersAndPagination();
    }
  }

  void nextPage() {
    if (_currentPage < totalPages - 1) {
      _currentPage++;
      _applyFiltersAndPagination();
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      _applyFiltersAndPagination();
    }
  }

  void firstPage() {
    _currentPage = 0;
    _applyFiltersAndPagination();
  }

  void lastPage() {
    _currentPage = totalPages - 1;
    _applyFiltersAndPagination();
  }

  // Apply filters, sorting, and pagination
  void _applyFiltersAndPagination() {
    // Apply search filter
    _filteredData = _originalData.where((row) {
      if (_searchQuery.isEmpty) return true;
      return row.data.values.any(
          (value) => value.toString().toLowerCase().contains(_searchQuery));
    }).toList();

    // Apply sorting
    if (_sortColumn != null && _sortDirection != SortDirection.none) {
      _filteredData.sort((a, b) {
        dynamic aVal = a.data[_sortColumn];
        dynamic bVal = b.data[_sortColumn];

        if (aVal == null && bVal == null) return 0;
        if (aVal == null) return 1;
        if (bVal == null) return -1;

        int comparison;
        if (aVal is num && bVal is num) {
          comparison = aVal.compareTo(bVal);
        } else if (aVal is DateTime && bVal is DateTime) {
          comparison = aVal.compareTo(bVal);
        } else {
          comparison = aVal.toString().compareTo(bVal.toString());
        }

        return _sortDirection == SortDirection.ascending
            ? comparison
            : -comparison;
      });
    }

    // Apply pagination
    int startIndex = _currentPage * _itemsPerPage;
    int endIndex = (startIndex + _itemsPerPage).clamp(0, _filteredData.length);
    _paginatedData = _filteredData.sublist(startIndex, endIndex);

    notifyListeners();
  }

  // Get row data for onTap callback
  List<dynamic> getRowData(int index) {
    if (index >= 0 && index < _paginatedData.length) {
      return _paginatedData[index].data.values.toList();
    }
    return [];
  }

  // Get full row map for onTap callback
  Map<String, dynamic> getRowMap(int index) {
    if (index >= 0 && index < _paginatedData.length) {
      return Map.from(_paginatedData[index].data);
    }
    return {};
  }
}

// Main comprehensive table widget
class ComprehensiveDataTable extends StatefulWidget {
  final List<CTableColumn> columns;
  final ComprehensiveTableController controller;
  final Function(List<dynamic> rowData, Map<String, dynamic> rowMap)? onRowTap;
  final bool showSearch;
  final bool showPagination;
  final String searchHint;
  final Color? headerColor;
  final Color? alternateRowColor;
  final TextStyle? headerTextStyle;
  final TextStyle? cellTextStyle;
  final double? rowHeight;
  final EdgeInsets? cellPadding;
  final bool showBorders;
  final bool showVerticalBorders;
  final bool showHorizontalBorders;
  final Color? borderColor;
  final double borderWidth;
  final List<int> itemsPerPageOptions;
  final Widget? noDataWidget;
  final bool loading;
  final Widget? loadingWidget;

  const ComprehensiveDataTable({
    Key? key,
    required this.columns,
    required this.controller,
    this.onRowTap,
    this.showSearch = true,
    this.showPagination = true,
    this.searchHint = 'Search...',
    this.headerColor,
    this.alternateRowColor,
    this.headerTextStyle,
    this.cellTextStyle,
    this.rowHeight = 28.0,
    this.cellPadding = const EdgeInsets.all(4),
    this.showBorders = true,
    this.showVerticalBorders = true,
    this.showHorizontalBorders = true,
    this.borderColor,
    this.borderWidth = 1.0,
    this.itemsPerPageOptions = const [5, 10, 25, 50, 100],
    this.noDataWidget,
    this.loading = false,
    this.loadingWidget,
  }) : super(key: key);

  @override
  State<ComprehensiveDataTable> createState() => _ComprehensiveDataTableState();
}

class _ComprehensiveDataTableState extends State<ComprehensiveDataTable> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChange);
    _searchController.text = widget.controller.searchQuery;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChange);
    _searchController.dispose();
    super.dispose();
  }

  void _onControllerChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Search bar
        if (widget.showSearch) _buildSearchBar(theme),

        // Table
        Expanded(
          child: widget.loading
              ? _buildLoadingWidget()
              : widget.controller.paginatedData.isEmpty
                  ? _buildNoDataWidget()
                  : _buildTable(theme, colorScheme),
        ),

        // Pagination
        if (widget.showPagination) _buildPaginationBar(theme),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: widget.searchHint,
          isDense: true,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    widget.controller.search('');
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        onChanged: widget.controller.search,
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return widget.loadingWidget ??
        const Center(
          child: CircularProgressIndicator(),
        );
  }

  Widget _buildNoDataWidget() {
    return widget.noDataWidget ??
        const Center(
          child: Text(
            'No data available',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        );
  }

  Widget _buildTable(ThemeData theme, ColorScheme colorScheme) {
    final sc1 = ScrollController();
    final sc2 = ScrollController();
    return Scrollbar(
      trackVisibility: true,
      controller: sc2,
      thumbVisibility: true,
      child: Scrollbar(
        trackVisibility: true,
        thumbVisibility: true,
        controller: sc1,
        child: SingleChildTwoDimensionalScrollView(
          verticalController: sc2,
          horizontalController: sc1,
          child: DataTable(
            showCheckboxColumn: false,
            headingRowColor: widget.headerColor != null
                ? WidgetStateProperty.all(widget.headerColor!)
                : WidgetStateProperty.all(colorScheme.surfaceContainerHighest),
            headingTextStyle: widget.headerTextStyle ??
                theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            dataTextStyle: widget.cellTextStyle ?? theme.textTheme.bodyMedium,
            headingRowHeight: widget.rowHeight,
            dataRowHeight: widget.rowHeight,
            horizontalMargin: 0,
            columnSpacing: 0,
            showBottomBorder: widget.showHorizontalBorders,
            border: widget.showBorders
                ? TableBorder.all(
                    color: widget.borderColor ?? colorScheme.outline,
                    width: widget.borderWidth,
                  )
                : null,
            columns:
                widget.columns.map((column) => _buildDataColumn(column)).toList(),
            rows: widget.controller.paginatedData
                .asMap()
                .entries
                .map((entry) => _buildDataRow(entry.key, entry.value, colorScheme))
                .toList(),
          )
          
          
        ),
      ),
    );
  }

  DataColumn _buildDataColumn(CTableColumn column) {
    return DataColumn(
      label: Expanded(
        child: Container(
          width: column.width,
          padding: widget.cellPadding,
          child: Row(
            mainAxisAlignment: _getMainAxisAlignment(column.alignment),
            children: [
              Flexible(
                child: Text(
                  column.title,
                  textAlign: column.alignment,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (column.sortable) ...[
                const SizedBox(width: 4),
                _buildSortIcon(column.key),
              ],
            ],
          ),
        ),
      ),
      onSort: column.sortable
          ? (columnIndex, ascending) {
              widget.controller.sort(column.key);
            }
          : null,
    );
  }

  Widget _buildSortIcon(String columnKey) {
    if (widget.controller.sortColumn != columnKey) {
      return const Icon(Icons.unfold_more, size: 16, color: Colors.grey);
    }

    return Icon(
      widget.controller.sortDirection == SortDirection.ascending
          ? Icons.keyboard_arrow_up
          : Icons.keyboard_arrow_down,
      size: 16,
    );
  }

  DataRow _buildDataRow(
      int index, CTableRow tableRow, ColorScheme colorScheme) {
    return DataRow(
      color: tableRow.backgroundColor != null
          ? WidgetStateProperty.all(tableRow.backgroundColor!)
          : index.isEven && widget.alternateRowColor != null
              ? WidgetStateProperty.all(widget.alternateRowColor!)
              : null,
      onSelectChanged: widget.onRowTap != null || tableRow.onTap != null
          ? (_) {
              if (tableRow.onTap != null) {
                tableRow.onTap!();
              }
              if (widget.onRowTap != null) {
                widget.onRowTap!(
                  widget.controller.getRowData(index),
                  widget.controller.getRowMap(index),
                );
              }
            }
          : null,
      cells: widget.columns.map((column) {
        final value = tableRow.data[column.key];
        return DataCell(
          Container(
            width: column.width,
            padding: widget.cellPadding,
            child: column.cellBuilder != null
                ? column.cellBuilder!(value, tableRow.data)
                : _buildDefaultCell(value, column.alignment),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDefaultCell(dynamic value, TextAlign alignment) {
    return Align(
      alignment: _getAlignment(alignment),
      child: Text(
        value?.toString() ?? '',
        textAlign: alignment,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildPaginationBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: widget.borderColor ?? theme.dividerColor,
            width: widget.borderWidth,
          ),
        ),
      ),
      child: Row(
        children: [
          // Items per page selector
          Text('Rows per page: '),
          DropdownButton<int>(
            value: widget.controller.itemsPerPage,
            items: widget.itemsPerPageOptions.map((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Text(value.toString()),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                widget.controller.setItemsPerPage(value);
              }
            },
          ),

          const Spacer(),

          // Page info
          Text(
            '${widget.controller.currentPage * widget.controller.itemsPerPage + 1}-'
            '${((widget.controller.currentPage + 1) * widget.controller.itemsPerPage).clamp(0, widget.controller.totalItems)} '
            'of ${widget.controller.totalItems}',
          ),

          const SizedBox(width: 16),

          // Navigation buttons
          IconButton(
            onPressed: widget.controller.currentPage > 0
                ? widget.controller.firstPage
                : null,
            icon: const Icon(Icons.first_page),
            tooltip: 'First page',
          ),
          IconButton(
            onPressed: widget.controller.currentPage > 0
                ? widget.controller.previousPage
                : null,
            icon: const Icon(Icons.chevron_left),
            tooltip: 'Previous page',
          ),
          IconButton(
            onPressed:
                widget.controller.currentPage < widget.controller.totalPages - 1
                    ? widget.controller.nextPage
                    : null,
            icon: const Icon(Icons.chevron_right),
            tooltip: 'Next page',
          ),
          IconButton(
            onPressed:
                widget.controller.currentPage < widget.controller.totalPages - 1
                    ? widget.controller.lastPage
                    : null,
            icon: const Icon(Icons.last_page),
            tooltip: 'Last page',
          ),
        ],
      ),
    );
  }

  MainAxisAlignment _getMainAxisAlignment(TextAlign alignment) {
    switch (alignment) {
      case TextAlign.left:
      case TextAlign.start:
        return MainAxisAlignment.start;
      case TextAlign.right:
      case TextAlign.end:
        return MainAxisAlignment.end;
      case TextAlign.center:
        return MainAxisAlignment.center;
      default:
        return MainAxisAlignment.start;
    }
  }

  Alignment _getAlignment(TextAlign alignment) {
    switch (alignment) {
      case TextAlign.left:
      case TextAlign.start:
        return Alignment.centerLeft;
      case TextAlign.right:
      case TextAlign.end:
        return Alignment.centerRight;
      case TextAlign.center:
        return Alignment.center;
      default:
        return Alignment.centerLeft;
    }
  }
}

class TableScrollView extends TwoDimensionalScrollView {
  const TableScrollView(
      {required this.child, super.key, required super.delegate});
  final Widget child;

  @override
  Widget buildViewport(BuildContext context, ViewportOffset verticalOffset,
      ViewportOffset horizontalOffset) {
    return child;
  }
}

// Example usage widget
class TableExample extends StatefulWidget {
  @override
  State<TableExample> createState() => _TableExampleState();
}

class _TableExampleState extends State<TableExample> {
  late ComprehensiveTableController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ComprehensiveTableController();
    _loadSampleData();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _loadSampleData() {
    final sampleData = List.generate(100, (index) {
      return CTableRow(
        data: {
          'id': index + 1,
          'name': 'User ${index + 1}',
          'email': 'user${index + 1}@example.com',
          'age': 20 + (index % 50),
          'status': index % 2 == 0 ? 'Active' : 'Inactive',
          'joinDate': DateTime.now().subtract(Duration(days: index * 10)),
          'avatar': 'https://ui-avatars.com/api/?name=User+${index + 1}',
        },
        backgroundColor: index % 10 == 0 ? Colors.yellow.shade50 : null,
      );
    });

    _controller.setData(sampleData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comprehensive Data Table Example'),
      ),
      body: ComprehensiveDataTable(
        columns: [
          CTableColumn(key: 'id', title: 'ID', width: 80),
          CTableColumn(
            key: 'avatar',
            title: 'Avatar',
            sortable: false,
            width: 80,
            alignment: TextAlign.center,
            cellBuilder: (value, rowData) {
              return CircleAvatar(
                backgroundImage: NetworkImage(value.toString()),
                radius: 20,
              );
            },
          ),
          CTableColumn(key: 'name', title: 'Name'),
          CTableColumn(key: 'email', title: 'Email'),
          CTableColumn(
              key: 'age', title: 'Age', width: 80, alignment: TextAlign.center),
          CTableColumn(
            key: 'status',
            title: 'Status',
            width: 120,
            alignment: TextAlign.center,
            cellBuilder: (value, rowData) {
              final isActive = value == 'Active';
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive ? Colors.green.shade100 : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  value.toString(),
                  style: TextStyle(
                    color:
                        isActive ? Colors.green.shade800 : Colors.red.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
          CTableColumn(
            key: 'joinDate',
            title: 'Join Date',
            width: 120,
            cellBuilder: (value, rowData) {
              final date = value as DateTime;
              return Text('${date.day}/${date.month}/${date.year}');
            },
          ),
          CTableColumn(
            key: 'actions',
            title: 'Actions',
            sortable: false,
            width: 120,
            alignment: TextAlign.center,
            cellBuilder: (value, rowData) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Edit ${rowData['name']}')),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Delete ${rowData['name']}')),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
        controller: _controller,
        onRowTap: (rowData, rowMap) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Row Tapped'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Row Data: ${rowData.toString()}'),
                  const SizedBox(height: 8),
                  Text('Name: ${rowMap['name']}'),
                  Text('Email: ${rowMap['email']}'),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        },
        alternateRowColor: Colors.grey.shade50,
        itemsPerPageOptions: const [5, 10, 25, 50],
      ),
    );
  }
}
