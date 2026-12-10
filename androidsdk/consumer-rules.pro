# Rules applied to apps that use this library with R8 / minification enabled.

# The API models are (de)serialised with Gson by reflection, and most of their fields have no
# @SerializedName, so R8 must not rename or remove them or the JSON keys change.
-keep class co.dfns.androidsdk.model.** { *; }

# Gson reads generic field types (List<T>) and @SerializedName at runtime.
-keepattributes Signature, *Annotation*
