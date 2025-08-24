import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/author.dart'; // Import the Author model
import '../models/serie.dart';
import '../services/book_service.dart';
import 'book_details_page.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController _searchController = TextEditingController();
  List<dynamic> _searchResults = []; // Use dynamic type for mixed results
  String _selectedFilter = 'All'; // Default filter option

  Future<void> _performSearch(String query) async {
    try {
      List<dynamic> results = await searchBooks(query); // Fetch mixed results
      setState(() {
        if (_selectedFilter == 'All') {
          _searchResults = results; // Display all results
        } else if (_selectedFilter == 'Books') {
          _searchResults = results.where((item) => item is Book).toList();
        } else if (_selectedFilter == 'Authors') {
          _searchResults = results.where((item) => item is Author).toList();
        } else if (_selectedFilter == 'Series') {
          _searchResults = results.where((item) => item is Serie).toList();
        }
      });
    } catch (e) {
      print('Error searching books: $e');
      // Handle error or show error message to user
    }
  }

  Widget _buildResultItem(dynamic result) {
    if (result is Book) {
      // Display UI for book
      return ListTile(
        title: Text(result.title),
        subtitle: Text(result.author),
        leading: result.imageUrl.isNotEmpty
            ? Image.network(result.imageUrl)
            : Icon(Icons.image_not_supported),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookDetailsPage(
                url: result.url,
                title: result.title,
                author: result.author,
              ),
            ),
          );
        },
      );
    } else if (result is Author) {
      // Display UI for author
      return ListTile(
        title: Text(result.name),
        leading: result.imageUrl.isNotEmpty
            ? Image.network(result.imageUrl)
            : Icon(Icons.person),
        onTap: () {
          // Handle author details on tap
          print('Selected author: ${result.name}');
        },
      );
    } else if (result is Serie) {
      // Display UI for series
      return ListTile(
        title: Text(result.name),
        leading: result.imageUrl.isNotEmpty
            ? Image.network(result.imageUrl)
            : Icon(Icons.image_not_supported),
        onTap: () {
          // Handle series details on tap
          print('Selected series: ${result.name}');
        },
      );
    } else {
      return SizedBox.shrink(); // Return empty widget if type not matched
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text('Search'),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.filter_list),
            onSelected: (String value) {
              setState(() {
                _selectedFilter = value;
                String query = _searchController.text.trim();
                if (query.isNotEmpty) {
                  _performSearch(query); // Perform search again with filter
                }
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'All',
                child: Text('All'),
              ),
              const PopupMenuItem<String>(
                value: 'Books',
                child: Text('Books'),
              ),
              const PopupMenuItem<String>(
                value: 'Authors',
                child: Text('Authors'),
              ),
              const PopupMenuItem<String>(
                value: 'Series',
                child: Text('Series'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search Book',
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    String query = _searchController.text.trim();
                    if (query.isNotEmpty) {
                      _performSearch(query);
                    }
                  },
                ),
              ),
              onSubmitted: (value) {
                String query = value.trim();
                if (query.isNotEmpty) {
                  _performSearch(query);
                }
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                dynamic result = _searchResults[index];
                return _buildResultItem(result);
              },
            ),
          ),
        ],
      ),
    );
  }
}
