; Auto-generated. Do not edit!


(cl:in-package semantic_octomap-msg)


;//! \htmlinclude LE.msg.html

(cl:defclass <LE> (roslisp-msg-protocol:ros-message)
  ((le
    :reader le
    :initarg :le
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass LE (<LE>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LE>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LE)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name semantic_octomap-msg:<LE> is deprecated: use semantic_octomap-msg:LE instead.")))

(cl:ensure-generic-function 'le-val :lambda-list '(m))
(cl:defmethod le-val ((m <LE>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader semantic_octomap-msg:le-val is deprecated.  Use semantic_octomap-msg:le instead.")
  (le m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LE>) ostream)
  "Serializes a message object of type '<LE>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'le))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'le))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LE>) istream)
  "Deserializes a message object of type '<LE>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'le) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'le)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LE>)))
  "Returns string type for a message object of type '<LE>"
  "semantic_octomap/LE")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LE)))
  "Returns string type for a message object of type 'LE"
  "semantic_octomap/LE")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LE>)))
  "Returns md5sum for a message object of type '<LE>"
  "7f1dfc877790d0a86aa16ab563eec916")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LE)))
  "Returns md5sum for a message object of type 'LE"
  "7f1dfc877790d0a86aa16ab563eec916")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LE>)))
  "Returns full string definition for message of type '<LE>"
  (cl:format cl:nil "#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LE)))
  "Returns full string definition for message of type 'LE"
  (cl:format cl:nil "#~%float64[] le~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LE>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'le) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LE>))
  "Converts a ROS message object to a list"
  (cl:list 'LE
    (cl:cons ':le (le msg))
))
