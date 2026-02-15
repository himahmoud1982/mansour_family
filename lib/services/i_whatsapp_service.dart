import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';

/// Interface for WhatsApp Service
/// Handles WhatsApp communication for notifications and reminders
/// Uses url_launcher with WhatsApp deep links
abstract class IWhatsAppService {
  /// Send a message to a single user
  /// Opens WhatsApp with pre-filled message
  Future<Either<Failure, void>> sendMessage({
    required String phoneNumber,
    required String message,
  });

  /// Send batch messages to multiple users
  /// Useful for payment reminders, event notifications
  Future<Either<Failure, void>> sendBatchMessages({
    required List<String> phoneNumbers,
    required String messageTemplate,
    Map<String, String>? variables, // For dynamic message content
  });

  /// Generate payment reminder message
  /// Creates formatted message with outstanding dues
  String generatePaymentReminderMessage({
    required String userName,
    required double amount,
    required String currency,
    String? dueDate,
  });

  /// Generate event invitation message
  /// Creates formatted event invitation
  String generateEventInvitationMessage({
    required String userName,
    required String eventName,
    required String eventDate,
    required String eventLocation,
  });

  /// Generate blood donation request message
  /// Creates urgent blood donation request
  String generateBloodDonationRequestMessage({
    required String bloodType,
    required String hospitalName,
    String? urgencyLevel,
  });

  /// Generate general announcement message
  /// Creates formatted announcement
  String generateAnnouncementMessage({
    required String title,
    required String body,
    String? senderName,
  });

  /// Check if WhatsApp is installed
  Future<bool> isWhatsAppInstalled();

  /// Open WhatsApp chat with a phone number
  /// Opens WhatsApp app or web version
  Future<Either<Failure, void>> openWhatsAppChat({
    required String phoneNumber,
  });
}
