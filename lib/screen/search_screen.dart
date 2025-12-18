import 'package:flutter/material.dart';
import 'package:flutter_lamlai/api/api.dart';
import 'package:flutter_lamlai/model/product.dart';
import 'package:flutter_lamlai/screen/product_detail.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Product> allProducts = [];
  List<Product> results = [];
  List<String> searchHistory = [];
  bool isLoading = false;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() => isLoading = true);
    allProducts = await productAPI.getAllProducts();
    setState(() => isLoading = false);
  }

  void searchProducts(String keyword) {
    if (keyword.isEmpty) {
      setState(() => results = []);
      return;
    }

    final query = keyword.toLowerCase();

    final filtered = allProducts.where((p) {
      return p.title.toLowerCase().contains(query) ||
          p.category.toLowerCase().contains(query);
    }).toList();

    setState(() => results = filtered);
  }

  void saveToHistory(String keyword) {
    if (keyword.isEmpty) return;

    searchHistory.remove(keyword);
    searchHistory.insert(0, keyword);

    if (searchHistory.length > 10) {
      searchHistory.removeLast();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Tìm kiếm',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Ô tìm kiếm
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              onChanged: searchProducts,
              onSubmitted: (value) {
                saveToHistory(value);
              },
              decoration: InputDecoration(
                hintText: 'Tìm kiếm theo tên hoặc thể loại...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    searchProducts('');
                    setState(() {});
                  },
                ),
              ),
            ),
          ),

          // Loading
          if (isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: CircularProgressIndicator(),
              ),
            ),

          if (!isLoading && searchController.text.isEmpty)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const Text(
                    "Gợi ý tìm kiếm",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: [
                      suggestionChip("electronics"),
                      suggestionChip("jewelery"),
                      suggestionChip("men"),
                      suggestionChip("women"),
                    ],
                  ),
                  const SizedBox(height: 20),

                  if (searchHistory.isNotEmpty) ...[
                    const Text(
                      "Lịch sử tìm kiếm",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...searchHistory.map(
                      (h) => ListTile(
                        leading: const Icon(Icons.history),
                        title: Text(h),
                        onTap: () {
                          searchController.text = h;
                          searchProducts(h);
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),

          if (searchController.text.isNotEmpty)
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        "Không có sản phẩm nào",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final p = results[index];
                        return ListTile(
                          leading: Image.network(
                            p.image,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                          title: Text(p.title),
                          subtitle: Text(p.category),
                          onTap: () {
                            saveToHistory(searchController.text);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(product: p),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
        ],
      ),
    );
  }

  Widget suggestionChip(String text) {
    return GestureDetector(
      onTap: () {
        searchController.text = text;
        searchProducts(text);
        saveToHistory(text);
        setState(() {});
      },
      child: Chip(backgroundColor: Colors.grey.shade200, label: Text(text)),
    );
  }
}
