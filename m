Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260405;
	b=1j0qGIQRfa2WfHbmw4yYCz08akbGHrkt00vSDORE76BxKGi4JoJgwQdKIscueB9cFVgq
	 vjxymRFtgWZRRA2NW4XE7F7qgvlcNkpYsZsunV4gaIV8p5l09yo28PObOSYgC58kNGEvW
	 QUDUkvsOAwQDSb1YjHxDFez5uzGyJmYZjj6S76rpABdwvlz6MdtLOHVSztTOgaWjfr1ip
	 SbbL4C1RIyah2yAsQtftjZreZ+IVMPkv9UXZk/Jq7LavAsxBwlku6ew+dJNI+TR37hUqt
	 Gg+T2tc9+s+aCOiPxJ0v9aE4b1wYZtn8eIza3GhNO8/E/XcSnov6S3lqZL4txskJ3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260405;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OFaPCTdkxnuS/UMOBlT+CK709+cyDUm7PzjHD/OUqWQ=;
	b=kaLj8/Thw51/+bk+3OhioWzBTYzkNb4yp5abcTQmU9PoJPGTwwvpiBKidCb/ukQDHYja
	 4mIrpghCrZJkJFEw7uP3UtJzsR/uePjDx76SXmfu+1vKCWHl0jF1BMolbDLXdD1RLGak6
	 CeejM7RYkpv++C26NTQ6ikUip0F1CXFXnhUmC1fxnP3zp5fvgaUVhL1bHXkAy7dkhJoNm
	 GfxrHcZZVpPbKActhRHQVNP0UFzsSSFv7WC+idkaZi82lBYQ6o64fx7t54UFu409NQfHP
	 WIzJxiSIS9fKsHeZ+Ab3U3ySwDfU2IrEKTfbxZbkZ1H0wwzlDmzuPMaimVc6+Ed2hkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfpsOkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7584F606A32D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfpsOkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 366D21F0156E;
	Mon, 14 Dec 2026 15:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260405;
	bh=OFaPCTdkxnuS/UMOBlT+CK709+cyDUm7PzjHD/OUqWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lcfpsOkOgPQtjv5B2wfY0PXGDWqgHjt0++ggkFc9aeceO91mnTTIAApArJGHo1ckF
	 8SdhcunnnknRu2PrxEq9qtErlkzbs3wkSeJThBY1/+ZnZK1Vsj9iC4VEi2yRzj4MoW
	 mcZRLGKmtGpzmJHfIp3DV5t+9zFlEU8eI5khVgY1EpC5naELp3812p8apK57g9P5vi
	 IZ0sc/ZfJyi2e2apPBXJai8AoM7/cayPx0AV8oOnCsH7Mws98r2y+N+4D8Z8NPPpV2
	 KjpvV+fBncoVN94Pov+CtgjiOznD1xhSxEInk6YPM+I8uTNmFQa08vnMw//j34+yin
	 QKeveWlGKKEAA==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:39 -0500
Subject: [PATCH v5 3/6] NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation
 written by LOCALIO writes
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
Message-Id: <20261214-localio-deleg-v5-3-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5287; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=WjDxEsPQcSKI2wB1S4G1coR2RKcFM7QuOrka38a9oAI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARtONZTJ+2tpOpWpEWF+pRnWZtvcnupCvobX
 HS4JogGWziJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbQAKCRAADmhBGVaC
 FUMyEACJfH7gSiFgzV+c+mBmnylg0tpkjCtMCB47DSibdHvgorgeu/rq9zAzhJwYuS8P3iq1n9y
 5xyZK006fpC7y+usk/qAuZXwEFBFeArY00K7TVrvbSUfbCW/UXZN02hLD5M7kqvvQTE0EVHpmPc
 veNHA47HXZApf3Ornd5c4JEklI2ewEHCKAGI+YXG3rdr6SoWxRyexjKIVPamkMgM/J4xzAmd2vV
 yshpjCki+MPADwp7mOpz5QpvV8Hgl3+XyfHZxWLGpe0JgBKd+i6wUfKEnlCuymZr7p5w+TTop4q
 MWS9do4vqIg7EI2LLKBropUS2JnF0OXaWlBk47kmSYXlKuePHIYb1QAW3UjhF5zRWNtKgX1c/Ml
 UWaCTSguAhULekeqO652VBUu4BcMrNZojOKiOjYLq2Er7fva9Aha4M6/gPfl/NrqGi24fSPHehW
 OFJVvvoplRzVr3Mzdxob5fgSETXQPmq/U0t5+gH+SIM7PzJGksH+XcE0nHUFh/+y6k0j2xbYa7D
 FwZiXlqLNLkp5URVkFE0BKjrWiDvBEBc1YRfRCxU732e8qPubc7FYCyb0FsZDcQh/h6nSNE3b4n
 uwmIcFCkC5OPEf1LwfTy36KSAb77uJcXYWvOBDSeb+1/jP5HRIP0w+5+/XjYhzl0Va7Njd/F2eH
 Z9RoeA/ERhPqsQQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfsd grants a delegation with delegated timestamps by setting
FMODE_NOCMTIME on the delegation's file, so writes through that file
don't set the times. When the delegation is revoked, or returned
without the times, nfsd4_finalize_deleg_timestamps() sets them, but only
if the delegation was marked written. nfsd4_write() marks it. LOCALIO
writes go to the file directly, so nothing does, and the times are left
stale.

