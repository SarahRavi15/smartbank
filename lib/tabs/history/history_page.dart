import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final List<TransactionHistory> _transactions = [
    TransactionHistory(
      category: TransactionCategory.shopping,
      title: 'Amazon Purchase',
      description: 'Electronics & Books',
      amount: -245.99,
      date: DateTime.now().subtract(const Duration(days: 1)),
      isPending: false,
    ),
    TransactionHistory(
      category: TransactionCategory.food,
      title: 'Starbucks Coffee',
      description: 'Morning coffee',
      amount: -6.50,
      date: DateTime.now().subtract(const Duration(days: 2)),
      isPending: false,
    ),
    TransactionHistory(
      category: TransactionCategory.salary,
      title: 'Monthly Salary',
      description: 'Company Inc.',
      amount: 4500.00,
      date: DateTime.now().subtract(const Duration(days: 3)),
      isPending: false,
    ),
    TransactionHistory(
      category: TransactionCategory.transfer,
      title: 'Transfer to Alex',
      description: 'Mobile banking',
      amount: -250.00,
      date: DateTime.now().subtract(const Duration(days: 4)),
      isPending: true,
    ),
    TransactionHistory(
      category: TransactionCategory.entertainment,
      title: 'Netflix Subscription',
      description: 'Monthly payment',
      amount: -15.99,
      date: DateTime.now().subtract(const Duration(days: 5)),
      isPending: false,
    ),
    TransactionHistory(
      category: TransactionCategory.shopping,
      title: 'Apple Store',
      description: 'AirPods Pro',
      amount: -249.99,
      date: DateTime.now().subtract(const Duration(days: 6)),
      isPending: false,
    ),
    TransactionHistory(
      category: TransactionCategory.transport,
      title: 'Uber Ride',
      description: 'Airport transfer',
      amount: -38.50,
      date: DateTime.now().subtract(const Duration(days: 7)),
      isPending: false,
    ),
  ];

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Income', 'Expense', 'Pending'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        title: const Text(
          'Transaction History',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: _showFilterBottomSheet,
            icon: const Icon(Icons.filter_list),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Summary Cards
          _buildSummaryCards(),
          const SizedBox(height: 16),

          // Filter Chips
          _buildFilterChips(),
          const SizedBox(height: 16),

          // Transactions List
          Expanded(
            child: _buildTransactionsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryCard(
              title: 'Total Income',
              amount: 4850.00,
              color: const Color(0xFF34C759),
              icon: Icons.arrow_upward,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildSummaryCard(
              title: 'Total Expense',
              amount: 1250.50,
              color: const Color(0xFFFF3B30),
              icon: Icons.arrow_downward,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required double amount,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const Spacer(),
              Text(
                _selectedFilter == 'All' ? 'All time' : 'This month',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: _filters
            .map(
              (filter) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(filter),
                  selected: _selectedFilter == filter,
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = filter;
                    });
                  },
                  backgroundColor: Colors.white,
                  selectedColor: const Color(0xFF007AFF),
                  labelStyle: TextStyle(
                    color: _selectedFilter == filter ? Colors.white : Colors.black,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedFilter == filter
                          ? Colors.transparent
                          : Colors.grey[300]!,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildTransactionsList() {
    final filteredTransactions = _getFilteredTransactions();

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredTransactions.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final transaction = filteredTransactions[index];
        return _buildTransactionItem(transaction);
      },
    );
  }

  Widget _buildTransactionItem(TransactionHistory transaction) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getCategoryColor(transaction.category).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _getCategoryIcon(transaction.category),
              color: _getCategoryColor(transaction.category),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        transaction.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (transaction.isPending)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Pending',
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(transaction.date),
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            transaction.amount >= 0
                ? '+\$${transaction.amount.abs().toStringAsFixed(2)}'
                : '-\$${transaction.amount.abs().toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: transaction.amount >= 0
                  ? const Color(0xFF34C759)
                  : const Color(0xFFFF3B30),
            ),
          ),
        ],
      ),
    );
  }

  List<TransactionHistory> _getFilteredTransactions() {
    if (_selectedFilter == 'All') return _transactions;
    if (_selectedFilter == 'Income') {
      return _transactions.where((t) => t.amount > 0).toList();
    }
    if (_selectedFilter == 'Expense') {
      return _transactions.where((t) => t.amount < 0).toList();
    }
    if (_selectedFilter == 'Pending') {
      return _transactions.where((t) => t.isPending).toList();
    }
    return _transactions;
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Transactions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ..._filters.map(
                (filter) => ListTile(
                  title: Text(filter),
                  trailing: _selectedFilter == filter
                      ? const Icon(Icons.check, color: Color(0xFF007AFF))
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedFilter = filter;
                    });
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _selectedFilter = 'All';
                    });
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: Colors.grey[300]!),
                  ),
                  child: const Text('Reset Filters'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _getCategoryIcon(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.salary:
        return Icons.account_balance;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.transport:
        return Icons.directions_car;
      case TransactionCategory.transfer:
        return Icons.swap_horiz;
      default:
        return Icons.payment;
    }
  }

  Color _getCategoryColor(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.shopping:
        return const Color(0xFFFF6B6B);
      case TransactionCategory.food:
        return const Color(0xFF4ECDC4);
      case TransactionCategory.salary:
        return const Color(0xFF1A936F);
      case TransactionCategory.entertainment:
        return const Color(0xFFE63946);
      case TransactionCategory.transport:
        return const Color(0xFF457B9D);
      case TransactionCategory.transfer:
        return const Color(0xFF9B5DE5);
      default:
        return const Color(0xFF007AFF);
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class TransactionHistory {
  final TransactionCategory category;
  final String title;
  final String description;
  final double amount;
  final DateTime date;
  final bool isPending;

  TransactionHistory({
    required this.category,
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
    required this.isPending,
  });
}

enum TransactionCategory {
  shopping,
  food,
  salary,
  entertainment,
  transport,
  transfer,
}