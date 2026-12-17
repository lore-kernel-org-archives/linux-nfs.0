Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514939;
	b=Jh0urpFlldna4VL0JG1ZzEy12nTDYtGhtwsPLw/YtwUXwAMKCtZ1OqEJbA86E9JgE7eS
	 uKwmnzdgojUIZh1j6oacZdPNpJhcrff88bGvoVqkiea6ufRv14b9XOHQoVNeqptjLkzxb
	 qisAvWpatJtQbQiU/S7zrbuLxuGkLAcuPrwp/lh2G9GkUj96b1wH+G2vZ+iCwyTYwKyHg
	 F9UMfnjGLYzf7j5UqIOGXmPKUGJLiuQsX7S/NEjqRh+CT5YvHGsg9RlxH937jNWQRHu6M
	 E7I4+GDLIxhm9BXiHvyfcUO9xo8sICAy2CYQpHE25+uArFqTSGXPmuImnNvSZ6oX1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514939;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qyLJcEs0NmQBE/yaMjYvwqCieDQHbwKNtia2GHfGzjA=;
	b=VB44SZio9VMjbROyoh2OR5BIscUxhBeLnmCMAJI9oPw+WcB9QSncIkEchVhVJ9LiW3HV
	 kgrUbYJsdvKNIspeqfPO0YcEQZgi7e0DXC5HFHgrCHBRS62Yflk/4Y4kw6dPWpZu5qKiI
	 3eZs+tOrnOQEJh+DzP6NSI7XE4jtELPWL1WFGG1Zkk6IdCQ4P+K4DsbYX4y/SqokUcfwW
	 Dkx4d9B4gF+l8cVl4Gy8tll2uI+G87/CMMCw+ec7xfvBmtOK2lryR9dDtC0yoZIYlbqHR
	 4ET6DHYxoDSNKyHa6YUETuCFkh3F9r5SzIlTI5ga2vg5JUG+JEFli1uwNKPK8oxUiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gXtN/X2s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7C1606A337
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXtN/X2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB181F01566;
	Thu, 17 Dec 2026 13:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514938;
	bh=qyLJcEs0NmQBE/yaMjYvwqCieDQHbwKNtia2GHfGzjA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gXtN/X2shn5ozelwlaBeyxyMZ9eSE14G66m5C8YCNgAJZWJKxXL60VOWEVT6G3OYn
	 uW4EPzOHMFnR1UKeMiLFSOU2n6wyRNDqNG61kzL/6bv2aFEx2iPg2ve4+qV3bNwzp/
	 giCmmYEJvkGNfOWkMZxvhLjy5mtI/cqWD+0LurPeKjm8MQZXNXSACzVBGu66D7MnOU
	 RwZC+dY9yMyQGCPAIVeylvp4wqeYXAzqAR2UKoPLyqRY4G/iN2RQd/nYF0FAr+qWLH
	 m8/0pLg8sX5ttB71IsfxAf2cIwxN4WnWChE5KtLOY38fX4JAUPQxpp5MmlBpvieT9T
	 /KYX6HyQ8eyGg==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:41:58 -0500
Subject: [PATCH v6 2/5] NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation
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
Message-Id: <20261217-localio-deleg-v6-2-9369b83d24eb@kernel.org>
References: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
In-Reply-To: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5360; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=608U8KYHFAza2XSadVVz3f7CpNK1cE7p+t49I9Jz0tA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+a2hgf0Mm5jIUovSJhOB7eSKhWpCgW7rytFA
 lynqPWvuBKJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPmtgAKCRAADmhBGVaC
 FUTdD/4wp/+AJoTfiuz5yWdi/ucDUvgO9/4xwQr4e1H88QS534QIAJB0dZ3828SC4LuMBhznHlj
 gfruqNCNjGDAnzzpbSufkre5VifDQJMHgVPOoaztJ/GYqqbCRApImFFRbax77W7EGe3Rz6R01/i
 JEG1m8MD4bhUdMfGGlVtf5K9jZFrFiwa4tEpS5bWrEfVlS7kgSmOCt5S4vDGKmP3IyzgmIPhqfF
 X5X/9WBnDR0qmWtz+qgOoF8Lj1/JD7bFw46f3NC4/XdRsVtdhhLbRpKHndWtfrWur8aDFdwczYA
 7D6OY48/2klK3BzCeMGZmLhM81NPMMrjUlI+IxdVGVcURRIYe1/DzaAj7MbTstx1mmN/c5N/M6z
 az355lp6rBRazWxeG9HAiYXDqAx503tY/VLpB9/k+RqTeW6JLfGgR4mt15mFm4Q6ap/Z6ROybHh
 04kj0De9uI+ZTi9of+Ws9kLZKRdGoApYeEq5qLb2CtHQruq70TgEyDbd5xNBYrB5QI4TSABsmdP
 aDxoWOaQsryrLLSxrl2ZzRmDf+jjxxdmaNlDjNLMLPVqZL7+kwmoY3Gn+5E7NR+5s2Oab4Cl4G5
 kI0xzsw2xInozUPKjNm/4YUn8f02BgMqZbbleQSnCTVF0jk/3vZ0vshvgZeYwKXcVkM3UhpIVG2
 L//dP7p5ppf6e3A==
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
 fs/nfs/localio.c           | 20 ++++++++++++++++++++
 fs/nfsd/localio.c          | 14 ++++++++++++++
 include/linux/nfslocalio.h |  1 +
 3 files changed, 35 insertions(+)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 7f8d794581a3..73cc615c741d 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -43,6 +43,8 @@ struct nfs_local_kiocb {
 	/* Begin mostly DIO-specific members */
 	size_t                  end_len;
 	short int		end_iter_index;
+	/* In the hole after end_iter_index, to stay in kmalloc-256 */
+	bool			marked_written;
 	atomic_t		n_iters;
 	struct iov_iter		iters[NFSLOCAL_MAX_IOS];
 	bool			iter_is_dio_aligned[NFSLOCAL_MAX_IOS];
@@ -958,6 +960,15 @@ static void nfs_local_write_done(struct nfs_local_kiocb *iocb)
 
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
@@ -998,6 +1009,15 @@ static void nfs_local_call_write(struct work_struct *work)
 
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

