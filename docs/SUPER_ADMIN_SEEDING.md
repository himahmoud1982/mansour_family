# Super Admin Seeding Guide

## Overview

This guide explains how to bootstrap the first Super Admin user for the Al-Mansour Al-Mahsiri Family ERP application. Since the whitelist is initially empty, you need to manually add the first Super Admin to the `allowed_numbers` collection in Firestore.

## Method 1: Using the AuthRepository (Recommended for Development)

### Step 1: Add a Helper Function

Create a temporary helper function in your app to seed the Super Admin:

```dart
// In lib/main.dart or a separate debug file
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';

class SeedSuperAdminScreen extends ConsumerWidget {
  const SeedSuperAdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seed Super Admin')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final authNotifier = ref.read(authNotifierProvider.notifier);
            final result = await authNotifier.seedSuperAdmin(
              phoneNumber: '0790000000', // Replace with your phone number
              name: 'System Admin',
            );
            
            result.fold(
              (failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: ${failure.message}')),
                );
              },
              (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Super Admin seeded successfully!')),
                );
              },
            );
          },
          child: const Text('Seed Super Admin'),
        ),
      ),
    );
  }
}
```

### Step 2: Navigate to the Seed Screen

Temporarily add a route to this screen in your app's navigation or call it directly from the main screen.

### Step 3: Register the Super Admin

After seeding, you can register the Super Admin using the Register Screen:
1. Phone: `0790000000` (or your seeded phone number)
2. Name: `System Admin` (or your chosen name)
3. Password: Choose a secure password
4. Email: Optional

The account will be created and immediately set to **Active** status since the phone number is whitelisted with `isSuperAdmin: true`.

## Method 2: Manual Firestore Entry

### Step 1: Access Firestore Console

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Navigate to **Firestore Database**

### Step 2: Add Document to `allowed_numbers` Collection

1. Click on **Start collection** or select the existing `allowed_numbers` collection
2. Click **Add document**
3. Enter the following:

**Document ID:** `0790000000` (Your phone number in local Jordanian format)

**Fields:**
```json
{
  "phone": "0790000000",
  "name": "System Admin",
  "isSuperAdmin": true,
  "createdAt": "2026-02-10T08:00:00.000Z"
}
```

### Step 3: Register the Super Admin

After adding the document to Firestore, register the Super Admin using the Register Screen:
1. Phone: `0790000000` (or your seeded phone number)
2. Name: `System Admin` (or your chosen name)
3. Password: Choose a secure password
4. Email: Optional

## Phone Number Format

The application uses **local Jordanian phone format** only:
- Must start with `079`, `077`, or `078`
- Must be exactly 10 digits total
- Example: `0791234567`

**Do NOT use international format** (e.g., `+962791234567`).

## Virtual Email Strategy

The application uses a virtual email strategy for Firebase Authentication:
- Phone number: `0790000000`
- Virtual email: `0790000000@almansour.local`

This allows phone-first authentication while using Firebase's email/password authentication system.

## Whitelist Management

After the Super Admin is created, they can manage the whitelist through the app:

1. Log in as Super Admin
2. Navigate to **Admin** from the Home Screen
3. Use the **Whitelist Management** screen to:
   - Add new phone numbers to the whitelist
   - Remove phone numbers from the whitelist
   - View all whitelisted numbers

## Security Notes

1. **Delete the Seed Helper:** After seeding the first Super Admin, remove the temporary seed helper function from your code.
2. **Secure Password:** Use a strong password for the Super Admin account.
3. **Limited Access:** Only Super Admins can access the Whitelist Management screen.
4. **Audit Trail:** Consider implementing audit logging for whitelist changes (planned in Phase 6).

## Troubleshooting

### "Phone number already whitelisted" Error

This error occurs if you try to seed a Super Admin that already exists in the whitelist. This is normal behavior - the `seedSuperAdmin()` function is idempotent and will not create duplicates.

### "Invalid phone format" Error

Ensure the phone number:
- Starts with `079`, `077`, or `078`
- Is exactly 10 digits
- Does not contain spaces, dashes, or international codes

### Account Still Pending After Registration

If the account is still pending after registration:
1. Verify the phone number exists in the `allowed_numbers` collection
2. Check that `isSuperAdmin` is set to `true`
3. Ensure the phone number in the whitelist matches exactly (case-sensitive)

## Next Steps

After creating the Super Admin:
1. Register the Super Admin account
2. Log in as Super Admin
3. Add other family members to the whitelist
4. Approve pending user registrations (if any)
5. Set up additional admins if needed

## Related Files

- [`AuthRepositoryImpl.seedSuperAdmin()`](../lib/features/auth/data/repositories/auth_repository_impl.dart:369)
- [`WhitelistManagementScreen`](../lib/features/auth/presentation/screens/whitelist_management_screen.dart:1)
- [`AuthNotifier`](../lib/features/auth/presentation/providers/auth_provider.dart:80)
