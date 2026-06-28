import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/astrologer/astrologer_remote_datasource.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_skills_mpdal.dart';
import 'package:sjdvs/chat2/features/home/data/models/balance_model.dart';
import 'package:sjdvs/chat2/features/home/data/models/language_modal.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/credit_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class AstrologerRepositoryImpl implements AstrologerRepository {
  final AstrologerRemoteDataSource repository;

  AstrologerRepositoryImpl(this.repository);
  @override
  Future<List<AstrologerEntity?>> getAllAstrologers(String category) async {
    return await repository.getAllAstrologers(category);
  }

  @override
  Future<AstrologerEntity?> getSingleAstrologer(String id) async {
    return await repository.getSingleAstrologer(id);
  }

  @override
  Future<TransactionEntity?> getTransactionList(String id) async {
    return await repository.getTransactionList(id);
  }

  @override
  Future<CreditEntity?> getCreditsList(String id) async {
    return await repository.getCreditsList(id);
  }

  @override
  Future<UserEntity> getCurrentBalance(String id) async {
    return await repository.getCurrentBalance(id);
  }

  @override
  Future<LanguageModel> getLanguages() async {
    return await repository.getLanguages();
  }

  @override
  Future<AstroSkillsModal> getSkills() async {
    return await repository.getSkills();
  }

  @override
  Future<AstroCategoriesModel> getCategories() async {
    return await repository.getCategories();
  }

  @override
  Future<void> contactUs(Map<String, dynamic> data) async {
    return repository.contactUs(data);
  }

  @override
  Future<BalanceModel> recharge(
      {required String id,
      required String amount,
      required String transactionId}) {
    return repository.recharge(
        id: id, amount: amount, transactionId: transactionId);
  }

  @override
  Future<List<AstrologerEntity?>> searchAstrologers(String query) {
    return repository.searchAstrologers(query);
  }

  @override
  Future<AstrologerEntity> changeAstrologerStatus(
      {required String astroid,
      required bool isOnline,
      required bool isCall,
      required bool isChat,
            required bool isVideoCall,

      }) {
    return repository.changeAstrologerStatus(
        astroid: astroid, isOnline: isOnline, isCall: isCall, isChat: isChat,isVideoCall:isVideoCall);
  }
}
