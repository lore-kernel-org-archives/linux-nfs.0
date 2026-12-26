Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280573;
	b=l5uqcr6hlLHm6uWA5kR/6xyEkogShjC0zGYHTLHxuDtUav8yzpz1+e7d9m9i56/AfE7m
	 24u16TaGRUdDkDqmMccvAGhBjbGc86krpwFogGe1E8jce+nzAZa5WgEDbkIr0DEy0j2F2
	 WaaEiT7HVxzlaYV/X/41NA/70waidsuKclyTFAHeGKl2CQH1UdDFfLwef3yFClX3WHfuO
	 afuHD7y9sLTqns0VpxfQPMUi2w0rHtd1IpmPIWAFVrE8/4soxzWrwYenry7chmnCMB6SF
	 LiMTy6VHLWNSL+d40iVmqJDICPyrV45/q1BfRGXMZ3ZxT6ylnIUlS1UPk6zPmNMovvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Pkl27YNF9/u5bXn8czRt3mR+A5BFkJT7ghrhECFSfs=;
	b=G3BT3vWaz3s8zlt1srmBBlr7CapwTgw3+Gjg8yzBHCbrKMDZ0j/ToI1h4jaSfmE1DONX
	 6FbTlZYEB+COvIYbX5jcXdx+Tu3XN8D63+oA2vkLhM0wsfnW8F7nzX9M5SoT+WsGmGX0K
	 QizaXvkFn3MDO09EYEFYkDnht57Z2KysYcVFEV03gYDui2MkwSrTtvmaa9VEGszl6W6A9
	 fzYR6t0nQfYSisDXRUgb/OBpZHtKnODZwxfocxERpBKedAxnzLIKfLP7MICKaQFyNVOa9
	 kRlnKeAIVK1CicxpVQ47PopNIXLahTtV29+sXGM+rX+kiAXN9Fm5K0HnTrDGWgBst6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBDXnaHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1123A606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 10:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBDXnaHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCA01F000D9;
	Sat, 26 Dec 2026 10:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798280572;
	bh=4Pkl27YNF9/u5bXn8czRt3mR+A5BFkJT7ghrhECFSfs=;
	h=From:To:Cc:Subject:Date;
	b=UBDXnaHdutlDnzYyNHVBH9SRFm5c9pS4TAms4TpzWnXsC7rdnjCWCduAo8BbDHE+H
	 U6LAa6ajA7beiJDFxxcDXRz16xTZqG/aC4TIUsXnUIBsvtiPRWi+mfcu+jrmLPacOM
	 ltkBBD+OeH5lk/9st/certBnJRrDOxCGrEDARdeXKFbqhDVMs2owA9nD6pxwLhYXUj
	 TavxSiEUAUloa0bPTq3KEtHVuJf63a/y47MS8CLdhk138sYTvBr+wo5TvvdQgYrl5D
	 onm5bUIoipZfYDEFXKGX7jcV0kXz/LgYu26116d7opOet5n6vysa/kRM92QMu7UPD4
	 xH8EviojrhrcQ==
From: Zorro Lang <zlang@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: [PATCH] NFSv4: fail cleanly when the server rejects a too-small session
Date: Sat, 26 Dec 2026 18:22:49 +0800
Message-ID: <20261226102249.1985753-1-zlang@kernel.org>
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
Section 18.36.3), such as when mounting with max_session_slots=1,
nfs4_stat_to_errno() maps the error to -ETOOSMALL before it reaches
nfs4_handle_reclaim_lease_error().  With no case for -ETOOSMALL, it
falls into the default arm and returns without marking the client
ready; the state manager exits and mount.nfs hangs indefinitely in
nfs_wait_client_init_complete().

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

Note: No "Fixes" tag is included because -ETOOSMALL has been missing
from nfs4_handle_reclaim_lease_error() since it was introduced, and
the mount hang spans multiple older commits with no single commit to
attribute it to. Feel free to drop the Cc: stable tag if maintainers
don't think it fits.

This issue was found while developing and testing another patch:
  [PATCH] NFSD: Require at least two slots for new NFSv4.1+ sessions

Tested against an nfsd that rejects a one-slot CREATE_SESSION with
NFS4ERR_TOOSMALL (a separate NFSD patch enforcing a minimum of two
forechannel slots, on nfsd-testing):

 * With this patch, mounting with max_session_slots=1 fails
   immediately: strace shows mount(2) returning -1 EIO, no D-state
   tasks.  Without the patch, mount.nfs hangs in D state indefinitely.
 * /proc/fs/nfsfs/servers is empty before and after the failed mount:
   no leaked nfs_client.
 * dmesg shows only the state manager's one-line error report; the
   previous "unhandled error -5" warning from
   nfs4_discover_server_trunking() is gone.
 * Default max_session_slots=64: mount, I/O and umount are clean, and
   an xfstests batch over localhost NFSv4.2 (20 passed, 6 skipped,
   0 failed) shows no mount/umount regressions.
 * Full xfstests regression with this patch applied: local_v42
   -g auto (generic/795 and generic/155 excluded), localio on and
   off, no regressions against the known-issues baseline.

Thanks,
Zorro

 fs/nfs/nfs4state.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..399583b82d7c 100644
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
+	case -EIO: /* init failed; the state manager logged the reason */
 		break;
 	case -ETIMEDOUT:
 		if (clnt->cl_softrtry)
-- 
2.52.1

