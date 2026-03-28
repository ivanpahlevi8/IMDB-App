import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinbox/flutter_spinbox.dart';
import 'package:imdb_apps/features/search/data/datasource/country_movie_remote_datasource.dart';
import 'package:imdb_apps/features/search/data/repository/country_movie_repository_impl.dart';
import 'package:imdb_apps/features/search/domain/entity/country_entity.dart';
import 'package:imdb_apps/features/search/domain/entity/filter_entity.dart';
import 'package:imdb_apps/features/search/domain/usecase/country_movie_usecase.dart';
import 'package:imdb_apps/features/search/presentation/controller/filter_movie_provider.dart';
import 'package:imdb_apps/features/search/presentation/controller/language_movie_provider.dart';
import 'package:imdb_apps/features/search/presentation/widget/country_item_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchMovieFilterPage extends ConsumerStatefulWidget {
  const SearchMovieFilterPage({super.key});

  @override
  ConsumerState<SearchMovieFilterPage> createState() =>
      _SearchMovieFilterPageState();
}

class _SearchMovieFilterPageState extends ConsumerState<SearchMovieFilterPage> {
  // focus node object
  FocusNode spinBoxFocusNode = FocusNode();

  // state for filter search
  bool selectedValueFilterName = true;
  bool selectedForAdult = false;
  String? countryCodeName;

  // value for min and max rating
  double? minValueRating;
  double? maxValueRating;

  // value for number movie voting
  int? numValueRatingStart;
  int? numValueRatingEnd;

  // controller
  final TextEditingController genreController = TextEditingController();
  final TextEditingController languageController =
      TextEditingController(text: "");
  final TextEditingController countrySelectorController =
      TextEditingController(text: "");

  TextEditingController startYearController = TextEditingController();
  TextEditingController endYearController = TextEditingController();

  static const _pageSize = 20;

