part of 'generated.dart';

class GetAnimalByIdVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  GetAnimalByIdVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<GetAnimalByIdData> dataDeserializer = (dynamic json)  => GetAnimalByIdData.fromJson(jsonDecode(json));
  Serializer<GetAnimalByIdVariables> varsSerializer = (GetAnimalByIdVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetAnimalByIdData, GetAnimalByIdVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetAnimalByIdData, GetAnimalByIdVariables> ref() {
    GetAnimalByIdVariables vars= GetAnimalByIdVariables(id: id,);
    return _dataConnect.query("GetAnimalById", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetAnimalByIdAnimal {
  final String id;
  final String commonName;
  final String scientificName;
  final int? averageLifespan;
  final String conservationStatus;
  final String? diet;
  final String? habitat;
  final String? description;
  final String? imageURL;
  final Timestamp createdAt;
  GetAnimalByIdAnimal.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  commonName = nativeFromJson<String>(json['commonName']),
  scientificName = nativeFromJson<String>(json['scientificName']),
  averageLifespan = json['averageLifespan'] == null ? null : nativeFromJson<int>(json['averageLifespan']),
  conservationStatus = nativeFromJson<String>(json['conservationStatus']),
  diet = json['diet'] == null ? null : nativeFromJson<String>(json['diet']),
  habitat = json['habitat'] == null ? null : nativeFromJson<String>(json['habitat']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  imageURL = json['imageURL'] == null ? null : nativeFromJson<String>(json['imageURL']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAnimalByIdAnimal otherTyped = other as GetAnimalByIdAnimal;
    return id == otherTyped.id && 
    commonName == otherTyped.commonName && 
    scientificName == otherTyped.scientificName && 
    averageLifespan == otherTyped.averageLifespan && 
    conservationStatus == otherTyped.conservationStatus && 
    diet == otherTyped.diet && 
    habitat == otherTyped.habitat && 
    description == otherTyped.description && 
    imageURL == otherTyped.imageURL && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, commonName.hashCode, scientificName.hashCode, averageLifespan.hashCode, conservationStatus.hashCode, diet.hashCode, habitat.hashCode, description.hashCode, imageURL.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['commonName'] = nativeToJson<String>(commonName);
    json['scientificName'] = nativeToJson<String>(scientificName);
    if (averageLifespan != null) {
      json['averageLifespan'] = nativeToJson<int?>(averageLifespan);
    }
    json['conservationStatus'] = nativeToJson<String>(conservationStatus);
    if (diet != null) {
      json['diet'] = nativeToJson<String?>(diet);
    }
    if (habitat != null) {
      json['habitat'] = nativeToJson<String?>(habitat);
    }
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (imageURL != null) {
      json['imageURL'] = nativeToJson<String?>(imageURL);
    }
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  GetAnimalByIdAnimal({
    required this.id,
    required this.commonName,
    required this.scientificName,
    this.averageLifespan,
    required this.conservationStatus,
    this.diet,
    this.habitat,
    this.description,
    this.imageURL,
    required this.createdAt,
  });
}

@immutable
class GetAnimalByIdData {
  final GetAnimalByIdAnimal? animal;
  GetAnimalByIdData.fromJson(dynamic json):
  
  animal = json['animal'] == null ? null : GetAnimalByIdAnimal.fromJson(json['animal']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAnimalByIdData otherTyped = other as GetAnimalByIdData;
    return animal == otherTyped.animal;
    
  }
  @override
  int get hashCode => animal.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (animal != null) {
      json['animal'] = animal!.toJson();
    }
    return json;
  }

  GetAnimalByIdData({
    this.animal,
  });
}

@immutable
class GetAnimalByIdVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetAnimalByIdVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAnimalByIdVariables otherTyped = other as GetAnimalByIdVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  GetAnimalByIdVariables({
    required this.id,
  });
}

