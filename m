Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801192;
	b=mwpL1irfO8wmUgMTopfpVjgiAFRyEHto84L2Hb9taGYyCSA5ggHe7xTtB32bph7jYx5c
	 7kSOdfdJBGNqE/wBZvLkbRpVs/8p+zabrbv6l8pMNqBTK78eyWYSQfxI3U2at74mZUa9a
	 OS4oDaFgD1WofTUfGzxZkpQRAs0v3drI+sfiFSQe2G6PrU3Z0nc56z9X48AMvVv9hq4z3
	 xDF2ZJg1L7eQb836u0/gj4wp/BdFo+gn2okTv4TeM1aRJicKImGsuzjPuH5FFvp7bw+bi
	 87zoIS4KJ8IAnGcZAKCrzNqgkvY2v7dHtq/hHzFD86coBo2hkA3GagGdGkQgMF6BxdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CmemE7UMjteYoc/iPMFTWSyflzOJ0SSnqJAMoq93hAE=;
	b=PQoHit50qdpTpf19tEs7MUo/t7DItb4vROHXhPebh+elbXhQkoISaCEEIiNEVM+lTXuh
	 c8oot9bgncJ67dvNjm4byJSHNMjs131atu8qpF8zWWZ37Qjt4oh/hz1hK4GnTwel49KCm
	 bKbrQJAC5mpp5RDtP3tqDKjJDwmvvnPstgYF89Svkdb3o02Q0REGWFmLOR37nRv6tbjQW
	 xPFGmjkVoQMwqQomofj+CpZysjNQiszsxO7kN3PsALLoXRlv8AZAELQC+dpk5T9/bY4XC
	 +U/EPTxIvgO20yBa3Na0KyA1ziPzRb+L+/xZBgYx8f9O0g2ugSODjjcy1y0Y0k2DODg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWpmvK+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D919606A31A;
	Sun, 20 Dec 2026 21:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWpmvK+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C7B1F000DA;
	Sun, 20 Dec 2026 21:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801191;
	bh=CmemE7UMjteYoc/iPMFTWSyflzOJ0SSnqJAMoq93hAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fWpmvK+v8KGguCB624DIImI4d//3SE08h7kVQdmCIW0idqYGAyCb7WCVbHEnel3Zi
	 wLTWq4dZoraHkLYh1i/XL09NgNFRG2zBo/Qw2JsQM/OnjaW3g00VJzgogM4vdBrxfh
	 JK2F6WwGQWq744UcOgyaSzrVh1AOFhgG0Z941OabwMzdgcvoYyWPh9fYsGDy12bLbE
	 llgc7yutZBvRPAac30K9mwmp6L0/8bH4zKTra/wc/Hcg5UuR2VFbmuisDRxXYMkPVD
	 mgIFfhhDNtxMyq+Y68l+GdpwZ/GCo0NVHiE9U82XWBRjPAT7CWCS4rEcdmj89GYE3T
	 8erouURFetDxQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 2/4] common: initialize NFS_SERVER from the config or TEST_DEV
Date: Mon, 21 Dec 2026 05:12:56 +0800
Message-ID: <20261220211258.1701920-3-zlang@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220211258.1701920-1-zlang@kernel.org>
References: <20261220211258.1701920-1-zlang@kernel.org>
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

NFS_SERVER was hardcoded to localhost in common/config, which breaks
legacy nfs setups whose server is remote and whose config file does
not set NFS_SERVER explicitly, and leaves no way to run managed nfs
against a remote server.

Add _init_nfs_server() to common/config and call it from
_nfs_config_override() before NFS_SERVER is consumed, and from
_source_specific_fs() after the config file has been parsed.  It
honors an explicit NFS_SERVER from the config file; otherwise it
derives the server from a legacy TEST_DEV of the form server:/path
(a bracketed IPv6 address is kept bracketed), and defaults to
localhost, as before, for managed nfs where the base filesystem is a
local block device.  NFS_SERVER is reset when switching config
sections, so a value derived for one section cannot leak into the
next.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/common/config b/common/config
index 7ca980be..6bd29091 100644
--- a/common/config
+++ b/common/config
@@ -79,8 +79,25 @@ export UNIONMOUNT_TESTSUITE=${UNIONMOUNT_TESTSUITE:=$here/src/unionmount-testsui
 # some constants for nfs setup
 export NFS_MNT="nfs-mnt"
 export NFS_EXPORT="nfs-export"
-# The nfs server exporting the base fs dirs, localhost for now
-export NFS_SERVER="localhost"
+# The server exporting the base filesystem dirs.  Set it in the config
+# file to override _init_nfs_server()'s default, which derives it from
+# TEST_DEV for legacy nfs (server:/path) and falls back to localhost
+# for managed nfs.  It is reset when switching config sections, so a
+# value derived for one section does not leak into the next.  A
+# remote multi-server setup requires an explicit NFS_SERVER.
+export NFS_SERVER=${NFS_SERVER:-}
+
+# Initialize NFS_SERVER when it was not set explicitly.
+_init_nfs_server()
+{
+	[ -n "$NFS_SERVER" ] && return 0
+
+	case "$TEST_DEV" in
+	\[*\]:*)	export NFS_SERVER="${TEST_DEV%%\]:*}]" ;;
+	*:*)	export NFS_SERVER="${TEST_DEV%%:*}" ;;
+	*)	export NFS_SERVER="localhost" ;;
+	esac
+}
 
 # From e2fsprogs/e2fsck/e2fsck.h:
 # Exit code used by fsck-type programs
@@ -537,6 +554,7 @@ _source_specific_fs()
 		;;
 	nfs)
 		. ./common/nfs
+		_init_nfs_server
 		;;
 	afs)
 		;;
@@ -1085,6 +1103,12 @@ _nfs_config_override()
 	#    mounts.
 	[ -b "$TEST_DEV" ] || [ -c "$TEST_DEV" ] || return 0
 
+	# NFS_SERVER is consumed below to build the nfs TEST_DEV, so
+	# initialize it first.  This function can run before
+	# _source_specific_fs() sources common/nfs, hence the helper
+	# lives here in common/config.
+	_init_nfs_server
+
 	# A managed base fs is exported by the local nfs server
 	[ -n "$EXPORTFS_PROG" ] || \
 		_fatal "nfs support requires exportfs (install nfs-utils)"
@@ -1182,6 +1206,9 @@ get_next_config() {
 	unset MKFS_OPTIONS
 	unset FSCK_OPTIONS
 	unset USE_EXTERNAL
+	# NFS_SERVER is derived from TEST_DEV per section, so reset it
+	# here like the other derived options above.
+	unset NFS_SERVER
 
 	# We might have deduced SCRATCH_DEV from the SCRATCH_DEV_POOL in the previous
 	# run, so we have to unset it now.
-- 
2.56.1

