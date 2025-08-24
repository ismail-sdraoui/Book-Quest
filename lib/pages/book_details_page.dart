import 'dart:ui';

import 'package:book_quest/pages/book_reader.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import '../models/book.dart';
import '../services/book_service.dart';
import 'author_details_page.dart';

class BookDetailsPage extends StatefulWidget {
  final String? url;
  final String title;
  final String author;

  const BookDetailsPage({
    super.key,
    this.url,
    required this.title,
    required this.author,
  });

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  late Future<Book> bookDetails;

  @override
  void initState() {
    super.initState();
    bookDetails = fetchDetailedBookInfo(widget.url!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        title: Text('Book Detail',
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
            padding: const EdgeInsets.only(left: 10),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Iconsax.message_text_1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Iconsax.heart),
            ),
          ),
        ],
      ),
      body: FutureBuilder<Book>(
        future: bookDetails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final book = snapshot.data!;
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      children: [
                        // Row to align book cover with text
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left side with title and author
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    right: 10.0), // Adjust padding to the right
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      widget.title,
                                      style: GoogleFonts.almarai(
                                        textStyle: TextStyle(
                                          fontSize: 18,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .inversePrimary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 8),
                                    GestureDetector(
                                      onTap: () {
                                        if (book.authorUrl != null &&
                                            (book.authorUrl!
                                                    .startsWith('http') ||
                                                book.authorUrl!
                                                    .startsWith('https'))) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AuthorDetailsPage(
                                                url: book.authorUrl!,
                                                name: book.author,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'الكاتب: ',
                                              style: GoogleFonts.almarai(
                                                textStyle: TextStyle(
                                                  fontSize: 15,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .tertiary,
                                                ),
                                              ),
                                            ),
                                            TextSpan(
                                              text: widget.author,
                                              style: GoogleFonts.almarai(
                                                textStyle: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  color: (book.authorUrl !=
                                                              null &&
                                                          (book.authorUrl!
                                                                  .startsWith(
                                                                      'http') ||
                                                              book.authorUrl!
                                                                  .startsWith(
                                                                      'https')))
                                                      ? Colors.blue
                                                      : Theme.of(context)
                                                          .colorScheme
                                                          .tertiary,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${book.genre}',
                                          style: GoogleFonts.almarai(
                                            textStyle: TextStyle(
                                              fontSize: 14,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .tertiary,
                                            ),
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.right,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Right side with the book cover
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: BackdropFilter(
                                        filter: ImageFilter.blur(
                                            sigmaX: 5, sigmaY: 5),
                                        child: Dialog(
                                          backgroundColor: Colors.transparent,
                                          insetPadding: EdgeInsets.all(0),
                                          child: Center(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              child: Image.network(
                                                book.imageUrl,
                                                fit: BoxFit.cover,
                                                width: 200.0,
                                                height: 300.0,
                                                loadingBuilder:
                                                    (context, child, progress) {
                                                  if (progress == null) {
                                                    return child;
                                                  } else {
                                                    return Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                        color: Theme.of(context)
                                                            .colorScheme
                                                            .secondary,
                                                      ),
                                                    );
                                                  }
                                                },
                                                errorBuilder: (context, error,
                                                    stackTrace) {
                                                  return Icon(
                                                    Icons.error,
                                                    color: Colors.red,
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: SizedBox(
                                width: 120, // Fixed width for the book cover
                                child: AspectRatio(
                                  aspectRatio: 2 / 3, // Example aspect ratio
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.network(
                                      book.imageUrl,
                                      fit: BoxFit.cover,
                                      width: 120.0,
                                      height: 180.0,
                                      loadingBuilder:
                                          (context, child, progress) {
                                        if (progress == null) {
                                          return child;
                                        } else {
                                          return Center(
                                            child: CircularProgressIndicator(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                            ),
                                          );
                                        }
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Icon(
                                          Icons.error,
                                          color: Colors.red,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Add space between cover and the summary section
                        SizedBox(height: 30),

                        // Date, Pages, Likes Row
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Date',
                                    style: GoogleFonts.almarai(
                                      textStyle: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .inversePrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    book.publishDate, // Example value for Date
                                    style: GoogleFonts.almarai(
                                      textStyle: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 30,
                              width: 1,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Pages',
                                    style: GoogleFonts.almarai(
                                      textStyle: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .inversePrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    book.pages,
                                    style: GoogleFonts.almarai(
                                      textStyle: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 30,
                              width: 1,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 12.0),
                                    child: Text(
                                      'Likes',
                                      style: GoogleFonts.almarai(
                                        textStyle: TextStyle(
                                          fontSize: 14,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .inversePrimary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 25.0),
                                    child: Text(
                                      '500', // Example value for Likes
                                      style: GoogleFonts.almarai(
                                        textStyle: TextStyle(
                                          fontSize: 14,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .tertiary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(
                            height:
                                20), // Space between the Date/Pages/Likes and the summary

                        // Summary section with Read More functionality
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Summary',
                            style: GoogleFonts.almarai(
                              textStyle: TextStyle(
                                fontSize: 20,
                                color: Theme.of(context)
                                    .colorScheme
                                    .inversePrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        ReadMoreText(
                          book.summary.isNotEmpty
                              ? book.summary
                              : 'No summary available',
                          trimLines: 8,
                          colorClickableText:
                              Theme.of(context).colorScheme.inversePrimary,
                          trimMode: TrimMode.Line,
                          trimCollapsedText: 'Read More',
                          trimExpandedText: '...Show Less',
                          style: GoogleFonts.almarai(
                            textStyle: TextStyle(
                              fontSize: 16,
                              color: Theme.of(context).colorScheme.tertiary,
                              height: 1.5,
                            ),
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                ),
                // Fixed Bottom Buttons inside FutureBuilder
                Container(
                  height: 90,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height:
                              60, // Adjust the height to make the button taller
                          child: OutlinedButton(
                            onPressed: () {
                              // Navigate to BookReader with the book's URL
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => BookReader(
                                      pdfUrl: book.pdfLink,
                                      title: widget.title,
                                      author: widget.author)));
                            },
                            child: Text(
                              'Read Book',
                              style: GoogleFonts.dosis(
                                textStyle: TextStyle(
                                  fontSize: 17,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .inversePrimary,
                                ),
                              ),
                            ),
                            style: ButtonStyle(
                              side: MaterialStateProperty.all<BorderSide>(
                                BorderSide(
                                  color: Colors.white, // White border
                                  width: 1, // Border width
                                ),
                              ),
                              backgroundColor: MaterialStateProperty.all<Color>(
                                Theme.of(context).colorScheme.primary,
                              ),
                              elevation: MaterialStateProperty.all<double>(
                                  0), // Remove shadow
                              padding: MaterialStateProperty.all<EdgeInsets>(
                                EdgeInsets.symmetric(
                                    horizontal:
                                        16), // Add padding to keep button width consistent
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: SizedBox(
                          height:
                              60, // Adjust the height to make the button taller
                          child: ElevatedButton(
                            onPressed: () {
                              // Add your download action here
                            },
                            child: Text(
                              'Download',
                              style: GoogleFonts.dosis(
                                textStyle: TextStyle(
                                    fontSize: 18,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all<Color>(
                                Theme.of(context).colorScheme.inversePrimary,
                              ),
                              elevation: MaterialStateProperty.all<double>(
                                  0), // Remove shadow
                              padding: MaterialStateProperty.all<EdgeInsets>(
                                EdgeInsets.symmetric(
                                    horizontal:
                                        16), // Add padding to keep button width consistent
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text('No data available'));
          }
        },
      ),
    );
  }
}
