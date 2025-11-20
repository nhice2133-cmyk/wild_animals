part of 'generated.dart';

class CreateCommunityPostVariablesBuilder {
  Optional<String> _sightingId = Optional.optional(nativeFromJson, nativeToJson);
  String content;
  Optional<String> _imageUrl = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
  CreateCommunityPostVariablesBuilder sightingId(String? t) {
   _sightingId.value = t;
   return this;
  }
  CreateCommunityPostVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }

  CreateCommunityPostVariablesBuilder(this._dataConnect, {required  this.content,});
  Deserializer<CreateCommunityPostData> dataDeserializer = (dynamic json)  => CreateCommunityPostData.fromJson(jsonDecode(json));
  Serializer<CreateCommunityPostVariables> varsSerializer = (CreateCommunityPostVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateCommunityPostData, CreateCommunityPostVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateCommunityPostData, CreateCommunityPostVariables> ref() {
    CreateCommunityPostVariables vars= CreateCommunityPostVariables(sightingId: _sightingId,content: content,imageUrl: _imageUrl,);
    return _dataConnect.mutation("CreateCommunityPost", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateCommunityPostCommunityPostInsert {
  final String id;
  CreateCommunityPostCommunityPostInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityPostCommunityPostInsert otherTyped = other as CreateCommunityPostCommunityPostInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateCommunityPostCommunityPostInsert({
    required this.id,
  });
}

@immutable
class CreateCommunityPostData {
  final CreateCommunityPostCommunityPostInsert communityPost_insert;
  CreateCommunityPostData.fromJson(dynamic json):
  
  communityPost_insert = CreateCommunityPostCommunityPostInsert.fromJson(json['communityPost_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityPostData otherTyped = other as CreateCommunityPostData;
    return communityPost_insert == otherTyped.communityPost_insert;
    
  }
  @override
  int get hashCode => communityPost_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['communityPost_insert'] = communityPost_insert.toJson();
    return json;
  }

  CreateCommunityPostData({
    required this.communityPost_insert,
  });
}

@immutable
class CreateCommunityPostVariables {
  late final Optional<String>sightingId;
  final String content;
  late final Optional<String>imageUrl;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateCommunityPostVariables.fromJson(Map<String, dynamic> json):
  
  content = nativeFromJson<String>(json['content']) {
  
  
    sightingId = Optional.optional(nativeFromJson, nativeToJson);
    sightingId.value = json['sightingId'] == null ? null : nativeFromJson<String>(json['sightingId']);
  
  
  
    imageUrl = Optional.optional(nativeFromJson, nativeToJson);
    imageUrl.value = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateCommunityPostVariables otherTyped = other as CreateCommunityPostVariables;
    return sightingId == otherTyped.sightingId && 
    content == otherTyped.content && 
    imageUrl == otherTyped.imageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([sightingId.hashCode, content.hashCode, imageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(sightingId.state == OptionalState.set) {
      json['sightingId'] = sightingId.toJson();
    }
    json['content'] = nativeToJson<String>(content);
    if(imageUrl.state == OptionalState.set) {
      json['imageUrl'] = imageUrl.toJson();
    }
    return json;
  }

  CreateCommunityPostVariables({
    required this.sightingId,
    required this.content,
    required this.imageUrl,
  });
}

