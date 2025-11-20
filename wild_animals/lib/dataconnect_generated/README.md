# dataconnect_generated SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
ExampleConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### GetAnimalById
#### Required Arguments
```dart
String id = ...;
ExampleConnector.instance.getAnimalById(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetAnimalByIdData, GetAnimalByIdVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ExampleConnector.instance.getAnimalById(
  id: id,
);
GetAnimalByIdData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = ExampleConnector.instance.getAnimalById(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListSightingsByAnimalId
#### Required Arguments
```dart
String animalId = ...;
ExampleConnector.instance.listSightingsByAnimalId(
  animalId: animalId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListSightingsByAnimalIdData, ListSightingsByAnimalIdVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ExampleConnector.instance.listSightingsByAnimalId(
  animalId: animalId,
);
ListSightingsByAnimalIdData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String animalId = ...;

final ref = ExampleConnector.instance.listSightingsByAnimalId(
  animalId: animalId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateUserMutation
#### Required Arguments
```dart
String displayName = ...;
ExampleConnector.instance.createUserMutation(
  displayName: displayName,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateUserMutation, we created `CreateUserMutationBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateUserMutationVariablesBuilder {
  ...
   CreateUserMutationVariablesBuilder email(String? t) {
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

  ...
}
ExampleConnector.instance.createUserMutation(
  displayName: displayName,
)
.email(email)
.bio(bio)
.location(location)
.photoUrl(photoUrl)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateUserMutationData, CreateUserMutationVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.createUserMutation(
  displayName: displayName,
);
CreateUserMutationData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String displayName = ...;

final ref = ExampleConnector.instance.createUserMutation(
  displayName: displayName,
).ref();
ref.execute();
```


### CreateCommunityPost
#### Required Arguments
```dart
String content = ...;
ExampleConnector.instance.createCommunityPost(
  content: content,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateCommunityPost, we created `CreateCommunityPostBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateCommunityPostVariablesBuilder {
  ...
 
  CreateCommunityPostVariablesBuilder sightingId(String? t) {
   _sightingId.value = t;
   return this;
  }
  CreateCommunityPostVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.createCommunityPost(
  content: content,
)
.sightingId(sightingId)
.imageUrl(imageUrl)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateCommunityPostData, CreateCommunityPostVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.createCommunityPost(
  content: content,
);
CreateCommunityPostData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String content = ...;

final ref = ExampleConnector.instance.createCommunityPost(
  content: content,
).ref();
ref.execute();
```

