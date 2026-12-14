Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260406;
	b=Piub9ywMmezsMSWMHFttuMeOEZI+TXbxwe1crFQWpekaxYaWB1onKSFxC2MqqPBBFHb1
	 OWaOGc0izfwYCwthXEZvyOuImAPyPxPIAJ/Se1JVmXZCUN91tcwrmMsQa6J66ZmobLDrw
	 yLv20hW/p7VPGCC0ABOt45Si0TSKJo9rSg4OOOtynrkCVkqdwdtc9g0zq2I9cBdwjDIDQ
	 IynklZtipNRVu4DWW5JjloNhXQ4Ol93NQVYifJ5uRGf4vIHZBKrtUgj/pYmAur+n16dT1
	 ziO64vwY1bwymLZlA3B4YOBgknhhZLNxxafYAG/Cw8afui7rgzLURr14v0dcWrJAlrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260406;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WPF6nviYPPB5Sk5fQI/C/ex+3D3ZEhdSZ+cocx6zorQ=;
	b=vVOx1YWddDyDEvI1fw0dD208m2yNms7Z+9JVG1gupqSnsvlXShnqCCs9e6Kgv1KxSy6X
	 jp/bLPFSsc6ee+mU1zsiLVDbUdmwBXhgijqu9A6MxEboVpXvG7S9V+sv+zv/ysbwNOIEc
	 Iwm2gjKGtl4TtKNHolv3snqgnQIPBqEL3s7He8cKzvRKqRHPYeRQJOmHt7+OxHhvvGN+c
	 pyKKiBoQHMU10GXAbRlCSo2tAnlEMlzZoD03320YJS1mKS0IywDI1PkQQzI4ylHTY/ZjC
	 CxEJ59oJJwg+/6O3G2A4LaZ0TkdP5uMN7othibF2zWY4oINIMS9aollfU1Kt6bTlJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdarQfzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E5C606A32D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdarQfzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4363E1F01569;
	Mon, 14 Dec 2026 15:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260406;
	bh=WPF6nviYPPB5Sk5fQI/C/ex+3D3ZEhdSZ+cocx6zorQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gdarQfziEyxeHEz6QPw+r5MZB/WjsWdDbXf1EyMZrQEbIOIaJ82OOA9LbOn64WlBk
	 LQgXzvoIayciq3IBO0bwpvchKz2zMAsixQ64acv1ImL8Bdu3UgXs6gUqfLXF01J6CT
	 Qtdv1UK7S5x4ftx1oyDtO7fTGGAzYB+I+7TLgmcfHQyYxp2e4SWhTxTddAu4Toj768
	 +2COQ3HwFd44OIidvuLoiYY0sJehTXomWOBbHI86QS4HNJ/YQuq//3vd968CAeZ7cP
	 6HlFtpogEi7dOnkLwki4+PhVXudgYiJ9kTwcP8C9nxpL3vPGcnXgHcF7X/JBrpk/NU
	 83I28EfNamx3A==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:40 -0500
