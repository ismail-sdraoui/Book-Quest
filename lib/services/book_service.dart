import 'package:http/http.dart' as http;
import 'package:html/parser.dart' show parse;
import '../models/author.dart';
import '../models/book.dart';
import '../models/serie.dart'; // Ensure this path matches your project structure

// Function to fetch book information from a specific page
Future<List<Book>> fetchBasicBookInfo({int page = 1}) async {
  // Build the URL based on the page number
  final url = page == 1
      ? "https://mktbtypdf.com/library/"
      : "https://mktbtypdf.com/library/page/$page/";

  final response = await http.get(Uri.parse(url));
  final document = parse(response.body);

  // Select the books from the parsed HTML
  final books = document
      .querySelectorAll('div.library-book.col-6.col-sm-4.col-md-3.text-center');

  List<Book> basicBooks = [];

  for (var book in books) {
    final bookTitle = book.querySelector('div.book-title')?.text.trim() ?? '';
    final bookUrl = book.querySelector('a')?.attributes['href'] ?? '';
    final bookAuthor =
        book.querySelector('div.book-author.mt-1')?.text.trim() ?? '';

    // Extract the image URL from the style attribute
    final bookImgDiv = book.querySelector('div.book-img.position-relative');
    final styleAttr = bookImgDiv?.attributes['style'] ?? '';
    final start = styleAttr.indexOf('url(') + 4;
    final end = styleAttr.indexOf(')', start);
    final bookImgUrl = start != -1 && end != -1
        ? styleAttr.substring(start, end)
        : 'No image found';

    basicBooks.add(Book(
      title: bookTitle,
      url: bookUrl,
      imageUrl: bookImgUrl,
      author: bookAuthor,
      genre: '', // Empty value for genre
      pages: '', // Empty value for pages
      size: '', // Empty value for size
      summary: '', // Empty value for summary
      pdfLink: '', // Empty value for pdfLink
      publishDate: '',
    ));
  }

  return basicBooks;
}

Future<Book> fetchDetailedBookInfo(String bookUrl) async {
  final response = await http.get(Uri.parse(bookUrl));
  final document = parse(response.body);

// Extract the book image URL
  final bookImgElement = document.querySelector('img.mx-auto.d-block.w-50');
  final bookImgUrl = bookImgElement?.attributes['src'] ?? 'No image found';

// Safely extract the other details
  final bookPages = document.querySelector('div.book-pages')?.text.trim() ??
      'No page info available';
  final bookGenre = document.querySelector('div.book-cat')?.text.trim() ??
      'No genre available';
// Extract and check the author URL
  final bookAuthorElement = document.querySelector('div.book-author a[href]');
  final bookAuthorUrl =
      bookAuthorElement != null ? bookAuthorElement.attributes['href'] : '';

// Handle publication date and original name
  final publicationDateDivs =
      document.querySelectorAll('div.book-publication-date');
  final bookPublishDate = publicationDateDivs.isNotEmpty
      ? publicationDateDivs[0].text.trim()
      : 'No publication date available';

// Extract only the numeric part from the publish date and pages
  final numericPublishDate = RegExp(r'\d+').stringMatch(bookPublishDate) ?? '';
  final numericPages = RegExp(r'\d+').stringMatch(bookPages) ?? '';
// Safely extract the summary
  String bookSummary =
      document.querySelector('section.book-desc.mb-5.mt-4')?.text.trim() ??
          'No summary available';
  if (bookSummary.contains('\n')) {
    bookSummary = bookSummary.substring(bookSummary.indexOf('\n') + 1).trim();
  }
// Extract download links
  final downloadLinksDiv = document.querySelector('div.book-links');

  final downloadLinks = downloadLinksDiv?.querySelector('a[href]');
  final pdfLink = downloadLinks?.attributes['href'] ?? '';

  print(pdfLink);
// Return the populated Book object
  return Book(
    title:
        '', // You should have the title from the basic info or pass it as an argument
    url: bookUrl,
    imageUrl: bookImgUrl,
    author:
        '', // You should have the author from the basic info or pass it as an argument
    genre: bookGenre,
    pages: numericPages, // If available, extract and populate
    size: bookPages,
    summary: bookSummary,
    pdfLink: pdfLink,
    publishDate: numericPublishDate,
    authorUrl: bookAuthorUrl,
  );
}

