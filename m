Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998021;
	b=1jslDCbGrW3gWWifD7VxGJ0/AXNpgzlHjlaUPIYXqit+Fd0g5YvpLjsdWNE/6IfomTzj
	 0N14yZ3Xf5D7nNV+cvscDCp1Jq6bbxQ14QnAaOeHFxtzN38Zf10n4kwJL3c+byVwvYt2t
	 EcZFKGk1OyyfK7Ich7FUTUPxBD+dxJx+hi4MUCTGKSfcK7mTOzGPhRNiw3HepPAbUVGTk
	 t5clBAwfJgVXoXf93k00D4CuwtFdTGXtcgt9ZSgRlKe8GDsna07Ha+GeV8v4WepZs2f6v
	 v+KrHe1hC9A1meHVS8T97fwiQKopGXvUlmML3jhgC0eyzyfJ+dWNbc4eugR6LQfGiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998021;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jBU8laQW6HE78WBlvDbYCZrjhf1683k2m2wasQA/2U4=;
	b=0vhSyJMqad+6KSS40xw+OLWOIqHt80LJEmN6dlcEqV/QA1IBceP+H0e4ScnD/gHt2VHa
	 JN/TU3TohFeySNRTsFcypT9JwrajByYTlkoUc3CPGfLIYUwQNdEKZmMNrBbOfQSolVi0v
	 8z3Uld8OJwol9hse6+LCaKZ5HNwgp3cZn9lICff2RlfliLqQjEb52/3Qpyo7F9cyNxsj6
	 5vd2DBHGMRJiuHSgwZ6TzIPWXVoPwUk3aCGZb9vKxYrQsG+kUsDC4LAvOlShkqFqJoLcJ
	 dhV6wvgZ7mYkcu+bJhbNL5b83DNgvexSrV4cFlij36OoJYBtF7TBgATp0JEfrNbXAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlmr2zGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D472606A330;
	Fri, 11 Dec 2026 14:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlmr2zGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031711F0093B;
	Fri, 11 Dec 2026 14:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998020;
	bh=jBU8laQW6HE78WBlvDbYCZrjhf1683k2m2wasQA/2U4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jlmr2zGupJRpDQSiW9AfIi4jD1yy7i8IvhXmav6XvMb9OBB/eHRqwqZVEc9IUlWAo
	 7SXmbZam8cmFi+GJSwLQPF7FFGGIbfgaSO9D4o5X2qkcKO7nDSnCVFTPlO4yrgx8GL
	 2EEYt+ZoixDpCyZXRR8349llTdMi3IwLvDo24AhpV95lezYbEVLy2pDMrDcbRuFijL
	 buJ9jTgqxtUK84q8WeCwpipYU2Bs0ZZHyuYMsdLdv50tcIQ9NWxmBIUwykAHPQ+moW
	 PMh1aFzPnVp2IWLAtxvlNhYfLiVfiVN4bVASCAqhaHRv6P5l/TXp5Dh28zteX5ZNXu
	 ByLcl63/RZuJw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:10 -0500
Subject: [PATCH v2 04/23] NFS: fall back to RPC when LOCALIO can't start an
 I/O
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nfs-write-congestion-v2-4-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4494; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=cMd/eJWKogi+h5PTsB6UOypRCGwHaW6c3oIwI1BBNdQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN741OJtVmjOvjV7qfbCBs/3NUGII/d8szBm
 07RbsUsREiJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDewAKCRAADmhBGVaC
 FUHvEACJ7XiTkb1CrnccaEON53E1zCGwE9jjdyZhlLe48R6qqJ0UUOtfqhuhTM34KZ9I8vDVli5
 jjThcFfiH92guyAqlQRKyR8wPH4BPf8TMGYEXyXd1pwGkLZYTx0LTOj0d/rAUAbu3VviOHxGqTz
 /PFJixUDWXa+rh4DFP95EikBYZCh+FyYpGpV+l1AqmG9VYAINethGDZ/BXWakk9zdUOej+DuozG
 bDSsYRLjJqtZhzf8iiYVkLXqBdizvNXTJGb7SyEghlzp3j5doNib6u2WVYY06e6j5gHyDR39z3d
 Bn68Dd8oejz2ce5IvqIjyEwz9UaO9jEpnLuY/KRAaEUm6XNinAt25aac3nN8CWzUHRNcRBAEa6t
 XxBngAJZyuTCvjtahuFtYmFCEtsjd9rV/m7Kx/eHEw9gIPEIj/0MAFq6fMMd5Zh9OzZQxBE/3w5
 rjCWDu0xgOKSNGep5FcYSnVQO+QRueDInSTLBfvP2SGB5FJ0I1Lrec7PMGf2p7xBwP4NgE4bUVS
 xDVxGq6aqrhBmJZ8fsEXYw2xgPGIfkGv14ePioOYVk6j2ZrpywZ7jqLuOGtt+u9n/6SRty3FDZA
 PeP4+/8lyrdMH7LIuH7l67S5u3dWXKpdWBr1HJijkgrs6zlaX3sMTbs8gGt0t9qZ4fPAYc52APF
 d2SQBtBTw23CXeA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
