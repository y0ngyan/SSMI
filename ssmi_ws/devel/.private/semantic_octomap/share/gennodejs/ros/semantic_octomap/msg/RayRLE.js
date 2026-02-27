// Auto-generated. Do not edit!

// (in-package semantic_octomap.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let LE = require('./LE.js');

//-----------------------------------------------------------

class RayRLE {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.le_list = null;
    }
    else {
      if (initObj.hasOwnProperty('le_list')) {
        this.le_list = initObj.le_list
      }
      else {
        this.le_list = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RayRLE
    // Serialize message field [le_list]
    // Serialize the length for message field [le_list]
    bufferOffset = _serializer.uint32(obj.le_list.length, buffer, bufferOffset);
    obj.le_list.forEach((val) => {
      bufferOffset = LE.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RayRLE
    let len;
    let data = new RayRLE(null);
    // Deserialize message field [le_list]
    // Deserialize array length for message field [le_list]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.le_list = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.le_list[i] = LE.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.le_list.forEach((val) => {
      length += LE.getMessageSize(val);
    });
    return length + 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'semantic_octomap/RayRLE';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3b33ca57e75366e88eda2a5174656656';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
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
    const resolved = new RayRLE(null);
    if (msg.le_list !== undefined) {
      resolved.le_list = new Array(msg.le_list.length);
      for (let i = 0; i < resolved.le_list.length; ++i) {
        resolved.le_list[i] = LE.Resolve(msg.le_list[i]);
      }
    }
    else {
      resolved.le_list = []
    }

    return resolved;
    }
};

module.exports = RayRLE;
