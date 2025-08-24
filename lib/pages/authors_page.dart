import 'package:book_quest/pages/author_details_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import '../models/author.dart';
import '../services/book_service.dart'; // Replace with your actual fetchAuthors function import

class AuthorPage extends StatefulWidget {
  @override
  _AuthorPageState createState() => _AuthorPageState();
}

class _AuthorPageState extends State<AuthorPage> {
  List<Author> _authors = [];
  List<Author> _filteredAuthors = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  int _currentPage = 44;
  TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchAuthors(); // Fetch authors when the page loads
    _searchController.addListener(_filterAuthors);

    // Add scroll listener for infinite scrolling
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!_isLoading && !_isLoadingMore) {
          _fetchMoreAuthors();
        }
      }
    });
  }

  Future<void> _fetchAuthors({int page = 44}) async {
    setState(() {
      _isLoading = true;
    });
    try {
      final authors = await fetchAuthors(page: page);
      setState(() {
        _authors.addAll(authors);
        _filteredAuthors = _authors;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // Handle the error appropriately
    }
  }

  Future<void> _fetchMoreAuthors() async {
    setState(() {
      _isLoadingMore = true;
    });
    _currentPage--;
    try {
      final authors = await fetchAuthors(page: _currentPage);
      setState(() {
        _authors.addAll(authors);
        _filteredAuthors = _authors;
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
      });
      // Handle the error appropriately
    }
  }

  void _filterAuthors() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredAuthors = _authors.where((author) {
        return author.name.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Authors',
            style: GoogleFonts.dosis(
              textStyle: TextStyle(
                fontSize: 18,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            )),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Iconsax.arrow_left),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Iconsax.more),
            ),
          ),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: Stack(
              children: [
                _buildAuthorList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: '  Search Authors...',
          prefixIcon: Padding(
            padding: const EdgeInsets.only(bottom: 3.0),
            child: Icon(Iconsax.search_normal_1),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.secondary,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 15.0),
        ),
      ),
    );
  }

  Widget _buildAuthorList() {
    return Stack(
      children: [
        // Main content: the GridView of authors
        GridView.builder(
          controller: _scrollController,
          padding: EdgeInsets.all(16.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
          ),
          itemCount: _filteredAuthors.length,
          itemBuilder: (context, index) {
            final author = _filteredAuthors[index];
            return _buildAuthorCard(author);
          },
        ),
        // Positioned widget to show loading indicator at the bottom
        if (_isLoading || _isLoadingMore)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: SizedBox(
                  height: 20, width: 20, child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }

  Widget _buildAuthorCard(Author author) {
    // Define the image URLs
    const String oldImageUrl =
        "https://mktbtypdf.com/wp-content/themes/mktbtypdf/img/person-rectangle.png";
    const String newImageUrl =
        "https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png";

    // Select the image URL based on the condition
    final String imageUrl =
        author.imageUrl == oldImageUrl ? newImageUrl : author.imageUrl;

    return GestureDetector(
      onTap: () {
        // Handle navigation to the author detail page
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => AuthorDetailsPage(
                  url: author.authorUrl,
                  name: author.name,
                )));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Stack to layer the border and the image
          Stack(
            alignment: Alignment.center,
            children: [
              // Circular border with padding
              Container(
                width: 85, // Size of the circular container
                height: 85,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      width: 1.5), // Border thickness
                  color: Colors.transparent, // Transparent background
                ),
              ),
              // Circular image with padding
              Container(
                width:
                    75, // Size of the circular image, reduced to fit inside border
                height: 75,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent, // Transparent background
                ),
                child: ClipOval(
                  child: FittedBox(
                    fit: BoxFit.cover, // Ensures the image covers the circle
                    child: Image.network(
                      imageUrl,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.0), // Space between image and name
          // Author name
          Text(
            maxLines: 2,
            author.name,
            style: GoogleFonts.almarai(
              textStyle: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