A LOCALIO write can go through the delegation's file. nf_may is an
unsigned char, so NFSD_MAY_LOCALIO (0x2000) doesn't survive in it, and a
LOCALIO open can share the nfsd_file of nfsd's own NFSv4 opens for the
same user. The NFS client caches the nfsd_file in its open context, so a
write delegation granted later, by an OPEN for the same client, sets
FMODE_NOCMTIME on a file that the context keeps writing to without
opening it again, and without breaking a lease.

So mark the delegation when the write happens, not when the file is
opened. Add an nfsd_file_mark_written() LOCALIO operation, and have
nfs_local_call_write() call it before writing through a file that has
FMODE_NOCMTIME set. nfsd marks the delegation with
nfsd4_deleg_file_written(), as nfsd4_write() does, so the mark is
ordered the same way against nfsd4_finalize_deleg_timestamps(): either
the write sets the times itself, or the delegation is found written.
If the file didn't have FMODE_NOCMTIME set before the write,
nfs_local_write_done() tests it again, as nfsd4_write() does, in case a
delegation was granted while the write ran.
Reads, including reads through a file opened for writing, don't mark it.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c           | 19 +++++++++++++++++++
 fs/nfsd/localio.c          | 14 ++++++++++++++
 include/linux/nfslocalio.h |  1 +
 3 files changed, 34 insertions(+)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 7f8d794581a3..097c300f800e 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -40,6 +40,7 @@ struct nfs_local_kiocb {
 	struct work_struct	work;
 	void (*aio_complete_work)(struct work_struct *);
 	struct nfsd_file	*localio;
+	bool			marked_written;
 	/* Begin mostly DIO-specific members */
 	size_t                  end_len;
 	short int		end_iter_index;
@@ -958,6 +959,15 @@ static void nfs_local_write_done(struct nfs_local_kiocb *iocb)
 
 	if (status < 0)
 		nfs_reset_boot_verifier(hdr->inode);
+
+	/*
+	 * A delegation with delegated timestamps can be granted during the
+	 * write, after nfs_local_call_write() looked, and keep the write
+	 * from setting the times.
+	 */
+	if (unlikely(!iocb->marked_written &&
+		     (READ_ONCE(iocb->kiocb.ki_filp->f_mode) & FMODE_NOCMTIME)))
+		nfs_to->nfsd_file_mark_written(iocb->localio);
 }
 
 static inline void nfs_local_write_iocb_done(struct nfs_local_kiocb *iocb)
@@ -998,6 +1008,15 @@ static void nfs_local_call_write(struct work_struct *work)
 
 	current->flags |= PF_LOCAL_THROTTLE | PF_MEMALLOC_NOIO;
 
+	/*
+	 * A delegation with delegated timestamps keeps writes through this
+	 * file from setting the times. Tell nfsd, so that it sets them if
+	 * the delegation is revoked or returned without them.
+	 */
+	iocb->marked_written = READ_ONCE(filp->f_mode) & FMODE_NOCMTIME;
+	if (unlikely(iocb->marked_written))
+		nfs_to->nfsd_file_mark_written(iocb->localio);
+
 	file_start_write(filp);
 	n_iters = atomic_read(&iocb->n_iters);
 	for (int i = 0; i < n_iters ; i++) {
diff --git a/fs/nfsd/localio.c b/fs/nfsd/localio.c
index 4630b14e7089..d08b4339bea9 100644
--- a/fs/nfsd/localio.c
+++ b/fs/nfsd/localio.c
@@ -131,6 +131,19 @@ nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 	return localio;
 }
 
+/**
+ * nfsd_file_mark_written - say that a LOCALIO write won't set the times
+ * @nf: nfsd_file being written, which has FMODE_NOCMTIME set
+ *
+ * Called before a LOCALIO write through @nf, when its file has
+ * FMODE_NOCMTIME set because of a delegation with delegated timestamps,
+ * or after the write, if such a delegation was granted while it ran.
+ */
+static void nfsd_file_mark_written(struct nfsd_file *nf)
+{
+	nfsd4_deleg_file_written(nf->nf_file);
+}
+
 static void nfsd_file_dio_alignment(struct nfsd_file *nf,
 				    u32 *nf_dio_mem_align,
 				    u32 *nf_dio_offset_align,
@@ -148,6 +161,7 @@ static const struct nfsd_localio_operations nfsd_localio_ops = {
 	.nfsd_file_put_local = nfsd_file_put_local,
 	.nfsd_file_file = nfsd_file_file,
 	.nfsd_file_dio_alignment = nfsd_file_dio_alignment,
+	.nfsd_file_mark_written = nfsd_file_mark_written,
 };
 
 void nfsd_localio_ops_init(void)
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 73bb60606251..847bd99f404f 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -83,6 +83,7 @@ struct nfsd_localio_operations {
 	struct file *(*nfsd_file_file)(struct nfsd_file *);
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,
 					u32 *, u32 *, u32 *);
+	void (*nfsd_file_mark_written)(struct nfsd_file *);
 } ____cacheline_aligned;
 
 extern void nfsd_localio_ops_init(void);

-- 
2.56.1

