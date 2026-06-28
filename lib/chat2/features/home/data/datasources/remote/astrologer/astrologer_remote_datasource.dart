import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_skills_mpdal.dart';
import 'package:sjdvs/chat2/features/home/data/models/balance_model.dart';
import 'package:sjdvs/chat2/features/home/data/models/language_modal.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/credit_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';

abstract class AstrologerRemoteDataSource {
  Future<List<AstrologerEntity?>> getAllAstrologers(String category);
  Future<List<AstrologerEntity?>> searchAstrologers(String query);
  Future<AstrologerEntity?> getSingleAstrologer(String id);
  Future<TransactionEntity?> getTransactionList(String id);
  Future<CreditEntity?> getCreditsList(String id);
  Future<UserEntity> getCurrentBalance(String id);

  Future<AstroSkillsModal> getSkills();
  Future<LanguageModel> getLanguages();
  Future<AstroCategoriesModel> getCategories();
  Future<void> contactUs(Map<String, dynamic> data);
  Future<BalanceModel> recharge(
      {required String id,
      required String amount,
      required String transactionId});
  Future<AstrologerEntity> changeAstrologerStatus(
      {required String astroid,
      required bool isOnline,
      required bool isCall,
      required bool isChat,
      required bool isVideoCall
      });
}