without completing the header or putting the nfsd_file. Since commit
e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
happens on a GFP_NOIO allocation failure for a WRITE, or when the local
file has no read_iter or write_iter.

nfs_generic_pg_pgios() records the error in pg_error, but by then
nfs_generic_pgio() has moved the requests to hdr->pages, so error
cleanup finds nothing to clean up. The flexfiles layout caller ignores
the return value. Either way the header leaks, with its requests still
locked and its folios under writeback, and anything that waits on that
writeback hangs. A header with a zero byte count leaks in the same way
through the early "return 0".

The RPC path is still available, and nfs_initiate_pgio() has already
set up the RPC task. Have nfs_local_doio() put the nfsd_file and return
-EAGAIN when it can't start the I/O, and have nfs_initiate_pgio() send
the header over the wire in that case. This covers the MDS path and the
flexfiles layout. The files layout never uses LOCALIO.

Make such a WRITE NFS_FILE_SYNC. The COMMIT that follows an UNSTABLE
WRITE decides on its own whether to use LOCALIO, and it usually still
can. A LOCALIO COMMIT returns the client's boot verifier, not the
verifier that nfsd gave the WRITE, so the client would redirty the
pages and write them again. A stable WRITE needs no COMMIT, and costs
less than an UNSTABLE WRITE, a COMMIT and a second write.

Fixes: e43e9a3a3d66 ("nfs/localio: refactor iocb initialization")
Fixes: 70ba381e1a43 ("nfs: add LOCALIO support")
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c  | 27 +++++++++++++++++++++++++--
 fs/nfs/pagelist.c | 11 ++++++++---
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 68b24872f752..fbaebf9cc580 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -1115,6 +1115,18 @@ nfs_local_iocb_init(struct nfs_pgio_header *hdr, struct nfsd_file *localio)
 	return iocb;
 }
 
+/**
+ * nfs_local_doio - start a READ or WRITE through the local server
+ * @clp: client the I/O is for
+ * @localio: local file, whose reference passes to this function
+ * @hdr: the I/O to start
+ * @call_ops: completion callbacks for @hdr
+ *
+ * Return: 0 if the I/O was started, or -EAGAIN if it could not be. In the
+ * latter case @localio has been released, and @hdr is ready for the caller
+ * to send over the wire instead (a WRITE is made NFS_FILE_SYNC). Any other
+ * error means that @hdr has already been completed with that error.
+ */
 int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 		   struct nfs_pgio_header *hdr,
 		   const struct rpc_call_ops *call_ops)
@@ -1123,11 +1135,11 @@ int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 	int status = 0;
 
 	if (!hdr->args.count)
-		return 0;
+		goto out_fallback;
 
 	iocb = nfs_local_iocb_init(hdr, localio);
 	if (IS_ERR(iocb))
-		return PTR_ERR(iocb);
+		goto out_fallback;
 
 	switch (hdr->rw_mode) {
 	case FMODE_READ:
@@ -1148,6 +1160,17 @@ int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 		nfs_local_hdr_release(hdr, call_ops);
 	}
 	return status;
+
+out_fallback:
+	nfs_local_file_put(localio);
+	/*
+	 * A COMMIT may still go through LOCALIO, and would return the
+	 * client's boot verifier rather than the one nfsd gives this WRITE.
+	 * Make the WRITE stable so that it doesn't need a COMMIT.
+	 */
+	if (hdr->rw_mode == FMODE_WRITE)
+		hdr->args.stable = NFS_FILE_SYNC;
+	return -EAGAIN;
 }
 
 static void
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index c76c32a33be5..88944a210bec 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -809,9 +809,14 @@ int nfs_initiate_pgio(struct rpc_clnt *clnt, struct nfs_pgio_header *hdr,
 		hdr->args.count,
 		(unsigned long long)hdr->args.offset);
 
-	if (localio)
-		return nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
-				      localio, hdr, call_ops);
+	if (localio) {
+		int ret = nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
+					 localio, hdr, call_ops);
+
+		/* Not started locally: send it over the wire instead */
+		if (ret != -EAGAIN)
+			return ret;
+	}
 
 	task = rpc_run_task(&task_setup_data);
 	if (IS_ERR(task))

-- 
2.56.1

