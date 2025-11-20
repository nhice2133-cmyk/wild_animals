part of 'generated.dart';

class ListSightingsByAnimalIdVariablesBuilder {
  String animalId;

  final FirebaseDataConnect _dataConnect;
  ListSightingsByAnimalIdVariablesBuilder(this._dataConnect, {required  this.animalId,});
  Deserializer<ListSightingsByAnimalIdData> dataDeserializer = (dynamic json)  => ListSightingsByAnimalIdData.fromJson(jsonDecode(json));
  Serializer<ListSightingsByAnimalIdVariables> varsSerializer = (ListSightingsByAnimalIdVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListSightingsByAnimalIdData, ListSightingsByAnimalIdVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListSightingsByAnimalIdData, ListSightingsByAnimalIdVariables> ref() {
    ListSightingsByAnimalIdVariables vars= ListSightingsByAnimalIdVariables(animalId: animalId,);
    return _dataConnect.query("ListSightingsByAnimalId", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListSightingsByAnimalIdSightings {
  final String id;
  final String animalId;
  final String userId;
  final double locationLat;
  final double locationLong;
  final Timestamp sightedAt;
  final String? notes;
  final String? photoUrl;
  final Timestamp createdAt;
  ListSightingsByAnimalIdSightings.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  animalId = nativeFromJson<String>(json['animalId']),
  userId = nativeFromJson<String>(json['userId']),
  locationLat = nativeFromJson<double>(json['locationLat']),
  locationLong = nativeFromJson<double>(json['locationLong']),
  sightedAt = Timestamp.fromJson(json['sightedAt']),
  notes = json['notes'] == null ? null : nativeFromJson<String>(json['notes']),
  photoUrl = json['photoUrl'] == null ? null : nativeFromJson<String>(json['photoUrl']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListSightingsByAnimalIdSightings otherTyped = other as ListSightingsByAnimalIdSightings;
    return id == otherTyped.id && 
    animalId == otherTyped.animalId && 
    userId == otherTyped.userId && 
    locationLat == otherTyped.locationLat && 
    locationLong == otherTyped.locationLong && 
    sightedAt == otherTyped.sightedAt && 
    notes == otherTyped.notes && 
    photoUrl == otherTyped.photoUrl && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, animalId.hashCode, userId.hashCode, locationLat.hashCode, locationLong.hashCode, sightedAt.hashCode, notes.hashCode, photoUrl.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['animalId'] = nativeToJson<String>(animalId);
    json['userId'] = nativeToJson<String>(userId);
    json['locationLat'] = nativeToJson<double>(locationLat);
    json['locationLong'] = nativeToJson<double>(locationLong);
    json['sightedAt'] = sightedAt.toJson();
    if (notes != null) {
      json['notes'] = nativeToJson<String?>(notes);
    }
    if (photoUrl != null) {
      json['photoUrl'] = nativeToJson<String?>(photoUrl);
    }
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  ListSightingsByAnimalIdSightings({
    required this.id,
    required this.animalId,
    required this.userId,
    required this.locationLat,
    required this.locationLong,
    required this.sightedAt,
    this.notes,
    this.photoUrl,
    required this.createdAt,
  });
}

@immutable
class ListSightingsByAnimalIdData {
  final List<ListSightingsByAnimalIdSightings> sightings;
  ListSightingsByAnimalIdData.fromJson(dynamic json):
  
  sightings = (json['sightings'] as List<dynamic>)
        .map((e) => ListSightingsByAnimalIdSightings.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListSightingsByAnimalIdData otherTyped = other as ListSightingsByAnimalIdData;
    return sightings == otherTyped.sightings;
    
  }
  @override
  int get hashCode => sightings.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['sightings'] = sightings.map((e) => e.toJson()).toList();
    return json;
  }

  ListSightingsByAnimalIdData({
    required this.sightings,
  });
}

@immutable
class ListSightingsByAnimalIdVariables {
  final String animalId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListSightingsByAnimalIdVariables.fromJson(Map<String, dynamic> json):
  
  animalId = nativeFromJson<String>(json['animalId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListSightingsByAnimalIdVariables otherTyped = other as ListSightingsByAnimalIdVariables;
    return animalId == otherTyped.animalId;
    
  }
  @override
  int get hashCode => animalId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['animalId'] = nativeToJson<String>(animalId);
    return json;
  }

  ListSightingsByAnimalIdVariables({
    required this.animalId,
  });
}

