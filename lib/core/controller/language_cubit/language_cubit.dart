import 'package:fixnear/core/service/local_storage_service.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit({required this.localStorageService})
    : super(const Locale('en')) {
    loadLanguage();
  }
  final LocalStoragePreferenceService localStorageService;
  void loadLanguage() async {
    final languageCode = await localStorageService.getLanguage();
    emit(Locale(languageCode));
  }

  void changeLanguage(String language) {
    localStorageService.saveLanguage(language);
    emit(Locale(language));
  }
}
