;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form

(ns CommandFormColors)

(JR/register 'CommandFormColors nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (CommandFormColors/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :textBasicColor nil)
  (JR/fdefault this :buttonBasicColor nil)
  (JR/fdefault this :selectedButtonBasicColor nil)
    (JR/fset this :textBasicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR))
    (JR/fset this :buttonBasicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR))
    (JR/fset this :selectedButtonBasicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (CommandFormColors/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'CommandFormColors)] (jinit_0 o) o))

    
(defn jm_set_3 [this p_textBasicColor p_buttonBasicColor p_selectedButtonBasicColor]
  (let [ l_textBasicColor p_textBasicColor l_buttonBasicColor p_buttonBasicColor l_selectedButtonBasicColor p_selectedButtonBasicColor]
        (JR/fset this :textBasicColor l_textBasicColor)
        (JR/fset this :buttonBasicColor l_buttonBasicColor)
        (JR/fset this :selectedButtonBasicColor l_selectedButtonBasicColor)))
(JR/signature 'CommandFormColors :jm_set_3 "Lorg/allbinary/graphics/color/BasicColor;Lorg/allbinary/graphics/color/BasicColor;Lorg/allbinary/graphics/color/BasicColor;" 'jm_set_3)

    
(defn jm_isSet_0 [this]
  (let []
        (not (JR/eq (JR/fget this :textBasicColor) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR)))))

    
(defn jm_getTextBasicColor_0 [this]
  (let []
        (JR/fget this :textBasicColor)))

    
(defn jm_getButtonBasicColor_0 [this]
  (let []
        (JR/fget this :buttonBasicColor)))

    
(defn jm_getSelectedButtonBasicColor_0 [this]
  (let []
        (JR/fget this :selectedButtonBasicColor)))