Subject: [PATCH v5 4/6] NFS/NFSD: tell nfsd which client a LOCALIO write is
 for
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
Message-Id: <20261214-localio-deleg-v5-4-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6375; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=i0yle6XgnMm+1QWfBnXUN1HyijmSiNWcrMR4ewHwBPI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARuW5YJjbg5JHdF57Vo94MtxmAn417VVywIY
 F98KRLeW8aJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbgAKCRAADmhBGVaC
 FR32D/9vEwevQAXtw/w4nqV55JwV3PSyI7o8Vzh/dUc4nAljo2hcN+l6Ee0vaKU1+XLEoSTm0PP
 nA66Nc9wScxee9kGtb9tSci/3dR2ZUXWNGZ6f1vdeaBVqJHEXARzd/6CZ5xU4Sr4IboObFoMaNV
 DgRGiDxCzA2jGLAO9zBdC4D/xIKWDntTB+pXABXbiEhD9x2ujJDzBpmJjaaGTtFsXrp4INPD/NB
 t29Zqe5y8Oin/HqDDopxrLtKMituxSPi3zWxxsoCjqS+yx1YQKDx+me3PdL/6+pVVKU7s55aCKY
 xC1jzLmS4GBwLl/wIzvSGMU/+FkEsZrS4KbqQp3tqfpPAXPuO6zNolq6YlASYYW0ZyM2zXXVsej
 i2kvlQWkqDtv+PKNacLstWfzVbHL+UA2SGXsArS4WlrLT3pvve6Q2bvAG60At7I3ymZ2AOI6o2I
 mlUbH6lfpycgpPYwEdCc6Lf6kILXtpfXgd96n7rqcvGfke+g+Z/q4mX55kzP8uyFT59vRX/cN7v
 Q4sf1oztv1Lbiio3OUGnEs46uFO7LcKYDnkTqnbatbztUqaAFvcJbjHWbn1SAWSguNmDzP579sx
 k0cYdbLvew1h2YlZH8h9DjRV5BjY88ge/M+0lADTm7dX3/mJmjS6V8lAyXd8Z1IyyWSkbrw0USL
 9gGKJHXW5vsMSaQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A write that has to remove setuid, setgid or file capabilities calls
notify_change() from file_remove_privs(), which breaks leases without
waiting. nfsd4_write() runs in an nfsd thread, so
nfsd_breaker_owns_lease() finds the client through the svc_rqst and
spares that client's delegation. A LOCALIO write runs in the NFS
client's task, outside any LOCALIO open, so nothing names the client:
the client's own delegation is recalled, and the write fails with
-EAGAIN. Nothing on the NFSv4 write path retries that, so it is
recorded as a writeback error and the data is dropped.

A client can hold a write delegation on such a file. nfsd only refuses
a write delegation on a setuid or setgid file when granting it, and
doesn't consider file capabilities; an NFSv4.1 client keeps its write
delegation across a chmod.

Add an nfsd_file_write_iter() LOCALIO operation that writes with a
breaker record naming the client, as nfsd_open_local_fh() does for the
open, and have nfs_local_call_write() write through it. The client is
the one nfs_initiate_pgio() passes to nfs_local_doio(): the client the
I/O goes through, or the metadata server's for pNFS. As for the open,
nfsd only uses its client ID if it talks to the server the file is on.
A write to a file with S_NOSEC set has no privileges to remove, so it
doesn't need the record.

Fixes: fa4983862e50 ("nfsd: add LOCALIO support")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c           | 29 ++++++++++++++++++++++++++++-
 fs/nfsd/localio.c          | 38 ++++++++++++++++++++++++++++++++++++++
 include/linux/nfslocalio.h |  3 +++
 3 files changed, 69 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 097c300f800e..1e72028bc9a6 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -335,6 +335,23 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
 	nfs_to_nfsd_file_put_local(&nf);
 }
 
+/*
+ * The NFSv4 client ID of @state_clp, so that nfsd doesn't recall that
+ * client's own delegations, or 0 if there is none. It is only used if
+ * @state_clp talks to the server the file is on, since client IDs are
+ * only unique within one server.
+ */
+static u64 nfs_local_clientid(const struct nfs_client *state_clp)
+{
+#if IS_ENABLED(CONFIG_NFS_V4)
+	if (!state_clp || state_clp->rpc_ops->version != 4)
+		return 0;
+	return state_clp->cl_clientid;
+#else
+	return 0;
+#endif
+}
+
 /*
  * __nfs_local_open_fh - open a local filehandle in terms of nfsd_file.
  *
@@ -1002,6 +1019,14 @@ static void nfs_local_call_write(struct work_struct *work)
 	struct nfs_local_kiocb *iocb =
 		container_of(work, struct nfs_local_kiocb, work);
 	struct file *filp = iocb->kiocb.ki_filp;
+	/*
+	 * The client whose open state covers the write: for pNFS, the
+	 * metadata server's, as nfs_initiate_pgio() passes to
+	 * nfs_local_doio().
+	 */
+	const struct nfs_client *state_clp =
+		NFS_SERVER(iocb->hdr->inode)->nfs_client;
+	u64 clientid = nfs_local_clientid(state_clp);
 	unsigned long old_flags = current->flags;
 	ssize_t status;
 	int n_iters;
