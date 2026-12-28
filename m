Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466020;
	b=rOQz3PKSSsLrz3mUFK/t8OYiaY5LFybEeVTJPYiSdBrKEyaQy7c9g0MboNryXUzpieGX
	 Hzhp4kGhHLHR6023cajEZGGdkR+MRpS7DRu/ApkxXVz2j6ugfJAVW6KdC4uFGTq0Rch6v
	 PNvrtnnDAWj5ZgQ7Oc9hPboE0Zzbn4iAPKnrbF5gzDE8WEre8qy3P2nRAp2A/lBsGhc8N
	 GcYjwyJa5ogHTyjlWnPu4vK+Xy3RaVZGl9GUVWKiwqLd7ZTlnmNLAnfnKEFQfJg9jLPx3
	 2LYEmm8NFU5v2xvjwdUKbBobMV1kCmcaym2Kgztw79wlP6z+VmluNe1vNsN9gerhEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ep4DAQ9lcbna5gLP18Zb/ugu8HcUPZ3wWD7cy3dxxU0=;
	b=NCihGHEMyj/u8wWE/zWPysNPxln9zFeZ/azt8bx1X/MOxhAfK3qxLEuXUr/brh5J47Vy
	 tMRZgo1F24n75KZOTfWNdVG6FZSDFnjles17J+TztNiAuFFa0Ucnou4fD5O861zAFKQKs
	 9uIXPDCgkNrCD2i5I9tHWY9x5rWAU84G800ROywzsjEdrJjHXy8647JoOYSmRvLUMO3Q/
	 8hXxL5DOLP3PWaL2XQqdfPuGtnz5WlGYMyPZJzhdEBlT7S1O+S05zzaFUlBrn0Gm4IJSk
	 jaji8GF00xV3KdSw+M9sCvl/yllmPmwQaqtNTKF9fqpaFzyRl4lTvDdqF7cLDKRHQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkUIyGQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75D6606A68C
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 13:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkUIyGQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5531F1F000DB;
	Mon, 28 Dec 2026 13:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466020;
	bh=ep4DAQ9lcbna5gLP18Zb/ugu8HcUPZ3wWD7cy3dxxU0=;
	h=From:To:Cc:Subject:Date;
	b=UkUIyGQ4F2Gj9r6uYzWT6EvpXrgF/Y7umjVtkqGiA9IFz8rev4gWBaNCdIL4CzK2L
	 i6WRyoP8EcnsKzwcxQnoQssOy73dtfY/KVfMegTVwupW3WdPH7QGkc1A6NL3dra2G4
	 vkQzofVHoCCq8y+/zTsCK1XcM8c5ReLTT7RchAHsXUgcuAEKC/wxkIhLkmAClU8Gq5
	 sTPFuB4BjfAHg9Huqpju7GKA3Gh1YpYEYz17ifzX2vubJC8Bl2hCQwMW2mbn7PZnLh
	 aqe7BaOsMMhgoXr6tdFEetSAE7aSiyoJqVMqlYK4GjCvGTxR730e+iAhMpGE6JDdpP
	 wfFwm/4W9dm8g==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>
Subject: [PATCH v2] NFSv4: fail cleanly when the server rejects a too-small session
Date: Mon, 28 Dec 2026 21:53:37 +0800
Message-ID: <20261228135337.2800154-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

When a server rejects CREATE_SESSION with NFS4ERR_TOOSMALL (RFC 8881
Section 18.36.3), such as for a ca_maxresponsesize too small to carry
a reply, nfs4_stat_to_errno() maps the error to -ETOOSMALL before it
reaches nfs4_handle_reclaim_lease_error().  With no case for
-ETOOSMALL, it falls into the default arm and returns without marking
the client ready; the state manager exits and mount.nfs hangs
indefinitely in nfs_wait_client_init_complete().

Handle -ETOOSMALL alongside -ENOSPC: mark the client ready and
return -EIO, because ETOOSMALL is a kernel-internal errno
(include/linux/errno.h) that must not leak out through mount(2).

Also have nfs41_discover_server_trunking() fetch
nfs_client_init_status() after nfs_wait_client_init_complete(), which
only reports completion and not success; otherwise the mount proceeds
with an uninitialized client and hits an unrelated error (this fixes
the same dropped error for -ENOSPC as well).  Finally, accept -EIO in
nfs4_discover_server_trunking() so it does not log a redundant
"unhandled error -5" warning after the state manager has already
reported the failure.

