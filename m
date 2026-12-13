Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197408;
	b=D5C61HEtBivQqCKh4Q+Q5N2lPlux1gN2xUNlIvpkwX2ZVWC/EtuX7YIZe+4NVI//mV+1
	 eQudnmjoFEthVTpnuuy9Hk0O+GHKPfLx/RkRaEjQ1rMBClsvayXWV5YK7ZjHTz18jkZ2l
	 4Xc6GIFgNehRoV/BzDuqt8w0hyd4d98o0i4E1hBsXtY4rcuJOqYWMEw+wq4kREzn1GRRC
	 8z8M3NpAyjcuH7dYb5DNoDLgjpfN8Kf7w2dALBftmTdu5KF7Phrqzx/n9ZZxLIiR8oF60
	 xcN6w+V3/yP2frEPdVzOZ98GxGpk/qiFWAjoRlXCtRXKUBFZdr6UpJz8SyGorNvYxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cw/PrkTtw1t/gQYKoYbYd9P+gFxfwOj25ZHdl4Gipfc=;
	b=NYcnPzecWR8IlX809GRG91BwFOYCrhxn7Hf4aQqmDOHRsBYbeoMDRcy9bqb1qDR1Kmgf
	 4DLq6n9nxOb3e6KvIP4EgP+45ZxwtEd0ZXNK53qWpTXKr7oaNjbqwgkEJ8kP1qTm/EdGV
	 29BQ+GLTEKInd3RVi49bG7HgEVImRWWBHziX2PGxMNQEk4IvAkv7fZz+u3pqfzD38bicd
	 5nqIQXNboIbF8pzZMHLS62Dycip0M3PZ0s8qX7LHxyrR98ukckRwEZGWIouPZt0YMPdP2
	 p0BMnbraIGRxCyK59ZEOSriEzB9CPsRjQZ87bYK4+xk0lP31GCEei+yhMzmk3fyqvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE56rNMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BBF606A684;
	Sun, 13 Dec 2026 21:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE56rNMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6F91F0156D;
	Sun, 13 Dec 2026 21:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197408;
	bh=Cw/PrkTtw1t/gQYKoYbYd9P+gFxfwOj25ZHdl4Gipfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jE56rNMjV5WOwWGN3KoyXQlqy4avgMhpMK8mwsNnSyy6oiw/eyn2hv0UZ4qQoDz9Z
	 sAguqdypl3nrpFsX+5d4rd/nu4s5hLfWCtLn7v2dv3vpzlLsLIvWhk0QTRDofP4O3Y
	 NY2wDd/DgkVW1aEu0BshGN/wYscB0KNIGuJq96qJIKbd0eE15kxuJKDldtjQbZTR8n
	 7K+b/PC+0f5QWNYna2B6Vusy7AwhyM2v50p4Ob6/KO6rlfezphfrdKFIk+WOn7kAGB
	 xGYnNBsujt9eLipdvuUEiHV/UWI/c3xIbk+OU2014SA2maeoRcS0Z4dMoXMn/a+bRZ
	 ycdkkO1eLKgYg==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 5/8] fstests: unify the upper fs config override entry point
Date: Mon, 14 Dec 2026 05:29:39 +0800
Message-ID: <20261213212955.3854161-5-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214052942.3854084-1-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214052942.3854084-1-zlang@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Generalize the overlayfs-specific config override into a unified
entry point for upper-layer filesystems, driven by the (FSTYP,
BASE_FSTYP) state machine added in the previous patch.

  - _upper_config_dispatch(): per-fs config override dispatch table,
    keyed by base fs mode.  In legacy mode, an upper fs without a
    per-fs handler is left as-is (the configured source is used
    directly); modern mode requires a per-fs override handler.
  - _base_fs_mode_supported(): check whether the determined mode is
    supported by the current upper fs.  Legacy mode is supported by
    any upper fs, whereas modern mode is supported only by
    filesystems with a per-fs override handler.
  - _upper_config_override(): called after each config section (or a
    single config) is parsed.  It re-applies an upper fs type
    requested via --fs if a config section redefined FSTYP (making
    the section's fs type the base fs type), clears stale BASE_*
    leftovers from a previous section, and dispatches to the per-fs
    override function (_overlay_config_override for now).  An
    unsupported modern mode fails early, before any test is run.
  - _upper_config_restore(): called before the next config section
    is parsed to restore the variables overridden for an upper fs,
    replacing the FSTYP == overlay checks in get_next_config().
  - check: save the --fs requested type in FSTYP_REQUESTED instead
    of special-casing overlayfs, and retire the OVERLAY flag.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 check         |  15 +++--
 common/config | 159 ++++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 149 insertions(+), 25 deletions(-)

diff --git a/check b/check
index 0e4a4ab6..69fa429c 100755
--- a/check
+++ b/check
@@ -403,14 +403,13 @@ parse_check_args()
 	while [ $# -gt 0 ]; do
 		case "$1" in
 		--fs)
-			if [ "$2" == "overlay" ];then
-				[ "$FSTYP" == overlay ] || \
-					export BASE_FSTYP="$FSTYP"
-				FSTYP=overlay
-				export OVERLAY=true
-			else
-				FSTYP="$2"
-			fi
+			# Save the requested fs type.  It is re-applied after each
+			# config section is parsed (see _upper_config_override in
+			# common/config), so that when testing an upper fs, the
+			# fs type of the parsed section becomes the base fs type.
+			export FSTYP_REQUESTED="$2"
+			[ "$FSTYP" == "$2" ] || export BASE_FSTYP="$FSTYP"
+			FSTYP="$2"
 			shift
 			;;
 		--udiff)
