;; Auto-generated. Do not edit!


(when (boundp 'semantic_octomap::LE)
  (if (not (find-package "SEMANTIC_OCTOMAP"))
    (make-package "SEMANTIC_OCTOMAP"))
  (shadow 'LE (find-package "SEMANTIC_OCTOMAP")))
(unless (find-package "SEMANTIC_OCTOMAP::LE")
  (make-package "SEMANTIC_OCTOMAP::LE"))

(in-package "ROS")
;;//! \htmlinclude LE.msg.html


(defclass semantic_octomap::LE
  :super ros::object
  :slots (_le ))

(defmethod semantic_octomap::LE
  (:init
   (&key
    ((:le __le) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _le __le)
   self)
  (:le
   (&optional __le)
   (if __le (setq _le __le)) _le)
  (:serialization-length
   ()
   (+
    ;; float64[] _le
    (* 8    (length _le)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[] _le
     (write-long (length _le) s)
     (dotimes (i (length _le))
       (sys::poke (elt _le i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[] _le
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _le (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _le i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(setf (get semantic_octomap::LE :md5sum-) "7f1dfc877790d0a86aa16ab563eec916")
(setf (get semantic_octomap::LE :datatype-) "semantic_octomap/LE")
(setf (get semantic_octomap::LE :definition-)
      "#
float64[] le

")



(provide :semantic_octomap/LE "7f1dfc877790d0a86aa16ab563eec916")


