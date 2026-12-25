import 'package:flutter/material.dart';

/// Loads a list and shows the loading, error, empty or content state.
class AsyncListView<T> extends StatefulWidget {
  const AsyncListView({
    super.key,
    required this.load,
    required this.errorMessage,
    required this.emptyMessage,
    required this.builder,
  });

  final Future<List<T>> Function() load;
  final String errorMessage;
  final String emptyMessage;
  final Widget Function(List<T> items) builder;

  @override
  State<AsyncListView<T>> createState() => _AsyncListViewState<T>();
}

class _AsyncListViewState<T> extends State<AsyncListView<T>> {
  late Future<List<T>> _items = widget.load();

  void _reload() {
    setState(() {
      _items = widget.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<T>>(
      future: _items,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return _LoadError(message: widget.errorMessage, onRetry: _reload);
        }

        final items = snapshot.requireData;
        if (items.isEmpty) {
          return Center(child: Text(widget.emptyMessage));
        }
        return widget.builder(items);
      },
    );
  }
}

/// Message and retry button shown when an API call fails.
class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 8),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
