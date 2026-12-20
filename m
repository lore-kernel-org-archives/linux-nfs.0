Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801193;
	b=vG6x5Z02Tc5g7BXXYdlhmoMalKgAPPkmETGomjdjXUUVt4ZvMma474oOvVGmcLTnJeJE
	 xHJe890ioGSDjZtbNElQfEG665XB49n++muqZEnAEH104eYHPGb8q6PinPwqbm7f+y7EX
	 ObzXHZ8+KEWXoXwAFMdEOmeIceCVV8PLuiVdrDHTdgBJb/1NHgs59fq0GBB615I6awS5C
	 Cl99oo8vBvourcnh+OdQFG4NrQGkWKGLEk/iGV0hTamaDN5SazRVWhCTMf/bXUyLNSr8I
	 u3It9fCdEvds2i6ft4K9aCgYAbXm7rTrC/hal5VPcsoGi5Ua7NuruiSsi0BxjTsm5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qzt8H8P+duGqoy7OMQwwUhFc4Trp9CQHIf9limOs+P4=;
	b=JFKIe+looRp+tVONXRQEo1P1c/X36Pgz0ToWUJtrd7OUYkUxXQefwof5uqBirlcIRWt+
	 6Psb85BjEy9Jjzs5KBYhVEcVItRluMHfrQfRyk4oY1JRUo2uvW6qaFVtmypPwVUNphNGd
	 TmnxClNw+0aGBTwNbyo6j6Q7MpCm4kNABCupPtT/rdKalzqgIPUh5xX5uj2Zy2QPkvBBK
	 LPJEfORmq6NQF7leseaeP0/7LgdCOO7brgTq/2t/w3vK+HxmnEZAIEcsdniZxifFf9AyA
	 gC7gIL0G4cNs+ITHaXo2qhccJsKBfTyItXFwzh8WR823wtfnDz2ZJ96iJ0TCOTMBllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU1zYw3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C2E606A31A;
	Sun, 20 Dec 2026 21:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU1zYw3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C2C1F000DD;
	Sun, 20 Dec 2026 21:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801193;
	bh=qzt8H8P+duGqoy7OMQwwUhFc4Trp9CQHIf9limOs+P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IU1zYw3TM+A9d3xoG2sMHXILWJ1ystP6HeyTToukWFYzHGZ6mVnspoKnbIcfvf+9v
	 iZZBerxIEnVK+XO1Ly4i2PfSe9Yvwj3c1saVbvBlvBryH8+QA/L3L7nqOF1G7Rn+1x
	 mBoh9RmxlxHxLGKphhy2GPG82oUUB/ij5NSBQ7F0VHsHXhTX58U1omItM2SwsR807q
	 SeSKbzY0y0Nf8RgTmECFjOWaO3hAaN7hCLNBetHVkmPuhUbvrKd6LrONq3YK2sVaeA
	 vnqBKDcREShNUtrjRX10epjQqjnsPbsyh2x4X9qOxJreR712j6EI5BVw/Ig4bgr+Z1
	 IU5r5NYSzmnag==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 3/4] common: add multihost server-side exec helpers
Date: Mon, 21 Dec 2026 05:12:57 +0800
Message-ID: <20261220211258.1701920-4-zlang@kernel.org>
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

Tests that need to inspect server-side state (e.g. knfsd's
/proc/fs/nfsd for the nfs client) can now do so both on managed
setups, where client and server share a host, and on remote servers
reachable via ssh.  Add _get_server_addr(), which selects the server
for the current filesystem type, _server_user_exec() and
_server_root_exec(), and _require_server_side_reachable(), sourced
for nfs in _source_specific_fs().  The helpers are structured so
that other network filesystems can be added later.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config    |  1 +
 common/multihost | 70 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 common/multihost

diff --git a/common/config b/common/config
index 6bd29091..828ed623 100644
--- a/common/config
+++ b/common/config
@@ -554,6 +554,7 @@ _source_specific_fs()
 		;;
 	nfs)
 		. ./common/nfs
+		. ./common/multihost
 		_init_nfs_server
 		;;
 	afs)
diff --git a/common/multihost b/common/multihost
new file mode 100644
index 00000000..3ce72aac
--- /dev/null
+++ b/common/multihost
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Hammerspace, Inc.  All Rights Reserved.
+#
+# Helpers for tests that need to run commands on the server side of a
+# network filesystem, either because client and server share a host
+# (managed setups, server == localhost) or because the server can be
+# reached via ssh.  Sourced by _source_specific_fs() for network
+# filesystems.
+
+# The address of the server for the current filesystem type, with any
+# IPv6 brackets stripped for ssh(1) and the localhost comparison.
+_get_server_addr()
+{
+	local addr
+
+	case $FSTYP in
+	nfs)	addr=${NFS_SERVER:-localhost} ;;
+	*)	addr=localhost ;;
+	esac
+	addr=${addr#[}
+	echo "${addr%]}"
+}
+
+# Run a command on the current filesystem's server as the given user.
+# Locally this executes directly when the user is root, otherwise via
+# runuser(1); a remote server is reached via ssh.  SERVER_SSH_OPTS is
+# reserved for overriding the ssh defaults (e.g. -i IdentityFile, -p
+# port); it is applied before the -o options, which take the first
+# value they see, so it can override them.  Returns the command's
+# exit status.
+_server_user_exec()
+{
+	local server=$(_get_server_addr)
+	local user=$1
+
+	shift
+	case "$server" in
+	""|localhost|127.*|::1)
+		if [ "$user" = "root" ]; then
+			eval "$@"
+		else
+			runuser -u "$user" -- sh -c "$*"
+		fi
+		;;
+	*)
+		ssh -n ${SERVER_SSH_OPTS:-} -o BatchMode=yes -o ConnectTimeout=5 \
+			"$user@$server" "$@"
+		;;
+	esac
+}
+
+# Run a command on the current filesystem's server as root.
+_server_root_exec()
+{
+	_server_user_exec root "$@"
+}
+
+# Require that the server's command line is reachable from this host,
+# either because it is local or because ssh to it as root works.
+_require_server_side_reachable()
+{
+	local server=$(_get_server_addr)
+
+	case "$server" in
+	""|localhost|127.*|::1)	return 0 ;;
+	esac
+	_require_command "$(type -P ssh)" ssh
+	_server_root_exec true 2>/dev/null ||
+		_notrun "server $server is not reachable via ssh"
+}
-- 
2.56.1

