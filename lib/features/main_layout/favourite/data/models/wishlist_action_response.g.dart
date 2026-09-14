// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_action_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistActionResponse _$WishlistActionResponseFromJson(
        Map<String, dynamic> json) =>
    WishlistActionResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );
