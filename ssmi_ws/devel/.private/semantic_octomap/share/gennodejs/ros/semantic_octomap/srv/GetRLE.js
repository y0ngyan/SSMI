// Auto-generated. Do not edit!

// (in-package semantic_octomap.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

let RayRLE = require('../msg/RayRLE.js');

//-----------------------------------------------------------

class GetRLERequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.endPoints = null;
      this.origin = null;
    }
    else {
      if (initObj.hasOwnProperty('endPoints')) {
        this.endPoints = initObj.endPoints
      }
      else {
        this.endPoints = [];
      }
      if (initObj.hasOwnProperty('origin')) {
        this.origin = initObj.origin
      }
      else {
        this.origin = new geometry_msgs.msg.Point();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetRLERequest
    // Serialize message field [endPoints]
    // Serialize the length for message field [endPoints]
    bufferOffset = _serializer.uint32(obj.endPoints.length, buffer, bufferOffset);
    obj.endPoints.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Point.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [origin]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.origin, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetRLERequest
    let len;
    let data = new GetRLERequest(null);
    // Deserialize message field [endPoints]
    // Deserialize array length for message field [endPoints]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.endPoints = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.endPoints[i] = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [origin]
    data.origin = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 24 * object.endPoints.length;
    return length + 28;
  }

  static datatype() {
    // Returns string type for a service object
    return 'semantic_octomap/GetRLERequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '1f9743cbd0c00cc5dda727cf867f829f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Get the run-length encoding (RLE) of multiple rays of a pose
    geometry_msgs/Point[] endPoints
    geometry_msgs/Point origin
    
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GetRLERequest(null);
    if (msg.endPoints !== undefined) {
      resolved.endPoints = new Array(msg.endPoints.length);
      for (let i = 0; i < resolved.endPoints.length; ++i) {
        resolved.endPoints[i] = geometry_msgs.msg.Point.Resolve(msg.endPoints[i]);
      }
    }
    else {
      resolved.endPoints = []
    }

    if (msg.origin !== undefined) {
      resolved.origin = geometry_msgs.msg.Point.Resolve(msg.origin)
    }
    else {
      resolved.origin = new geometry_msgs.msg.Point()
    }

    return resolved;
    }
};

class GetRLEResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.RLE_list = null;
    }
    else {
      if (initObj.hasOwnProperty('RLE_list')) {
        this.RLE_list = initObj.RLE_list
      }
      else {
        this.RLE_list = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GetRLEResponse
    // Serialize message field [RLE_list]
    // Serialize the length for message field [RLE_list]
    bufferOffset = _serializer.uint32(obj.RLE_list.length, buffer, bufferOffset);
    obj.RLE_list.forEach((val) => {
      bufferOffset = RayRLE.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GetRLEResponse
    let len;
    let data = new GetRLEResponse(null);
    // Deserialize message field [RLE_list]
    // Deserialize array length for message field [RLE_list]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.RLE_list = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.RLE_list[i] = RayRLE.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.RLE_list.forEach((val) => {
      length += RayRLE.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'semantic_octomap/GetRLEResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'daf7433c587ce4edcc82ee2b3fed56bd';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    semantic_octomap/RayRLE[] RLE_list
    
    
    ================================================================================
    MSG: semantic_octomap/RayRLE
    #
    semantic_octomap/LE[] le_list
    
    ================================================================================
    MSG: semantic_octomap/LE
    #
    float64[] le
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GetRLEResponse(null);
    if (msg.RLE_list !== undefined) {
      resolved.RLE_list = new Array(msg.RLE_list.length);
      for (let i = 0; i < resolved.RLE_list.length; ++i) {
        resolved.RLE_list[i] = RayRLE.Resolve(msg.RLE_list[i]);
      }
    }
    else {
      resolved.RLE_list = []
    }

    return resolved;
    }
};

module.exports = {
  Request: GetRLERequest,
  Response: GetRLEResponse,
  md5sum() { return '5f580505299a9e2763331c586537f94e'; },
  datatype() { return 'semantic_octomap/GetRLE'; }
};
