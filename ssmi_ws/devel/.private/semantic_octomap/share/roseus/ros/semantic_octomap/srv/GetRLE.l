;; Auto-generated. Do not edit!


(when (boundp 'semantic_octomap::GetRLE)
  (if (not (find-package "SEMANTIC_OCTOMAP"))
    (make-package "SEMANTIC_OCTOMAP"))
  (shadow 'GetRLE (find-package "SEMANTIC_OCTOMAP")))
(unless (find-package "SEMANTIC_OCTOMAP::GETRLE")
  (make-package "SEMANTIC_OCTOMAP::GETRLE"))
(unless (find-package "SEMANTIC_OCTOMAP::GETRLEREQUEST")
  (make-package "SEMANTIC_OCTOMAP::GETRLEREQUEST"))
(unless (find-package "SEMANTIC_OCTOMAP::GETRLERESPONSE")
  (make-package "SEMANTIC_OCTOMAP::GETRLERESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass semantic_octomap::GetRLERequest
  :super ros::object
  :slots (_endPoints _origin ))

(defmethod semantic_octomap::GetRLERequest
  (:init
   (&key
    ((:endPoints __endPoints) ())
    ((:origin __origin) (instance geometry_msgs::Point :init))
    )
   (send-super :init)
   (setq _endPoints __endPoints)
   (setq _origin __origin)
   self)
  (:endPoints
   (&rest __endPoints)
   (if (keywordp (car __endPoints))
       (send* _endPoints __endPoints)
     (progn
       (if __endPoints (setq _endPoints (car __endPoints)))
       _endPoints)))
  (:origin
   (&rest __origin)
   (if (keywordp (car __origin))
       (send* _origin __origin)
     (progn
       (if __origin (setq _origin (car __origin)))
       _origin)))
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Point[] _endPoints
    (apply #'+ (send-all _endPoints :serialization-length)) 4
    ;; geometry_msgs/Point _origin
    (send _origin :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Point[] _endPoints
     (write-long (length _endPoints) s)
     (dolist (elem _endPoints)
       (send elem :serialize s)
       )
     ;; geometry_msgs/Point _origin
       (send _origin :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Point[] _endPoints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endPoints (let (r) (dotimes (i n) (push (instance geometry_msgs::Point :init) r)) r))
     (dolist (elem- _endPoints)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; geometry_msgs/Point _origin
     (send _origin :deserialize buf ptr-) (incf ptr- (send _origin :serialization-length))
   ;;
   self)
  )

(defclass semantic_octomap::GetRLEResponse
  :super ros::object
  :slots (_RLE_list ))

(defmethod semantic_octomap::GetRLEResponse
  (:init
   (&key
    ((:RLE_list __RLE_list) ())
    )
   (send-super :init)
   (setq _RLE_list __RLE_list)
   self)
  (:RLE_list
   (&rest __RLE_list)
   (if (keywordp (car __RLE_list))
       (send* _RLE_list __RLE_list)
     (progn
       (if __RLE_list (setq _RLE_list (car __RLE_list)))
       _RLE_list)))
  (:serialization-length
   ()
   (+
    ;; semantic_octomap/RayRLE[] _RLE_list
    (apply #'+ (send-all _RLE_list :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; semantic_octomap/RayRLE[] _RLE_list
     (write-long (length _RLE_list) s)
     (dolist (elem _RLE_list)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; semantic_octomap/RayRLE[] _RLE_list
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _RLE_list (let (r) (dotimes (i n) (push (instance semantic_octomap::RayRLE :init) r)) r))
     (dolist (elem- _RLE_list)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass semantic_octomap::GetRLE
  :super ros::object
  :slots ())

(setf (get semantic_octomap::GetRLE :md5sum-) "5f580505299a9e2763331c586537f94e")
(setf (get semantic_octomap::GetRLE :datatype-) "semantic_octomap/GetRLE")
(setf (get semantic_octomap::GetRLE :request) semantic_octomap::GetRLERequest)
(setf (get semantic_octomap::GetRLE :response) semantic_octomap::GetRLEResponse)

(defmethod semantic_octomap::GetRLERequest
  (:response () (instance semantic_octomap::GetRLEResponse :init)))

(setf (get semantic_octomap::GetRLERequest :md5sum-) "5f580505299a9e2763331c586537f94e")
(setf (get semantic_octomap::GetRLERequest :datatype-) "semantic_octomap/GetRLERequest")
(setf (get semantic_octomap::GetRLERequest :definition-)
      "# Get the run-length encoding (RLE) of multiple rays of a pose
geometry_msgs/Point[] endPoints
geometry_msgs/Point origin

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
semantic_octomap/RayRLE[] RLE_list


================================================================================
MSG: semantic_octomap/RayRLE
#
semantic_octomap/LE[] le_list

================================================================================
MSG: semantic_octomap/LE
#
float64[] le
")

(setf (get semantic_octomap::GetRLEResponse :md5sum-) "5f580505299a9e2763331c586537f94e")
(setf (get semantic_octomap::GetRLEResponse :datatype-) "semantic_octomap/GetRLEResponse")
(setf (get semantic_octomap::GetRLEResponse :definition-)
      "# Get the run-length encoding (RLE) of multiple rays of a pose
geometry_msgs/Point[] endPoints
geometry_msgs/Point origin

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
semantic_octomap/RayRLE[] RLE_list


================================================================================
MSG: semantic_octomap/RayRLE
#
semantic_octomap/LE[] le_list

================================================================================
MSG: semantic_octomap/LE
#
float64[] le
")



(provide :semantic_octomap/GetRLE "5f580505299a9e2763331c586537f94e")


