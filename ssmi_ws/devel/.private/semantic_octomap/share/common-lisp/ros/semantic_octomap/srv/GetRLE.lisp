; Auto-generated. Do not edit!


(cl:in-package semantic_octomap-srv)


;//! \htmlinclude GetRLE-request.msg.html

(cl:defclass <GetRLE-request> (roslisp-msg-protocol:ros-message)
  ((endPoints
    :reader endPoints
    :initarg :endPoints
    :type (cl:vector geometry_msgs-msg:Point)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Point :initial-element (cl:make-instance 'geometry_msgs-msg:Point)))
   (origin
    :reader origin
    :initarg :origin
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point)))
)

(cl:defclass GetRLE-request (<GetRLE-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetRLE-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetRLE-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name semantic_octomap-srv:<GetRLE-request> is deprecated: use semantic_octomap-srv:GetRLE-request instead.")))

(cl:ensure-generic-function 'endPoints-val :lambda-list '(m))
(cl:defmethod endPoints-val ((m <GetRLE-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader semantic_octomap-srv:endPoints-val is deprecated.  Use semantic_octomap-srv:endPoints instead.")
  (endPoints m))

(cl:ensure-generic-function 'origin-val :lambda-list '(m))
(cl:defmethod origin-val ((m <GetRLE-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader semantic_octomap-srv:origin-val is deprecated.  Use semantic_octomap-srv:origin instead.")
  (origin m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetRLE-request>) ostream)
  "Serializes a message object of type '<GetRLE-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'endPoints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'endPoints))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'origin) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetRLE-request>) istream)
  "Deserializes a message object of type '<GetRLE-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'endPoints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'endPoints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Point))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'origin) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetRLE-request>)))
  "Returns string type for a service object of type '<GetRLE-request>"
  "semantic_octomap/GetRLERequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetRLE-request)))
  "Returns string type for a service object of type 'GetRLE-request"
  "semantic_octomap/GetRLERequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetRLE-request>)))
  "Returns md5sum for a message object of type '<GetRLE-request>"
  "5f580505299a9e2763331c586537f94e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetRLE-request)))
  "Returns md5sum for a message object of type 'GetRLE-request"
  "5f580505299a9e2763331c586537f94e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetRLE-request>)))
  "Returns full string definition for message of type '<GetRLE-request>"
  (cl:format cl:nil "# Get the run-length encoding (RLE) of multiple rays of a pose~%geometry_msgs/Point[] endPoints~%geometry_msgs/Point origin~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetRLE-request)))
  "Returns full string definition for message of type 'GetRLE-request"
  (cl:format cl:nil "# Get the run-length encoding (RLE) of multiple rays of a pose~%geometry_msgs/Point[] endPoints~%geometry_msgs/Point origin~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetRLE-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'endPoints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'origin))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetRLE-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetRLE-request
    (cl:cons ':endPoints (endPoints msg))
    (cl:cons ':origin (origin msg))
))
;//! \htmlinclude GetRLE-response.msg.html

(cl:defclass <GetRLE-response> (roslisp-msg-protocol:ros-message)
  ((RLE_list
    :reader RLE_list
    :initarg :RLE_list
    :type (cl:vector semantic_octomap-msg:RayRLE)
   :initform (cl:make-array 0 :element-type 'semantic_octomap-msg:RayRLE :initial-element (cl:make-instance 'semantic_octomap-msg:RayRLE))))
)

(cl:defclass GetRLE-response (<GetRLE-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetRLE-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetRLE-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name semantic_octomap-srv:<GetRLE-response> is deprecated: use semantic_octomap-srv:GetRLE-response instead.")))

(cl:ensure-generic-function 'RLE_list-val :lambda-list '(m))
(cl:defmethod RLE_list-val ((m <GetRLE-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader semantic_octomap-srv:RLE_list-val is deprecated.  Use semantic_octomap-srv:RLE_list instead.")
  (RLE_list m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetRLE-response>) ostream)
  "Serializes a message object of type '<GetRLE-response>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'RLE_list))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'RLE_list))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetRLE-response>) istream)
  "Deserializes a message object of type '<GetRLE-response>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'RLE_list) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'RLE_list)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'semantic_octomap-msg:RayRLE))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetRLE-response>)))
  "Returns string type for a service object of type '<GetRLE-response>"
  "semantic_octomap/GetRLEResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetRLE-response)))
  "Returns string type for a service object of type 'GetRLE-response"
  "semantic_octomap/GetRLEResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetRLE-response>)))
  "Returns md5sum for a message object of type '<GetRLE-response>"
  "5f580505299a9e2763331c586537f94e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetRLE-response)))
  "Returns md5sum for a message object of type 'GetRLE-response"
  "5f580505299a9e2763331c586537f94e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetRLE-response>)))
  "Returns full string definition for message of type '<GetRLE-response>"
  (cl:format cl:nil "semantic_octomap/RayRLE[] RLE_list~%~%~%================================================================================~%MSG: semantic_octomap/RayRLE~%#~%semantic_octomap/LE[] le_list~%~%================================================================================~%MSG: semantic_octomap/LE~%#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetRLE-response)))
  "Returns full string definition for message of type 'GetRLE-response"
  (cl:format cl:nil "semantic_octomap/RayRLE[] RLE_list~%~%~%================================================================================~%MSG: semantic_octomap/RayRLE~%#~%semantic_octomap/LE[] le_list~%~%================================================================================~%MSG: semantic_octomap/LE~%#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetRLE-response>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'RLE_list) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetRLE-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetRLE-response
    (cl:cons ':RLE_list (RLE_list msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetRLE)))
  'GetRLE-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetRLE)))
  'GetRLE-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetRLE)))
  "Returns string type for a service object of type '<GetRLE>"
  "semantic_octomap/GetRLE")