diff --git a/common/config b/common/config
index 172f2ad4..0eb35296 100644
--- a/common/config
+++ b/common/config
@@ -753,6 +753,137 @@ _is_base_fs_managed()
 	[ "$(_base_fs_mode)" == "modern" ]
 }
 
+# The per-fs config override dispatch table, keyed by the base fs
+# mode.
+#
+# $1 is either "override" or "restore", $2 is the mode (legacy|modern).
+_upper_config_dispatch()
+{
+	local op=$1
+	local mode=$2
+
+	case "$mode" in
+	modern)
+		case "$FSTYP" in
+		overlay)
+			if [ "$op" == "override" ]; then
+				_overlay_config_override
+			else
+				_overlay_config_restore
+			fi
+			;;
+		esac
+		;;
+	legacy)
+		case "$FSTYP" in
+		overlay)
+			if [ "$op" == "override" ]; then
+				_overlay_config_override
+			else
+				_overlay_config_restore
+			fi
+			;;
+		*)
+			# legacy mode is supported by any upper fs without
+			# a per-fs handler - the configured source is used
+			# as-is, nothing to do
+			;;
+		esac
+		;;
+	esac
+}
+
+# Returns success if the current upper fs supports the given base fs
+# config mode ($1 = none|legacy|modern).  Legacy mode is supported by
+# any upper fs (see the dispatch table above), modern mode only by
+# filesystems with a per-fs override handler.  Keep the modern fs list
+# in sync with _upper_config_dispatch.
+_base_fs_mode_supported()
+{
+	local mode=$1
+
+	case "$mode" in
+	none)
+		# no base fs is involved at all
+		return 0
+		;;
+	legacy)
+		return 0
+		;;
+	modern)
+		case "$FSTYP" in
+		overlay)
+			return 0
+			;;
+		esac
+		return 1
+		;;
+	esac
+	return 1
+}
+
+# Unified entry point for the upper fs config override, called after
+# the config (or each config section) has been parsed and the
+# mandatory variables validated, before running any test.
+#
+# Re-applies a user requested --fs type (FSTYP_REQUESTED) after a
+# config section may have redefined FSTYP, clears stale BASE_*
+# leftovers and dispatches to the per-fs override function.  See
+# _base_fs_mode for the full state machine and
+# _upper_config_dispatch for the per-fs support matrix.
+_upper_config_override()
+{
+	local mode
+
+	# When the user requested an upper fs via --fs, the fs  type of the
+	# parsed config section becomes the base fs type.
+	if [ -n "$FSTYP_REQUESTED" ] && _is_upper_fs "$FSTYP_REQUESTED" && \
+	   [ "$FSTYP" != "$FSTYP_REQUESTED" ]; then
+		export BASE_FSTYP="$FSTYP"
+		export FSTYP="$FSTYP_REQUESTED"
+	fi
+
+	mode=`_base_fs_mode`
+	if [ "$mode" == "invalid" ]; then
+		# FSTYP == BASE_FSTYP means the config declared a base fs
+		# of the same type as the upper fs (self-nesting), which
+		# cannot be made sense of; fail instead of silently
+		# reinterpreting the config as legacy mode.
+		_is_upper_fs && [ "$BASE_FSTYP" == "$FSTYP" ] && \
+			_fatal "base fs $BASE_FSTYP cannot be the same as upper fs $FSTYP"
+		# Stale BASE_* leftovers (e.g. from a previous config section),
+		# clear them and re-evaluate the mode.
+		unset BASE_FSTYP BASE_TEST_DEV BASE_TEST_DIR BASE_SCRATCH_DEV \
+		      BASE_SCRATCH_MNT BASE_MOUNT_OPTIONS
+		mode=`_base_fs_mode`
+	fi
+
+	case "$mode" in
+	modern|legacy)
+		# Fail early, before any test is run, if the determined
+		# mode is not supported by the current upper fs
+		_base_fs_mode_supported $mode || \
+			_fatal "base fs $mode mode is not supported for $FSTYP"
+		_upper_config_dispatch override $mode
+		;;
+	none)
+		;;
+	esac
+}
+
+# Unified restore entry point, called before the next config section
+# is parsed to restore the vars overridden for an upper fs.
+_upper_config_restore()
+{
+	local mode=`_base_fs_mode`
+
+	case "$mode" in
+	modern|legacy)
+		_upper_config_dispatch restore $mode
+		;;
+	esac
+}
+
 # On check --fs overlay, for the non multi section config case, this
 # function is called on every test, before init_rc().
 # When SCRATCH/TEST_* vars are defined in config file, config file
