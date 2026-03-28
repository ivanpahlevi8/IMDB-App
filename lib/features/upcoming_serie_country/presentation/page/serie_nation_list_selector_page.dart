import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imdb_apps/features/search/data/datasource/country_movie_remote_datasource.dart';
import 'package:imdb_apps/features/search/data/repository/country_movie_repository_impl.dart';
import 'package:imdb_apps/features/search/domain/entity/country_entity.dart';
import 'package:imdb_apps/features/search/domain/usecase/country_movie_usecase.dart';
import 'package:imdb_apps/features/upcoming_serie_country/presentation/widget/nation_serie_item_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SerieNationListSelectorPage extends ConsumerStatefulWidget {
  const SerieNationListSelectorPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SerieNationListSelectorPageState();
}

class _SerieNationListSelectorPageState
    extends ConsumerState<SerieNationListSelectorPage> {
  final PagingController<int, CountryEntity> _pagingController =
      PagingController(firstPageKey: 0);

  static const _pageSize = 20;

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

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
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
          padding: const EdgeInsets.all(8.0),
          child: PagedListView(
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<CountryEntity>(
              itemBuilder: (context, item, index) => NationSerieItemWidget(
                countryCodeName: item.countryCode,
                lableName: item.countryLable,
                imageUrl: item.countryImage,
              ),
            ),
          ),
        ),
      )
    ]);
  }
}
