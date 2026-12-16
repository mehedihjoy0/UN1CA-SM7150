if [[ "$BUILD_TYPE" == "-decrypted" ]]; then
	LOG "- Disabling force encryption"
	EVAL "sed -i -E 's/^([^#].*?)fileencryption=[^,]*(.*)$/# &\n\1encryptable\2/' \
	      \"$WORK_DIR/vendor/etc/fstab.\"*\"\""
	
	LOG "- Removing frp props"
	SET_PROP "product" "ro.frp.pst" --delete
	SET_PROP "vendor" "ro.frp.pst" --delete
else
	LOG "- Enabling V2 encryption"
	EVAL "sed -i \"/[[:space:]]\/data[[:space:]]/ s|fileencryption=ice|fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized,keydirectory=/metadata/vold/metadata_encryption,sysfs_path=/sys/devices/platform/soc/1d84000.ufshc|g\" \
	      \"$WORK_DIR/vendor/etc/fstab.\"*\"\""
    SET_PROP "vendor" "ro.crypto.dm_default_key.options_format.version" "2"
	SET_PROP "vendor" "ro.crypto.volume.metadata.method" "dm-default-key"
	SET_PROP "vendor" "ro.crypto.volume.options" "::v2"
fi