Future<List<Author>> fetchAuthors({int page = 1}) async {
  final url = page == 1
      ? 'https://mktbtypdf.com/authors/'
      : 'https://mktbtypdf.com/authors/page/$page/';
  print('Fetching authors from URL: $url'); // Print the URL being fetched
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    print('Response received successfully');
    final document = parse(response.body);

    // Debug: Print the entire HTML document (optional, can be verbose)
    print('Document parsed successfully: ${document.outerHtml}');

    // Adjust selector to match the HTML structure
    final authorCards = document.querySelectorAll('div.author.p-2.h-100');
    print('Found ${authorCards.length} author cards');

    return authorCards.map((authorCard) {
      final authorLinks = authorCard.querySelectorAll('a');
      final authorLink =
          authorLinks.isNotEmpty ? authorLinks[0].attributes['href'] ?? '' : '';
      final authorName =
          authorLinks.length > 1 ? authorLinks[1].text.trim() : '';
      final imgUrl = authorCard.querySelector('img')?.attributes['src'] ?? '';

      // Debug: Print the extracted author details
      print('Author Name: $authorName');
      print('Author Link: $authorLink');
      print('Image URL: $imgUrl');

      return Author(
        name: authorName,
        popularBooks: [],
        imageUrl: imgUrl,
        authorUrl: authorLink,
        biography: '',
      );
    }).toList();
  } else {
    print('Failed to load authors, status code: ${response.statusCode}');
    throw Exception('Failed to load authors');
  }
}

Future<Author> fetchAuthorDetails(String url) async {
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final document = parse(response.body);

    // Extract the section containing author meta information
    final authorDesc = document.querySelector('section.author-meta');

    if (authorDesc != null) {
      // Extract the image URL from the img tag
      final imgElement = authorDesc.querySelector('img');
      final authorImg =
          imgElement?.attributes['src'] ?? ''; // Safely get the src attribute

      // Extract the biography (text content) and remove excessive whitespace
      final biography = authorDesc.text.trim();

      // Create and return an Author object with the extracted details
      return Author(
        name: '', // Adjust this if you have a way to extract the author's name
        imageUrl: authorImg,
        biography: biography,
        popularBooks: [], // Populate this as needed
        authorUrl: url, // Assuming the URL provided is the author's URL
      );
    } else {
      throw Exception('Failed to find author details section.');
    }
  } else {
    print('Failed to load author details, status code: ${response.statusCode}');
    throw Exception('Failed to load author details');
  }
}

Future<List<dynamic>> searchBooks(String query) async {
  final encodedQuery = Uri.encodeQueryComponent(query);
  final searchUrl = 'https://mktbtypdf.com/?s=$encodedQuery';

  final response = await http.get(Uri.parse(searchUrl));
  if (response.statusCode == 200) {
    final document = parse(response.body);

    List<dynamic> searchResults = [];

    // Check if the results are books
    final books = document.querySelectorAll(
        'div.library-book.col-6.col-sm-4.col-md-3.text-center');
    if (books.isNotEmpty) {
      for (var book in books) {
        final bookTitle =
            book.querySelector('div.book-title')?.text.trim() ?? '';
        final bookUrl = book.querySelector('a')?.attributes['href'] ?? '';
        final bookAuthor =
            book.querySelector('div.book-author.mt-1')?.text.trim() ?? '';
        final bookImgDiv = book.querySelector('div.book-img.position-relative');
        final styleAttr = bookImgDiv?.attributes['style'] ?? '';
        final start = styleAttr.indexOf('url(') + 4;
        final end = styleAttr.indexOf(')', start);
        final bookImgUrl = start != -1 && end != -1
            ? styleAttr.substring(start, end)
            : 'No image found';

        searchResults.add(Book(
          title: bookTitle,
          url: bookUrl,
          imageUrl: bookImgUrl,
          author: bookAuthor,
          genre: '',
          pages: '',
          size: '',
          summary: '',
          pdfLink: '',
          publishDate: '',
        ));
      }
    }

    // Check if the results are authors
    final authors = document.querySelectorAll('div.author.p-2.h-100');
    if (authors.isNotEmpty) {
      for (var authorCard in authors) {
        final authorLinks = authorCard.querySelectorAll('a');
        final authorLink = authorLinks.isNotEmpty
            ? authorLinks[0].attributes['href'] ?? ''
            : '';
        final authorName =
            authorLinks.length > 1 ? authorLinks[1].text.trim() : '';
        final imgUrl = authorCard.querySelector('img')?.attributes['src'] ?? '';

        searchResults.add(Author(
          name: authorName,
          imageUrl: imgUrl,
          authorUrl: authorLink,
          biography: '',
          popularBooks: [],
        ));
      }
    }

    // Check if the results are series
    final series = document.querySelectorAll('div.single_series.p-2.h-100');
    if (series.isNotEmpty) {
      for (var seriesCard in series) {
        final seriesLinks = seriesCard.querySelectorAll('a');
        final seriesLink = seriesLinks.isNotEmpty
            ? seriesLinks[0].attributes['href'] ?? ''
            : '';
        final seriesName =
            seriesLinks.length > 1 ? seriesLinks[1].text.trim() : '';
        final imgUrl = seriesCard.querySelector('img')?.attributes['src'] ?? '';

        searchResults.add(Serie(
          name: seriesName,
          imageUrl: imgUrl,
          seriesUrl: seriesLink,
          description: '',
        ));
      }
    }

    return searchResults;
  } else {
    throw Exception('Failed to fetch search results');
  }
}
