Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197405;
	b=E8POEutQDlGNmY2i6K773T1w2/hTxpvaLrSRjTQnYx2dwQc4Bgvuo5ehRQaPH1GVnW3+
	 4nlJqvV48lONdqLIyDJzX5C60EAwj0j6rVIVe9x7+PW3KHLXcvi5S5lOixyIDkwAy76du
	 grThr7T6xTDaaj3LY3oU+qU+A+Kv9ZYvEOM1hPfWMa4fmVLoI8c0xTdDl7fupPHbrIVpl
	 Gs7tq+hA01Q2jHfV8r828xLLN3XfsPwsPsphWwBV1wPna+knfewTbsZOav2mBnqZejj7b
	 gnOkb+Qgl53/SISE8eJyZqq3imKIwXc8O7gwjPhJ2zzJiMESp20JGhrDXEnMNsh0FwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RtDgKMuGrTPqvNhgiWyMZj/R73u+xmKNpprhuHOFfhk=;
	b=L7zpj2NxgKvdHJKkhLC/who3Z5fbSnvIEIvx8FPe/pzNgqp236rFLDGJRnDBOEVee0c7
	 Z167PZMLXUtyyBoPw/EQB6GQX5/b0HScsXu/dowe8zrJjqriCwU7cfCwm/h9dHkuPr0+a
	 u0UbJaFSmbRDhw1Gb7o+G4bB+gbdylt9K8VJ7v9VuR4Dnk70MEhFI3IIFPhFcSgiDtBsq
	 CSY9Pt55u2eBd2W7+7kotQnGkpAuWcorFx0LacnYTwX/oLX18BWBhw029MLvyAIZNAO4T
	 WAAf7RKcZn3ndibR4XXd3liOJt2pO7m11RDwl6fJtglP+4kDGvbYPGGyE0iB4azHLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQh9cY0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB176606A6AB;
	Sun, 13 Dec 2026 21:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQh9cY0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7029E1F01573;
	Sun, 13 Dec 2026 21:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197405;
	bh=RtDgKMuGrTPqvNhgiWyMZj/R73u+xmKNpprhuHOFfhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JQh9cY0a4qpMjyd4t9dFfcbZqup068bg/yfnlixTrlOYPPMEI6FTkEnWgfGqe0Ze+
	 sPh/LzSEGutJq03gHIF9EdCKWM/j32s5PXNqm9eiBOcfjcO+BHYcNRCEptJxJnGU/9
	 uyRcj56NhX/ua1TNnZrID5SM5kO0PyrC+jnN+NY3sOeyY/koxYuMIxNRBYY6rsf4PA
	 lKtVN2b1Y8WVRGILyhL6b66yIiV7d0oAbYAexXTx0KFXk8zumBLG5tpHpkKWK9Oc33
	 euIAvhbnpCFMgdjs+xmPU1usOayT3vojW+kKAmVsmNrSiATmbvK+6YE9BtvpbyQkpc
	 nL9xx6KmO28Mg==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 4/8] common/config: add base fs mode helpers
Date: Mon, 14 Dec 2026 05:29:38 +0800
Message-ID: <20261213212955.3854161-4-zlang@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add helpers for the (FSTYP, BASE_FSTYP) config state machine:

  - _is_upper_fs: check whether an fs type is an upper-layer fs that
    may use a base fs (only overlayfs for now, to be extended when
    adding nfs or cifs).
  - _base_fs_mode: print the current config mode derived from the
    (FSTYP, BASE_FSTYP) pair — "none" (plain local fs), "legacy"
    (upper fs with a user-provided source, base fs not managed by
    fstests), or "modern" (upper fs whose base fs is managed by
    fstests and stored in BASE_*).  Stale BASE_FSTYP leftovers in a
    local fs context and self-nesting are reported as "invalid".
  - _is_base_fs_managed: check whether fstests manages the base fs
    (modern mode).

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 61 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/common/config b/common/config
index 34d35b79..172f2ad4 100644
--- a/common/config
+++ b/common/config
@@ -692,6 +692,67 @@ _canonicalize_devices()
 	fi
 }
 
+# Upper layer filesystems that may use a base filesystem, i.e. store
+# their underlying filesystem configuration in the BASE_* variables).
+# Extend this list when adding base fs support for another upper fs
+# (e.g. nfs or cifs).
+_is_upper_fs()
+{
+	local fstyp=${1:-$FSTYP}
+
+	case "$fstyp" in
+	overlay)
+		return 0
+		;;
+	*)
+		return 1
+		;;
+	esac
+}
+
+# The base fs config state machine, derived from the (FSTYP,
+# BASE_FSTYP) variable pair:
+#
+#   FSTYP        BASE_FSTYP     mode      meaning
+#   -----------  -------------  --------  ------------------------------
+#   local fs     empty          none      plain local fs tests
+#   upper fs     empty          legacy    user-provided source, fstests
+#                                         does not manage the base fs
+#   upper fs     local fs       modern    fstests manages the base fs,
+#                                         saved in the BASE_* variables
+#   local fs     set            invalid   stale BASE_* leftovers, cleared
+#                                         by *config_override
+#   upper fs     == FSTYP       invalid   self-nesting, not allowed
+#
+# Note: even in modern mode, the per-fs override function may still
+# take its legacy branch if the configured source (e.g. a directory
+# instead of a block device) indicates that the base fs should not be
+# managed by fstests.
+# Print the current mode to stdout.
+_base_fs_mode()
+{
+	if [ -n "$BASE_FSTYP" ]; then
+		if _is_upper_fs && [ "$BASE_FSTYP" != "$FSTYP" ]; then
+			echo modern
+		else
+			echo invalid
+		fi
+		return
+	fi
+	if _is_upper_fs; then
+		echo legacy
+	else
+		echo none
+	fi
+}
+
+# Returns success if the current configuration uses a base fs that is
+# managed by fstests (i.e. _base_fs_mode is modern).
+_is_base_fs_managed()
+{
+	[ "$(_base_fs_mode)" == "modern" ]
+}
+
 # On check --fs overlay, for the non multi section config case, this
 # function is called on every test, before init_rc().
 # When SCRATCH/TEST_* vars are defined in config file, config file
-- 
2.56.0

