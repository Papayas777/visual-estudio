{
  "resourceType": "GMRoom",
  "resourceVersion": "1.0",
  "name": "rm_echoes",
  "creationCodeFile": "",
  "inheritCode": false,
  "inheritCreationOrder": false,
  "instanceCreationOrder": [
    {
      "name": "inst_game",
      "path": "rooms/rm_echoes/InstanceCreationCode_inst_game.gml"
    }
  ],
  "roomSettings": {
    "resourceVersion": "1.0",
    "viewportWidth": 960,
    "viewportHeight": 540,
    "downloadSpeed": 0,
    "persistent": false
  },
  "roomSize": {
    "width": 960,
    "height": 540
  },
  "views": [],
  "layers": [
    {
      "resourceType": "GMLayer",
      "resourceVersion": "1.0",
      "name": "Instances",
      "depth": 0,
      "effectEnabled": true,
      "effectType": null,
      "effectProperties": [],
      "instances": [
        {
          "resourceType": "GMIoTInstance",
          "resourceVersion": "1.0",
          "name": "inst_game",
          "objectId": {
            "name": "obj_game",
            "path": "objects/obj_game/obj_game.yy"
          },
          "properties": [],
          "x": 0,
          "y": 0,
          "rotation": 0,
          "scaleX": 1,
          "scaleY": 1,
          "imageSpeed": 1,
          "imageIndex": 0
        }
      ],
      "visible": true,
      "inheritLayerDepth": false,
      "inheritLayerOpacity": false,
      "inheritLayerVisible": false,
      "inheritSubLayers": false,
      "inheritEffect": false,
      "inheritEffectProperties": false,
      "hierarchyFrozen": false,
      "userdefined": false
    }
  ],
  "sequenceId": null,
  "parentRoom": null,
  "parentRoomId": null,
  "viewsEnabled": false,
  "layersEnabled": true,
  "objectId": null,
  "parent": {
    "name": "rm_echoes",
    "path": "rooms/rm_echoes/rm_echoes.yy"
  }
}
