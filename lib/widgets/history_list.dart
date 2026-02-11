import 'package:flutter/material.dart';
import 'package:movies/core/cache/history_helper.dart';

class HistoryListScreen extends StatefulWidget {
  const HistoryListScreen({super.key});

  @override
  State<HistoryListScreen> createState() => _HistoryListScreenState();
}

class _HistoryListScreenState extends State<HistoryListScreen> {
  late List<Map<String, String>> historyList;

  @override
  void initState() {
    super.initState();
    historyList = HistoryHelper.getHistory();
  }

  Future<void> _refreshList() async {
    setState(() {
      historyList = HistoryHelper.getHistory();
    });
  }

  Future<void> _removeItem(int index) async {
    historyList.removeAt(index);
    await HistoryHelper.updateHistory(historyList); // استخدم الدالة الجديدة
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFFFB33B)),
        title: const Text(
          "History List",
          style: TextStyle(
            color: Color(0xFFFFB33B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: historyList.isEmpty
          ? const Center(
        child: Text("No movies in History List", style: TextStyle(color: Colors.white)),
      )
          : RefreshIndicator(
        onRefresh: _refreshList,
        color: Colors.yellow,
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.55,
          ),
          itemCount: historyList.length,
          itemBuilder: (context, index) {
            final item = historyList[index];
            return Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item['imageUrl'] ?? item['image'] ?? "",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 50, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            item['title'] ?? "",
                            textAlign: TextAlign.start,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(Icons.delete, color: Color(0xFFFFB33B), size: 18),
                          onPressed: () async {
                            await _removeItem(index);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                // النجمة فوق الصورة والتقييم (rating)
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 12, color: Color(0xFFFFB33B)),
                        const SizedBox(width: 2),
                        Text(
                          item['rating'] ?? "0.0",
                          style: const TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
