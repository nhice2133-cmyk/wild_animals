part of 'generated.dart';

class CreateUserMutationVariablesBuilder {
  String displayName;
  Optional<String> _email = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _bio = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _location = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _photoUrl = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateUserMutationVariablesBuilder email(String? t) {
   _email.value = t;
   return this;
  }
  CreateUserMutationVariablesBuilder bio(String? t) {
   _bio.value = t;
   return this;
  }
  CreateUserMutationVariablesBuilder location(String? t) {
   _location.value = t;
   return this;
  }
  CreateUserMutationVariablesBuilder photoUrl(String? t) {
   _photoUrl.value = t;
   return this;
  }

  CreateUserMutationVariablesBuilder(this._dataConnect, {required  this.displayName,});
  Deserializer<CreateUserMutationData> dataDeserializer = (dynamic json)  => CreateUserMutationData.fromJson(jsonDecode(json));
  Serializer<CreateUserMutationVariables> varsSerializer = (CreateUserMutationVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateUserMutationData, CreateUserMutationVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateUserMutationData, CreateUserMutationVariables> ref() {
    CreateUserMutationVariables vars= CreateUserMutationVariables(displayName: displayName,email: _email,bio: _bio,location: _location,photoUrl: _photoUrl,);
    return _dataConnect.mutation("CreateUserMutation", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateUserMutationUserInsert {
  final String id;
  CreateUserMutationUserInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateUserMutationUserInsert otherTyped = other as CreateUserMutationUserInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateUserMutationUserInsert({
    required this.id,
  });
}

@immutable
class CreateUserMutationData {
  final CreateUserMutationUserInsert user_insert;
  CreateUserMutationData.fromJson(dynamic json):
  
  user_insert = CreateUserMutationUserInsert.fromJson(json['user_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateUserMutationData otherTyped = other as CreateUserMutationData;
    return user_insert == otherTyped.user_insert;
    
  }
  @override
  int get hashCode => user_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_insert'] = user_insert.toJson();
    return json;
  }

  CreateUserMutationData({
    required this.user_insert,
  });
}

@immutable
class CreateUserMutationVariables {
  final String displayName;
  late final Optional<String>email;
  late final Optional<String>bio;
  late final Optional<String>location;
  late final Optional<String>photoUrl;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateUserMutationVariables.fromJson(Map<String, dynamic> json):
  
  displayName = nativeFromJson<String>(json['displayName']) {
  
  
  
    email = Optional.optional(nativeFromJson, nativeToJson);
    email.value = json['email'] == null ? null : nativeFromJson<String>(json['email']);
  
  
    bio = Optional.optional(nativeFromJson, nativeToJson);
    bio.value = json['bio'] == null ? null : nativeFromJson<String>(json['bio']);
  
  
    location = Optional.optional(nativeFromJson, nativeToJson);
    location.value = json['location'] == null ? null : nativeFromJson<String>(json['location']);
  
  
    photoUrl = Optional.optional(nativeFromJson, nativeToJson);
    photoUrl.value = json['photoUrl'] == null ? null : nativeFromJson<String>(json['photoUrl']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateUserMutationVariables otherTyped = other as CreateUserMutationVariables;
    return displayName == otherTyped.displayName && 
    email == otherTyped.email && 
    bio == otherTyped.bio && 
    location == otherTyped.location && 
    photoUrl == otherTyped.photoUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([displayName.hashCode, email.hashCode, bio.hashCode, location.hashCode, photoUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['displayName'] = nativeToJson<String>(displayName);
    if(email.state == OptionalState.set) {
      json['email'] = email.toJson();
    }
    if(bio.state == OptionalState.set) {
      json['bio'] = bio.toJson();
    }
    if(location.state == OptionalState.set) {
      json['location'] = location.toJson();
    }
    if(photoUrl.state == OptionalState.set) {
      json['photoUrl'] = photoUrl.toJson();
    }
    return json;
  }

  CreateUserMutationVariables({
    required this.displayName,
    required this.email,
    required this.bio,
    required this.location,
    required this.photoUrl,
  });
}

