;; Auto-generated. Do not edit!


(when (boundp 'semantic_octomap::RayRLE)
  (if (not (find-package "SEMANTIC_OCTOMAP"))
    (make-package "SEMANTIC_OCTOMAP"))
  (shadow 'RayRLE (find-package "SEMANTIC_OCTOMAP")))
(unless (find-package "SEMANTIC_OCTOMAP::RAYRLE")
  (make-package "SEMANTIC_OCTOMAP::RAYRLE"))

(in-package "ROS")
;;//! \htmlinclude RayRLE.msg.html


(defclass semantic_octomap::RayRLE
  :super ros::object
  :slots (_le_list ))

(defmethod semantic_octomap::RayRLE
  (:init
   (&key
    ((:le_list __le_list) ())
    )
   (send-super :init)
   (setq _le_list __le_list)
   self)
  (:le_list
   (&rest __le_list)
   (if (keywordp (car __le_list))
       (send* _le_list __le_list)
     (progn
       (if __le_list (setq _le_list (car __le_list)))
       _le_list)))
  (:serialization-length
   ()
   (+
    ;; semantic_octomap/LE[] _le_list
    (apply #'+ (send-all _le_list :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; semantic_octomap/LE[] _le_list
     (write-long (length _le_list) s)
     (dolist (elem _le_list)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; semantic_octomap/LE[] _le_list
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _le_list (let (r) (dotimes (i n) (push (instance semantic_octomap::LE :init) r)) r))
     (dolist (elem- _le_list)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get semantic_octomap::RayRLE :md5sum-) "3b33ca57e75366e88eda2a5174656656")
(setf (get semantic_octomap::RayRLE :datatype-) "semantic_octomap/RayRLE")
(setf (get semantic_octomap::RayRLE :definition-)
      "#
semantic_octomap/LE[] le_list

================================================================================
MSG: semantic_octomap/LE
#
float64[] le

")



(provide :semantic_octomap/RayRLE "3b33ca57e75366e88eda2a5174656656")


