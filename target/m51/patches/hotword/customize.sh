LOG_STEP_IN "- Removing Google Hotword Enrollment"
for f in "$WORK_DIR"/product/priv-app/HotwordEnrollment*; do
    DELETE_FROM_WORK_DIR "product" "priv-app/${f##*/}"
done
LOG_STEP_OUT