  final PagingController<int, CountryEntity> _pagingController =
      PagingController(firstPageKey: 0);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _fetchPage(pageKey);
    });
  }

  Future<void> _fetchPage(int pageKey) async {
    // create instance of country movie datasource
    CountryMovieRemoteDatasourceImpl countryMovieRemoteDatasourceImpl =
        CountryMovieRemoteDatasourceImpl(dio: Dio());

    // create instance of country repository
    CountryMovieRepositoryImpl countryMovieRepositoryImpl =
        CountryMovieRepositoryImpl(
            countryMovieRemoteDatasourceImpl: countryMovieRemoteDatasourceImpl);

    // create instance of country mmovie usecase
    CountryMovieUsecase countryMovieUsecase = CountryMovieUsecase(
        countryMovieRepositoryImpl: countryMovieRepositoryImpl);

    final newItems = await countryMovieUsecase.getCountryMovie(
        startPage: pageKey, numPage: _pageSize);

    newItems.fold((error) {
      _pagingController.error = error;
    }, (data) {
      final isLastPage = data.allCountry.length < _pageSize;
      if (isLastPage) {
        _pagingController.appendLastPage(data.allCountry);
      } else {
        final nextPageKey = pageKey + data.allCountry.length;
        _pagingController.appendPage(data.allCountry, nextPageKey);
      }
    });
  }

  Future<void> selectCountry(BuildContext context) async {
    await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Select Country"),
            content: SizedBox(
              height: 450,
              width: 400,
              child: PagedListView(
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<CountryEntity>(
                  itemBuilder: (context, item, index) => CountryItemWidget(
                    countryCodeName: item.countryCode,
                    lableName: item.countryLable,
                    imageUrl: item.countryImage,
                    callback: (String countrySelection, String lableSelection) {
                      countrySelectorController.text = lableSelection;

                      setState(() {
                        countryCodeName = countrySelection;
                      });

                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ),
          );
        });
  }

  Future<void> selectStartYear(BuildContext context) async {
    int? selectedYear;
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select Year"),
          content: Container(
            height: 250, // Adjust height to fit YearPicker
            width: 300,
            child: YearPicker(
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
              initialDate: DateTime.now(),
              selectedDate: DateTime.now(),
              onChanged: (DateTime date) {
                selectedYear = date.year;
                Navigator.pop(context); // Close the dialog
              },
            ),
          ),
        );
      },
    );

    if (selectedYear != null) {
      setState(() {
        startYearController.text = selectedYear.toString();
      });
    }
  }

  Future<void> selectEndYear(BuildContext context) async {
    if (startYearController.text != "") {
      int? selectedYear;
      await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Select Year"),
            content: Container(
              height: 250, // Adjust height to fit YearPicker
              width: 300,
              child: YearPicker(
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                initialDate: DateTime.now(),
                selectedDate: DateTime.now(),
                onChanged: (DateTime date) {
                  selectedYear = date.year;
                  Navigator.pop(context); // Close the dialog
                },
              ),
            ),
          );
        },
      );

      if (selectedYear != null) {
        setState(() {
          endYearController.text = selectedYear.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageMovie = ref.watch(languageMovieProvider);
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Movie Search Filter"),
          centerTitle: true,
        ),
        body: Stack(
          children: [
            Opacity(
              opacity: 0.7,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/background.jpg"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                            left: 12, top: 10, right: 12, bottom: 10),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Filter By",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            CheckboxListTile(
                              title: Text("Original Title"),
                              value: selectedValueFilterName,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedValueFilterName = true;
                                });
                              },
                              controlAffinity: ListTileControlAffinity.leading,
                              visualDensity: VisualDensity(vertical: -4),
                            ),
                            CheckboxListTile(
                              title: Text("Primary Title"),
                              value: !selectedValueFilterName,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedValueFilterName = false;
                                });
                              },
                              controlAffinity: ListTileControlAffinity.leading,
                              visualDensity: VisualDensity(
                                  vertical: -4), // Reduce vertical space
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(
                            left: 12, top: 10, right: 12, bottom: 10),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Select Genre",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: DropdownMenu<String?>(
                                      expandedInsets: EdgeInsets.zero,
                                      initialSelection: "",
                                      controller: genreController,
                                      label: Text(
                                        "Genre",
                                      ),
                                      menuStyle: MenuStyle(
                                          maximumSize:
                                              MaterialStateProperty.all<Size>(
                                                  Size.fromHeight(250)),
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                  Colors.white)),
                                      dropdownMenuEntries: [
                                        DropdownMenuEntry(
                                            value: "Drama", label: "Drama"),
                                        DropdownMenuEntry(
                                            value: "Comedy", label: "Comedy"),
                                        DropdownMenuEntry(
                                            value: "Documentary",
                                            label: "Documentary"),
                                        DropdownMenuEntry(
                                            value: "Action", label: "Action"),
                                        DropdownMenuEntry(
                                            value: "Romance", label: "Romance"),
                                        DropdownMenuEntry(
                                            value: "Thriller",
                                            label: "Thriller"),
                                        DropdownMenuEntry(
                                            value: "Crime", label: "crime"),
                                        DropdownMenuEntry(
                                            value: "Horror", label: "Horror"),
                                        DropdownMenuEntry(
                                            value: "Adventure",
                                            label: "Adventure"),
                                        DropdownMenuEntry(
                                            value: "Family", label: "Family"),
                                        DropdownMenuEntry(
                                            value: "Animation",
                                            label: "Animation"),
                                        DropdownMenuEntry(
                                            value: "Reality-TV",
                                            label: "Reality-TV"),
                                        DropdownMenuEntry(
                                            value: "Mystery", label: "Mystery"),
                                        DropdownMenuEntry(
                                            value: "Music", label: "Music"),
                                        DropdownMenuEntry(
                                            value: "Talk-Show",
                                            label: "Talk-Show"),
                                        DropdownMenuEntry(
                                            value: "Fantasy", label: "Fantasy"),
                                        DropdownMenuEntry(
                                            value: "History", label: "Fantasy"),
                                        DropdownMenuEntry(
                                            value: "Biography",
                                            label: "Biography"),
                                        DropdownMenuEntry(
                                            value: "Sci-Fi", label: "Sci-Fi"),
                                        DropdownMenuEntry(
                                            value: "Sport", label: "Sport"),
                                        DropdownMenuEntry(
                                            value: "Musical", label: "Musical"),
                                        DropdownMenuEntry(
                                            value: "Adult", label: "Adult"),
                                        DropdownMenuEntry(
                                            value: "War", label: "War"),
                                        DropdownMenuEntry(
                                            value: "News", label: "News"),
                                        DropdownMenuEntry(
                                            value: "Game-Show",
                                            label: "Game-Show"),
                                        DropdownMenuEntry(
                                            value: "Western", label: "Western"),
                                        DropdownMenuEntry(
                                            value: "Short", label: "Short"),
                                        DropdownMenuEntry(
                                            value: "Film-Noir",
                                            label: "Film-Noir"),
                                        DropdownMenuEntry(
                                            value: null, label: "None"),
                                      ]),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(
                            left: 12, top: 10, right: 12, bottom: 10),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Adult Rating",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            CheckboxListTile(
                              title: Text("For Adult"),
                              value: selectedForAdult,
                              onChanged: (newValue) {
                                setState(() {
                                  selectedForAdult = newValue!;
                                });
                              },
                              controlAffinity: ListTileControlAffinity.leading,
                              visualDensity: VisualDensity(vertical: -4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 12, top: 10, right: 12),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Movie Rating",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("From"),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: SpinBox(
                                          readOnly: true,
                                          showCursor: false,
                                          enableInteractiveSelection: false,
                                          focusNode: spinBoxFocusNode,
                                          min: 1,
                                          max: 10,
                                          value: 0.0,
                                          onChanged: (value) {
                                            setState(() {
                                              minValueRating = value;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 6,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("To"),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: SpinBox(
                                          readOnly: true,
                                          showCursor: false,
                                          enableInteractiveSelection: false,
                                          focusNode:
                                              FocusNode(canRequestFocus: false),
                                          min: (minValueRating ?? 0.0)
                                              .toDouble(),
                                          max: 10,
                                          value: (minValueRating ?? 0.0)
                                              .toDouble(),
                                          onChanged: (value) {
                                            setState(() {
                                              maxValueRating = value;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 12, top: 10, right: 12),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Number Movie Voting",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("From"),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: SpinBox(
                                          readOnly: true,
                                          showCursor: false,
                                          min: 1,
                                          max: 10000,
                                          value: 0.0,
                                          onChanged: (value) {
                                            setState(() {
                                              numValueRatingStart =
                                                  value.toInt();
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 6,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("To"),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: SpinBox(
                                          readOnly: true,
                                          showCursor: false,
                                          min: (numValueRatingStart ?? 0)
                                              .toDouble(),
                                          max: 10000,
                                          value: (numValueRatingStart ?? 0)
                                              .toDouble(),
                                          onChanged: (value) {
                                            setState(() {
                                              numValueRatingEnd = value.toInt();
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 12, top: 10, right: 12),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Movie Year",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("Start Year"),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: TextField(
                                          controller: startYearController,
                                          onTap: () => selectStartYear(context),
                                          readOnly: true,
                                          decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              icon: Icon(Icons.calendar_today),
                                              onPressed: () =>
                                                  selectStartYear(context),
                                            ),
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 6,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text("End Year"),
                                      SizedBox(
                                        width: 150,
                                        height: 60,
                                        child: TextField(
                                          controller: endYearController,
                                          onTap: () => selectEndYear(context),
                                          readOnly: true,
                                          decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              icon: Icon(Icons.calendar_today),
                                              onPressed: () =>
                                                  selectEndYear(context),
                                            ),
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 12, top: 10, right: 12),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Country Origin",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            SizedBox(
                              height: 60,
                              child: TextField(
                                controller: countrySelectorController,
                                onTap: () => selectCountry(context),
                                readOnly: true,
                                decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(Icons.flag),
                                    onPressed: () => selectCountry(context),
                                  ),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 12, top: 10, right: 12),
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.5), // Shadow color
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Language Origin",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            languageMovie.when(data: (data) {
                              return Row(children: [
                                Expanded(
                                    child: DropdownMenu<String?>(
                                  expandedInsets: EdgeInsets.zero,
                                  initialSelection: "",
                                  controller: languageController,
                                  menuStyle: MenuStyle(
                                      maximumSize:
                                          MaterialStateProperty.all<Size>(
                                              Size.fromHeight(250)),
                                      backgroundColor:
                                          WidgetStatePropertyAll(Colors.white)),
                                  dropdownMenuEntries: [
                                    DropdownMenuEntry(
                                        value: "",
                                        label: ""), // Empty selection
                                    ...data.allLanguage.map((item) {
                                      return DropdownMenuEntry(
                                          value: item.languageCode,
                                          label: item.languageLable);
                                    }),
                                  ],
                                ))
                              ]);
                            }, error: (error, stackTrace) {
                              return Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                        "Error happen : ${error.toString()}"),
                                  )
                                ],
                              );
                            }, loading: () {
                              return Center(
                                child: CircularProgressIndicator(),
                              );
                            })
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  // reset value on searcg filter
                                  selectedValueFilterName = true;

                                  // reset value on genre filter
                                  genreController.text = "";
                                  genreController.value =
                                      TextEditingValue(text: "");

                                  // reset value for adult rating
                                  selectedForAdult = false;

                                  // reset value for movie rating
                                  minValueRating = null;
                                  maxValueRating = null;

                                  // reset value for number movie voting
                                  numValueRatingStart = null;
                                  numValueRatingEnd = null;

                                  // reset value for movie start and end year
                                  startYearController.text = "";
                                  endYearController.text = "";

                                  // reset value for country origin
                                  countrySelectorController.text = "";

                                  // reset value for language origin
                                  languageController.text = "";
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.resolveWith(
                                        (Set<MaterialState> states) {
                                  if (states.contains(MaterialState.pressed)) {
                                    return Color(0xFF0ba6ff);
                                  } else {
                                    return Colors.white;
                                  }
                                }), // Background color
                                padding: MaterialStateProperty.all(
                                  EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 16), // Padding
                                ),
                                foregroundColor:
                                    MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                    return states
                                            .contains(MaterialState.pressed)
                                        ? Colors.white // When pressed
                                        : Color(0xFF0ba6ff); // Default
                                  },
                                ),
                                shape: MaterialStateProperty.resolveWith(
                                    (Set<MaterialState> states) {
                                  if (states.contains(MaterialState.pressed)) {
                                    return RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          12), // Border radius
                                      side: BorderSide(
                                          color: Colors.white,
                                          width: 2), // Border
                                    );
                                  } else {
                                    return RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          12), // Border radius
                                      side: BorderSide(
                                          color: Color(0xFF0ba6ff),
                                          width: 2), // Border
                                    );
                                  }
                                }),
                              ),
                              child: Text(
                                "RESET",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 6,
                          ),
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                // get all data
                                bool selectedFilterName =
                                    selectedValueFilterName;

                                String? genre = genreController.text == ""
                                    ? null
                                    : genreController.text;

                                bool? isForAdult = selectedForAdult == false
                                    ? null
                                    : selectedForAdult;

                                double? startMovieRating = minValueRating;
                                double? endMovieRating = maxValueRating;

                                int? numStartValueRating = numValueRatingStart;
                                int? numEndValueRating = numValueRatingEnd;

                                int? startYearValue =
                                    startYearController.text == ""
                                        ? null
                                        : int.parse(startYearController.text);
                                int? endYearValue = endYearController.text == ""
                                    ? null
                                    : int.parse(endYearController.text);

                                String? countryOriginValue =
                                    countryCodeName == ""
                                        ? null
                                        : countryCodeName;

                                String? languageOriginValue =
                                    languageController.text == ""
                                        ? null
                                        : languageController.text;

                                // create filter objet
                                FilterEntity filterEntity = FilterEntity(
                                  isOriginalTitle: selectedFilterName
                                      ? selectedFilterName
                                      : null,
                                  isPrimaryTitle:
                                      !selectedFilterName ? true : null,
                                  genre: genre,
                                  isAdult: isForAdult,
                                  averageRatingFrom: startMovieRating,
                                  averageRatingTo: endMovieRating,
                                  numVotesFrom: numStartValueRating,
                                  numVotesTo: numEndValueRating,
                                  startYearFrom: startYearValue,
                                  startYearTo: endYearValue,
                                  countriesOfOrigin: countryOriginValue,
                                  spokenLanguage: languageOriginValue,
                                );

                                // set the state of provider
                                ref
                                    .read(filterMovieProvider.notifier)
                                    .setFilter(filterEntity);

                                // pop the filter page
                                Navigator.of(context).pop();
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.resolveWith(
                                        (Set<MaterialState> states) {
                                  if (states.contains(MaterialState.pressed)) {
                                    return Colors.white;
                                  } else {
                                    return Color(0xFF0ba6ff);
                                  }
                                }), // Background color
                                padding: MaterialStateProperty.all(
                                  EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 16), // Padding
                                ),
                                foregroundColor:
                                    MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                    return states
                                            .contains(MaterialState.pressed)
                                        ? Color(0xFF0ba6ff) // When pressed
                                        : Colors.white; // Default
                                  },
                                ),
                                shape: MaterialStateProperty.resolveWith(
                                    (Set<MaterialState> states) {
                                  if (states.contains(MaterialState.pressed)) {
                                    return RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          12), // Border radius
                                      side: BorderSide(
                                          color: Color(0xFF0ba6ff),
                                          width: 2), // Border
                                    );
                                  } else {
                                    return RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          12), // Border radius
                                      side: BorderSide(
                                          color: Colors.white,
                                          width: 2), // Border
                                    );
                                  }
                                }),
                              ),
                              child: Text(
                                "APPLY",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ));
  }
}
