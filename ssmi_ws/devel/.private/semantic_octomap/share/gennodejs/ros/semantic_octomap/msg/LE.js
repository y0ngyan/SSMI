// Auto-generated. Do not edit!

// (in-package semantic_octomap.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class LE {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.le = null;
    }
    else {
      if (initObj.hasOwnProperty('le')) {
        this.le = initObj.le
      }
      else {
        this.le = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LE
    // Serialize message field [le]
    bufferOffset = _arraySerializer.float64(obj.le, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LE
    let len;
    let data = new LE(null);
    // Deserialize message field [le]
    data.le = _arrayDeserializer.float64(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 8 * object.le.length;
    return length + 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'semantic_octomap/LE';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '7f1dfc877790d0a86aa16ab563eec916';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    #
    float64[] le
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LE(null);
    if (msg.le !== undefined) {
      resolved.le = msg.le;
    }
    else {
      resolved.le = []
    }

    return resolved;
    }
};

module.exports = LE;
