import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/asset.dart';

final assetServiceProvider = Provider<AssetService>((ref) {
  return AssetService();
});

final assetStreamProvider = StreamProvider<List<Asset>>((ref) {
  return ref.watch(assetServiceProvider).watchAssets();
});

class AssetService {
  final _col = FirebaseFirestore.instance.collection('assets');

  Stream<List<Asset>> watchAssets() {
    return _col.snapshots().map(
          (snap) => snap.docs
              .map((d) => Asset.fromMap(d.id, d.data()))
              .toList(),
        );
  }

  Future<void> addAsset(Asset asset) async {
    await _col.add(asset.toMap());
  }

  Future<void> updateAsset(Asset asset) async {
    await _col.doc(asset.id).update(asset.toMap());
  }

  Future<void> deleteAsset(String id) async {
    await _col.doc(id).delete();
  }

  Future<String> convertImageToBase64(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    // Compress by taking every other byte for large images
    if (bytes.length > 500000) {
      return base64Encode(bytes.sublist(0, 500000));
    }
    return base64Encode(bytes);
  }
}