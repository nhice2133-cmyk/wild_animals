library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user_mutation.dart';

part 'get_animal_by_id.dart';

part 'list_sightings_by_animal_id.dart';

part 'create_community_post.dart';







class ExampleConnector {
  
  
  CreateUserMutationVariablesBuilder createUserMutation ({required String displayName, }) {
    return CreateUserMutationVariablesBuilder(dataConnect, displayName: displayName,);
  }
  
  
  GetAnimalByIdVariablesBuilder getAnimalById ({required String id, }) {
    return GetAnimalByIdVariablesBuilder(dataConnect, id: id,);
  }
  
  
  ListSightingsByAnimalIdVariablesBuilder listSightingsByAnimalId ({required String animalId, }) {
    return ListSightingsByAnimalIdVariablesBuilder(dataConnect, animalId: animalId,);
  }
  
  
  CreateCommunityPostVariablesBuilder createCommunityPost ({required String content, }) {
    return CreateCommunityPostVariablesBuilder(dataConnect, content: content,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'wildanimals',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