@@ -1035,7 +1060,9 @@ static void nfs_local_call_write(struct work_struct *work)
 		/* write_iter() advances the iterator: measure it beforehand */
 		expected = iov_iter_count(&iocb->iters[i]);
 		scoped_with_creds(filp->f_cred)
-			status = filp->f_op->write_iter(&iocb->kiocb, &iocb->iters[i]);
+			status = nfs_to->nfsd_file_write_iter(iocb->localio,
+					&state_clp->cl_uuid, clientid,
+					&iocb->kiocb, &iocb->iters[i]);
 
 		if (status == -EIOCBQUEUED)
 			continue;
diff --git a/fs/nfsd/localio.c b/fs/nfsd/localio.c
index d08b4339bea9..197ac506f47d 100644
--- a/fs/nfsd/localio.c
+++ b/fs/nfsd/localio.c
@@ -144,6 +144,43 @@ static void nfsd_file_mark_written(struct nfsd_file *nf)
 	nfsd4_deleg_file_written(nf->nf_file);
 }
 
+/**
+ * nfsd_file_write_iter - write through a LOCALIO file
+ * @nf: nfsd_file to write to
+ * @state_uuid: LOCALIO uuid of the NFSv4 client whose open state covers
+ *	the write, or NULL
+ * @clientid: NFSv4 client ID of that client, or 0
+ * @iocb: kiocb for the write
+ * @iter: data to write
+ *
+ * A write that has to remove setuid, setgid or file capabilities breaks
+ * leases, without waiting, in file_remove_privs(). Like the open, it runs
+ * in the NFS client's task, not for an nfsd request, so tell
+ * nfsd_breaker_owns_lease() which client it is for, as
+ * nfsd_open_local_fh() does. Otherwise the client's own delegation is
+ * recalled and the write fails with -EAGAIN.
+ */
+static ssize_t nfsd_file_write_iter(struct nfsd_file *nf,
+				    const nfs_uuid_t *state_uuid, u64 clientid,
+				    struct kiocb *iocb, struct iov_iter *iter)
+{
+	struct file *file = nf->nf_file;
+	struct nfsd_localio_breaker breaker;
+	ssize_t ret;
+
+	/* No privileges to remove, so no leases to break */
+	if (IS_NOSEC(file_inode(file)))
+		return file->f_op->write_iter(iocb, iter);
+
+	/* Client IDs are only unique within one server */
+	if (!state_uuid || rcu_access_pointer(state_uuid->net) != nf->nf_net)
+		clientid = 0;
+	nfsd4_localio_breaker_begin(nf->nf_net, clientid, &breaker);
+	ret = file->f_op->write_iter(iocb, iter);
+	nfsd4_localio_breaker_end(&breaker);
+	return ret;
+}
+
 static void nfsd_file_dio_alignment(struct nfsd_file *nf,
 				    u32 *nf_dio_mem_align,
 				    u32 *nf_dio_offset_align,
@@ -162,6 +199,7 @@ static const struct nfsd_localio_operations nfsd_localio_ops = {
 	.nfsd_file_file = nfsd_file_file,
 	.nfsd_file_dio_alignment = nfsd_file_dio_alignment,
 	.nfsd_file_mark_written = nfsd_file_mark_written,
+	.nfsd_file_write_iter = nfsd_file_write_iter,
 };
 
 void nfsd_localio_ops_init(void)
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 847bd99f404f..219ac19b8ca0 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -84,6 +84,9 @@ struct nfsd_localio_operations {
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,
 					u32 *, u32 *, u32 *);
 	void (*nfsd_file_mark_written)(struct nfsd_file *);
+	ssize_t (*nfsd_file_write_iter)(struct nfsd_file *,
+					const nfs_uuid_t *, u64,
+					struct kiocb *, struct iov_iter *);
 } ____cacheline_aligned;
 
 extern void nfsd_localio_ops_init(void);

-- 
2.56.1