@@ -817,7 +948,6 @@ _overlay_config_override()
 
 _overlay_config_restore()
 {
-	export OVERLAY=true
 	[ -z "$BASE_FSTYP" ] || export FSTYP=$BASE_FSTYP
 	[ -z "$BASE_TEST_DEV" ] || export TEST_DEV=$BASE_TEST_DEV
 	[ -z "$BASE_TEST_DIR" ] || export TEST_DIR=$BASE_TEST_DIR
@@ -854,14 +984,12 @@ get_next_config() {
 		return 0
 	fi
 
-	# We might have overriden FSTYP and TEST/SCRATCH vars with overlay values
-	# in the previous section, so restore them to original values stored in
-	# BASE_*.
+	# We might have overridden FSTYP and TEST/SCRATCH vars with upper fs
+	# values in the previous section, so restore them to original values
+	# stored in BASE_*.
 	# We need to do this *before* old FSTYP and MOUNT_OPTIONS are recorded
 	# and *before* SCRATCH_DEV and MOUNT_OPTIONS are unset
-	if [ "$FSTYP" == "overlay" ]; then
-		_overlay_config_restore
-	fi
+	_upper_config_restore
 
 	local OLD_FSTYP=$FSTYP
 	local OLD_MOUNT_OPTIONS=$MOUNT_OPTIONS
@@ -956,13 +1084,13 @@ get_next_config() {
 		_check_device SCRATCH_LOGDEV optional $SCRATCH_LOGDEV
 	fi
 
-	# Override FSTYP from config when running ./check --fs overlay
-	# and maybe override base fs TEST/SCRATCH_DEV with overlay base dirs.
+	# Normalize the config state for upper fs testing, possibly
+	# overriding FSTYP from config when running ./check --fs <upper>
+	# and possibly overriding base fs TEST/SCRATCH_DEV with upper fs
+	# base dirs.
 	# We need to do this *after* default mount options are set by base FSTYP
 	# and *after* SCRATCH_DEV is deduced from SCRATCH_DEV_POOL
-	if [ "$OVERLAY" == "true" -o "$FSTYP" == "overlay" ]; then
-		_overlay_config_override
-	fi
+	_upper_config_override
 }
 
 if [ -z "$CONFIG_INCLUDED" ]; then
@@ -991,11 +1119,8 @@ else
 	export TEST_DIR=`_canonicalize_mountpoint TEST_DIR $TEST_DIR`
 	export SCRATCH_MNT=`_canonicalize_mountpoint SCRATCH_MNT $SCRATCH_MNT`
 
-	# Override FSTYP from config when running ./check --fs overlay
-	# and maybe override base fs TEST/SCRATCH_DEV with overlay base dirs
-	if [ "$OVERLAY" == "true" -o "$FSTYP" == "overlay" ]; then
-		_overlay_config_override
-	fi
+	# Normalize the config state for upper fs testing (see above)
+	_upper_config_override
 fi
 
 _canonicalize_devices
-- 
2.56.0