Leave the default arm unchanged: it passes through raw -NFS4ERR_*
values from the exchange-id path, and fatal cases here have
historically been handled individually.

Cc: stable@vger.kernel.org
Signed-off-by: Zorro Lang <zlang@kernel.org>
---

Changes since v1:
 * Update the commit message example from max_session_slots=1 to
   ca_maxresponsesize (RFC 8881 Section 18.36.3), since v2 of the
   NFSD patch raises the forechannel slot count instead of returning
   NFS4ERR_TOOSMALL.
 * Broaden the inline comment on case -EIO in
   nfs4_discover_server_trunking() to cover both the EXCHANGE_ID
   early-return path and the state manager failure path.
 * No functional code changes.

Note on Fixes tag: No "Fixes" tag is included because -ETOOSMALL has
been missing from nfs4_handle_reclaim_lease_error() since it was
introduced, and the mount hang spans multiple older commits with no
single commit to attribute it to.  Feel free to drop the Cc: stable
tag if maintainers don't think it fits.

This issue was found while developing and testing:
  https://lore.kernel.org/linux-nfs/20261226103025.1987656-1-zlang@kernel.org/
  [PATCH] NFSD: Require at least two slots for new NFSv4.1+ sessions

Note that v2 of that NFSD patch changed approach and now raises
ca_maxrequests instead of returning NFS4ERR_TOOSMALL.  Even so, I
think this client-side fix is still worthwhile: any RFC 8881-compliant
server can legitimately return NFS4ERR_TOOSMALL from CREATE_SESSION
(for instance, when ca_maxresponsesize is too small), and checking
nfs_client_init_status() also fixes the same dropped error for -ENOSPC.

Tested (v1, no functional changes in v2) against v1 of the NFSD patch,
which returned NFS4ERR_TOOSMALL for a one-slot CREATE_SESSION:

 * With this patch, mounting with max_session_slots=1 fails
   immediately: strace shows mount(2) returning -1 EIO, no D-state
   tasks.  Without the patch, mount.nfs hangs in D state
   indefinitely.
 * /proc/fs/nfsfs/servers is empty before and after the failed
   mount: no leaked nfs_client.
 * dmesg shows only the state manager's one-line error report; the
   previous "unhandled error -5" warning from
   nfs4_discover_server_trunking() is gone.
 * Default max_session_slots=64: mount, I/O and umount are clean;
   xfstests "-g auto" over local NFSv4.2 (with localio both on and off)
   shows no regressions compared to the unpatched baseline.

Thanks,
Zorro

 fs/nfs/nfs4state.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..2efc84faad35 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -332,6 +332,15 @@ int nfs41_discover_server_trunking(struct nfs_client *clp,
 	}
 	nfs4_schedule_state_manager(clp);
 	status = nfs_wait_client_init_complete(clp);
+	/*
+	 * The wait reports only that initialization finished, not
+	 * whether it succeeded; the state manager records failures
+	 * via nfs_mark_client_ready().  Fetch the actual status so
+	 * the caller can fail the mount instead of proceeding with
+	 * a client that is not ready.
+	 */
+	if (status == 0)
+		status = nfs_client_init_status(clp);
 	if (status < 0)
 		nfs_put_client(clp);
 	return status;
@@ -2019,6 +2028,13 @@ static int nfs4_handle_reclaim_lease_error(struct nfs_client *clp, int status)
 				__func__, -EPROTONOSUPPORT, clp->cl_hostname);
 		return -EPROTONOSUPPORT;
 	case -ENOSPC:
+	case -ETOOSMALL: /* errno for CREATE_SESSION's NFS4ERR_TOOSMALL */
+		/*
+		 * The server will not create the session we asked for,
+		 * and retrying cannot help.  Mark the client so that a
+		 * mount in progress fails cleanly instead of waiting
+		 * forever in nfs_wait_client_init_complete().
+		 */
 		if (clp->cl_cons_state == NFS_CS_SESSION_INITING)
 			nfs_mark_client_ready(clp, -EIO);
 		return -EIO;
@@ -2299,6 +2315,7 @@ int nfs4_discover_server_trunking(struct nfs_client *clp,
 	case 0:
 	case -EINTR:
 	case -ERESTARTSYS:
+	case -EIO: /* fatal error; do not log as unhandled */
 		break;
 	case -ETIMEDOUT:
 		if (clnt->cl_softrtry)
-- 
2.52.1

