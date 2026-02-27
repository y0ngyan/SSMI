; Auto-generated. Do not edit!


(cl:in-package semantic_octomap-msg)


;//! \htmlinclude RayRLE.msg.html

(cl:defclass <RayRLE> (roslisp-msg-protocol:ros-message)
  ((le_list
    :reader le_list
    :initarg :le_list
    :type (cl:vector semantic_octomap-msg:LE)
   :initform (cl:make-array 0 :element-type 'semantic_octomap-msg:LE :initial-element (cl:make-instance 'semantic_octomap-msg:LE))))
)

(cl:defclass RayRLE (<RayRLE>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RayRLE>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RayRLE)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name semantic_octomap-msg:<RayRLE> is deprecated: use semantic_octomap-msg:RayRLE instead.")))

(cl:ensure-generic-function 'le_list-val :lambda-list '(m))
(cl:defmethod le_list-val ((m <RayRLE>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader semantic_octomap-msg:le_list-val is deprecated.  Use semantic_octomap-msg:le_list instead.")
  (le_list m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RayRLE>) ostream)
  "Serializes a message object of type '<RayRLE>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'le_list))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'le_list))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RayRLE>) istream)
  "Deserializes a message object of type '<RayRLE>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'le_list) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'le_list)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'semantic_octomap-msg:LE))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RayRLE>)))
  "Returns string type for a message object of type '<RayRLE>"
  "semantic_octomap/RayRLE")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RayRLE)))
  "Returns string type for a message object of type 'RayRLE"
  "semantic_octomap/RayRLE")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RayRLE>)))
  "Returns md5sum for a message object of type '<RayRLE>"
  "3b33ca57e75366e88eda2a5174656656")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RayRLE)))
  "Returns md5sum for a message object of type 'RayRLE"
  "3b33ca57e75366e88eda2a5174656656")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RayRLE>)))
  "Returns full string definition for message of type '<RayRLE>"
  (cl:format cl:nil "#~%semantic_octomap/LE[] le_list~%~%================================================================================~%MSG: semantic_octomap/LE~%#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RayRLE)))
  "Returns full string definition for message of type 'RayRLE"
  (cl:format cl:nil "#~%semantic_octomap/LE[] le_list~%~%================================================================================~%MSG: semantic_octomap/LE~%#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RayRLE>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'le_list) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RayRLE>))
  "Converts a ROS message object to a list"
  (cl:list 'RayRLE
    (cl:cons ':le_list (le_list msg))
))
