Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514940;
	b=0uDaOGLESlFDfokSFCg1czoJar/3oneb3PVH1zbTgO9Bta94j3KhNKH2bzs8jASbKd5X
	 3KIs+G+UlmJl1pTWHcLMgj0SUhJECfrYi9e2bccVADHZkJQnBBDkObNkOkjuXF8AIuF//
	 4S63g1WouXEy1yzNrDdSsts85cXa4YxamEoWLOQIk6GzhICUQweL7SXH91rf4XcWlDSXY
	 WtPfjFFp0xsFCqK6NNqfd7MP7CuCdGs0mqsr4my4yyRTcZ/U8bTzKPBMJAcJ3M7ZDHqxv
	 ZHcxD0yoTEsgpHnVDRpKJ3CsbIh2Q6eUJ7hanwiXeCEAYubLYmjEJtXbHYMnr/wO35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514940;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a27kPgz4wiwMILqz7gPQ44I85LvBA7ZDVwqyk5Rq4pQ=;
	b=CjWjNkf078Qv9PIquh3a625NKMxpDmwI9zCsO4C4YZxrSzLJEEdkuIo1FdY0KrnjxIf7
	 B5b4/Bm4WyjW0lGcR9OqlHebr/vWmZ6xnTrGj2tKubluJ85qUH9lNu9KRzNOalGC0r3+/
	 ErnM/GpHObC7OXN95QimoJyyiGZ5lm6W1stUirZTjDv5MhEsdOGnAjKoM7y1E6cxAKJA+
	 WEwv1oOL+Tc+mi5CcCSjPWL8Bow6IGR72CoQhnwZ+Ukn6NXGQBbIWLETM+R4Fq3hj9Fd4
	 nqFgfQuQTG7IEqDqB/yXVOgscfKFgrD1CUG5VMaOytTcDUXU3rCqzEDQkXyDVvtMR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlmnxIof;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CEF606A69B
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlmnxIof
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0061F01564;
	Thu, 17 Dec 2026 13:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514939;
	bh=a27kPgz4wiwMILqz7gPQ44I85LvBA7ZDVwqyk5Rq4pQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hlmnxIofqTPGla0OqMUzEPUdt3vbJ00TZWWUioDDublKl7GUjUEy+ODFEwN2G6wAo
	 GK+ROW86fPrxpekviTABFUQfOtiEu+dmvJZq1EclU/3XrdxRgve0HmeKcxDaS8iuNl
	 Hh/OrOz+UG0kr5XQSfYKD/ue68AdZA4D42/OFW39VMUegXSt4aoutdR468pmWk9K5x
	 E+leaTvLvYgfwuUQPs9ZbRSFIcwidCGe2n1tX8fWafYfiZ90rbNXqgYRkJDd7EAMqk
	 gZX0NxHSrdISXTQJUrKC3ZgGhh+3pcfi/wayuS+Bamuv0f/dvwDSOgSaN3aZ7Iea2w
	 AgY85pbrKaWuQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:41:59 -0500
Subject: [PATCH v6 3/5] NFS/NFSD: tell nfsd which client a LOCALIO write is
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
Message-Id: <20261217-localio-deleg-v6-3-9369b83d24eb@kernel.org>
References: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
In-Reply-To: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6375; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=rPzohifnruMhxMlWzlFXDL8eDaddk39wBaIUA/90EqU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+a2gBM7pCSMkCOutWwSD//kqW7EK0lI0ZzeM
 61bp4nSqpeJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPmtgAKCRAADmhBGVaC
 FadNEAC8uw5h3kwqlo7uzSQseSGm2hwCRFbrcUP+/pmH+JUV856ZnA95HwxQ2CMm5Yp1t4YomXU
 9dRjVzW5zzRI0umyTrBMTsk98pfWxhwl2p/4d3CZ68+wZ8xiojCR4K/oactbsdiZ+QzD/EbkzCA
 HXjapdqOMN8Y2zuC+ZVKjMcLfC2Y9m5r7gg6RxL+pFMy9BnAeihmvjj+qbBA3CecSTCqGz5Mh5b
 OvWH8paza7FGV07nvd7EgGgWhk1ClOB1JR7iG92k8ZykiBbOomi7bJQIaNIQXAiORKCDkg/bkWj
 9/KWPqAXDfOl19sjxidVkpAq+pb+ne5BAm1JXlR7MH55BtFaMPk9nNI49BqLdqjFRA9GTWiQxgt
 +Kr5dHskdkT7MbjurEv/8xc+TE1jIjWGk0PlGKh4PM6MLcsZt3vADX3mSJLeaMXOqJJYHdReIeZ
 3S4y9YVB2Vu1d+Y22MYGflE2c2zG/K0gGU6BpJOWcP+RjE0TPs0Qla2cXM9249ColRRDikhpB8j
 go1AQdzM6fFjXZvMT3obzQ48xnHX7s0oSh7D+Me1MLIbo/a8Wjtg3uhrF/5bYBzXAlywsDh8jMz
 ol95SkWaQJ+bje1Q0bEPxxs998oUarDLsEJgbEq8QNU+k80tJ79ayDklmqaX/JG16RJgx4MCQPC
 pfcxQHs9+nZ4NyA==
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
index 73cc615c741d..274f7c6d6f24 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -336,6 +336,23 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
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
@@ -1003,6 +1020,14 @@ static void nfs_local_call_write(struct work_struct *work)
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
@@ -1036,7 +1061,9 @@ static void nfs_local_call_write(struct work_struct *work)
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

