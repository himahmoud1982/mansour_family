/// Firebase Collection Names
class FirebaseConstants {
  // Collections
  static const String usersCollection = 'users';
  static const String fundsCollection = 'funds';
  static const String walletsCollection = 'wallets';
  static const String transactionsCollection = 'transactions';
  static const String eventsCollection = 'events';
  static const String pollsCollection = 'polls';
  static const String announcementsCollection = 'announcements';
  static const String heritageCollection = 'heritage';
  static const String auditLogsCollection = 'audit_logs';

  // User Fields
  static const String uid = 'uid';
  static const String basicInfo = 'basicInfo';
  static const String familyProfile = 'familyProfile';
  static const String professionalProfile = 'professionalProfile';
  static const String medicalProfile = 'medicalProfile';
  static const String accessControl = 'accessControl';
  static const String systemMeta = 'systemMeta';
  
  // Medical Profile Fields
  static const String bloodType = 'bloodType';
  static const String isDonor = 'isDonor';
  static const String emergencyContact = 'emergencyContact';
  static const String canDonatePlatelets = 'canDonatePlatelets';

  // Fund Fields
  static const String fundId = 'fundId';
  static const String fundType = 'type';
  static const String monthlyFee = 'monthlyFee';
  static const String totalBalance = 'totalBalance';

  // Wallet Fields
  static const String balance = 'balance';
  static const String status = 'status';
  static const String loanSchedule = 'loanSchedule';

  // Transaction Fields
  static const String transactionType = 'type';
  static const String amount = 'amount';
  static const String transactionStatus = 'status';
  static const String proofImageUrl = 'proofImageUrl';
  static const String relatedUsers = 'relatedUsers';
  static const String performedBy = 'performedBy';
  static const String createdAt = 'createdAt';

  // Timestamps
  static const String updatedAt = 'updatedAt';
  static const String deletedAt = 'deletedAt';
}
