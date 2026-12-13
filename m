Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197414;
	b=Err4pRVejW9GA4vEAPO3hU/vbWSnZtwvRb8BtkUPypkKwu7OrcQOBysT7etJiL3Kbtq8
	 RIAQprQSS/K4PLYMhp5E2O+3GWBJlTalTXAT236N/Lv7DIiRKon9VZaE+twsnL6JoVb6N
	 zOFsP4uZ/WJvwkOCqA5RzXxOG/0Lt8gmcKxckzwi9PoFJlHHIPD2/T/b63Q6ao2WWAg4x
	 eTCkmQayngXCj5aIhrwvOH1Z5nq1h/oTBT4a/2ytAEuXFCfyVCaC1SIhxKqj6+IUr0x03
	 6yYkMZDHehRxDNf5VJrZIjoSj1w/efXwWxAstb6Mb4OsJbW63toTmIhlrm/zME5Pc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uaKPWHlXIcN9JFWsmf2lR0bIZ2lGkP+9lHKShjjBZHc=;
	b=VYfroKyTDteexhiUgf+f+CiJV3MiCJjY5IA/kViM8Hty7pby9L4XK1yT04AYo7cAbVQy
	 BruyyqBfoxGLV7lDJZ4TtSB2hXCdfEjY+Jrpmbrm5Hrtdd2byvcECQCP366C23d8QIkdy
	 GOzuBejPRUjabnaEYj/CxfoglF+pPb0G5NbYlDHk+i19FmqjYqolv+cJPuC3a8LmgloOp
	 pubgUsPZYkPYjxGK6heWfKU4DwgI/XUAauJCr8Hqb83TlQlzAHWHPM12UurO9pU3cWWeW
	 +rm4SSk+nIJu9UcBt3PIht7i0nQB1IWfhmPe4EWL7YzLpkQ7vzPgmZH80v3ErZ7l8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDhHUEaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE00606A680;
	Sun, 13 Dec 2026 21:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDhHUEaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA4A1F01822;
	Sun, 13 Dec 2026 21:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197413;
	bh=uaKPWHlXIcN9JFWsmf2lR0bIZ2lGkP+9lHKShjjBZHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QDhHUEaKHjcGpBnyKbPPCZatvxAp4e4esfLEENb0oZI4LYaYesqVwavxvsi2+R0/1
	 9jmhv72NFFzexigUkyH3m7Q4Z2HDTo7E+TwoWwG2yNQM2gn05PtCYQMt2bV8eGsUqK
	 /FxnifazkAQpiku0E7Ry7ZoCCbX6Xgn0yLNVHYE/dp0ojw8nxVe65Z/b0Tf2xX3Uwh
	 M1+UTi+AMcC98MBhokCSQYXYFYNwq4GwITLXCsyCFj7ac74K1APoVVuZESNFDwDQ+z
	 WRZCubN04DZjWNV8dGCZsEc50jknpvzHWV3EcG08+yf3a92o5VZIbpsulCmgCRYdOo
	 KH1QHh1PkhtuQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 7/8] check, common/config: derive BASE_FSTYP in a single place
Date: Mon, 14 Dec 2026 05:29:41 +0800
Message-ID: <20261213212955.3854161-7-zlang@kernel.org>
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

BASE_FSTYP was previously derived from FSTYP in two places: check
saved the pre-parse FSTYP into BASE_FSTYP when handling --fs, and
_upper_config_override() overrode it with the fs type of the parsed
config section.

Consolidate this logic in _upper_config_override(): the fs type of
the parsed config section becomes BASE_FSTYP for an upper fs
requested via --fs, and if nothing else provided a base fs type,
probe TEST_DEV with blkid as a last resort.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 check         |  1 -
 common/config | 10 ++++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/check b/check
index 69fa429c..7507bda1 100755
--- a/check
+++ b/check
@@ -408,7 +408,6 @@ parse_check_args()
 			# common/config), so that when testing an upper fs, the
 			# fs type of the parsed section becomes the base fs type.
 			export FSTYP_REQUESTED="$2"
-			[ "$FSTYP" == "$2" ] || export BASE_FSTYP="$FSTYP"
 			FSTYP="$2"
 			shift
 			;;
diff --git a/common/config b/common/config
index 4c9c9b16..5d23f3c2 100644
--- a/common/config
+++ b/common/config
@@ -835,14 +835,20 @@ _upper_config_override()
 {
 	local mode
 
-	# When the user requested an upper fs via --fs, the fs  type of the
-	# parsed config section becomes the base fs type.
+	# Derive BASE_FSTYP for an upper fs requested via --fs.  This is the
+	# single place that derives BASE_FSTYP from FSTYP: the fs type of the
+	# parsed config (section) becomes the base fs type.
 	if [ -n "$FSTYP_REQUESTED" ] && _is_upper_fs "$FSTYP_REQUESTED" && \
 	   [ "$FSTYP" != "$FSTYP_REQUESTED" ]; then
 		export BASE_FSTYP="$FSTYP"
 		export FSTYP="$FSTYP_REQUESTED"
 	fi
 
+	# Fallback: probe TEST_DEV if nothing else provided BASE_FSTYP
+	# (e.g. single-section config without an explicit FSTYP).
+	[ -z "$BASE_FSTYP" ] && _is_upper_fs && [ -b "$TEST_DEV" ] && \
+		export BASE_FSTYP=$(blkid -c /dev/null -s TYPE -o value "$TEST_DEV")
+
 	mode=`_base_fs_mode`
 	if [ "$mode" == "invalid" ]; then
 		# FSTYP == BASE_FSTYP means the config declared a base fs
-- 
2.56.0

