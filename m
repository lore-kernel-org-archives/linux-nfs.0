Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393423;
	b=H0188k34Tnwj2+G8Hx3RA1ZblsSLoSnrroNE20eGc/PMOtpGgAldRIfW/BzBuZfBYqBy
	 wGuZ8IKZmeFRoPI4NWs+VgeI+H2Q5NXBhdIPZr9Sv2n05Ql+20lwNKbycO0nfY/ewU2XZ
	 oAdOU7cmVXuamsmG0VMMtCp0MbRabidcLslhRDl5EdiY+Sxwcvrpf21Pm2UnzAOiDtfG9
	 gHWP1rHZI384iKJnWkELq+a9jl4WdJ/w5Af0DJi5pI7Yx2jCmeGMe8AohhOQT9C7Fdabn
	 dzsvY9Ff94tH+J+3Y3qDBlIExT5LA/uKmsxiyh70TfYeRuuM0EyzQQLwQlW6QeIJNAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393423;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a7tu9pcJjop2pK4dfGpNRDD9YoWk4J5z03IZB04+Ecg=;
	b=pllRZVR9Icx/jSVjpswmnOoDF/FAqKdIJBMT1WHQpDfOu7+NKgeFFIQeBo9AouvbN9Bn
	 22lPOKneq12orpbt/aJu5fZsbKPD/quPVbcJFVPzSdj+9QANkIy6AJLCZUHrvZMvKTp/H
	 H2+jfJfpMx+ncbeJth/l3xoarELMfRYIPphro9ltbWPU0lijrKneJFX8n8/86HR8jUh0B
	 zZrLy+Iol3vU0RSb2OHv4qMiVEd0SSm+uelTTFE4KRD4xPk1taQPAj6LPx0Xgsnw7kowZ
	 j4c9fBXtOGOEfw+1rJi91qH4ESoC4XeS/JPH9vaT8qkgLnV/FI+e0uofv8Y78xgeFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=F5OI6Tt3;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231B2606A33A
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 03:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231B2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=F5OI6Tt3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797393417; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=a7tu9pcJjop2pK4dfGpNRDD9YoWk4J5z03IZB04+Ecg=;
	b=F5OI6Tt3q3dIj9MsMibxDEhNPHQQeZy3+sF7XvGwHiDIiNKPhJ4XV7gMu5H+1BJpzGVCEbSTUo77uY9kmpbg6r+Ruledjng/ubZyHGX9fQrgKiuDjVZVGL33P0aGWWaA6luwVFr9zoT/hs2WbOhRa9/XNLkVlXgJ1IzLK/KodGU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=mengferry@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHWMcDt_1797393412;
Received: from localhost(mailfrom:mengferry@linux.alibaba.com fp:SMTPD_---0XHWMcDt_1797393412 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:56:56 +0800
From: Ferry Meng <mengferry@linux.alibaba.com>
To: trondmy@kernel.org,
	Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	linux-nfs@vger.kernel.org
Subject: [PATCH] NFSv3: use guarded creates to identify newly created files
Date: Wed, 16 Dec 2026 11:56:50 +0800
Message-Id: <20261216035650.75915-1-mengferry@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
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

A caller may have permission to create files in a directory but lack
write access to an existing log. On a dcache miss, nfs_atomic_open_v23()
can issue an UNCHECKED CREATE before LOOKUP. The server can return
NFS3_OK for the existing file. Setting FMODE_CREATED on that reply
causes do_open() to clear the requested access mask.

             O_WRONLY | O_CREAT | O_APPEND on the log

    Before                          With this patch
    CREATE (UNCHECKED)              CREATE (GUARDED)
        |                               |
        v                               v
    NFS3_OK                         NFS3ERR_EXIST
        |                               |
        v                               v
    Set FMODE_CREATED               LOOKUP finds the file
        |                           FMODE_CREATED stays clear
        |                               |
        +-> Spurious IN_CREATE          +-> No IN_CREATE
        +-> Skip MAY_WRITE check        +-> Check MAY_WRITE

Use GUARDED for non-exclusive creates. Keep the EXCLUSIVE verifier for
O_EXCL and allow it to fall back to GUARDED. If the server supports
neither mode, report that error instead of treating an ambiguous reply
as proof of creation.

On a non-exclusive EEXIST, look up the existing name even if the caller
supplied a cached negative dentry. The failed create has unhashed it.
Return the lookup result to the VFS for permission checking and any
requested truncation. If the name disappeared in the meantime, let the
VFS retry the userspace open.

Fixes: 7c6c5249f061 ("NFS: add atomic_open for NFSv3 to handle O_TRUNC correctly.")
Signed-off-by: Ferry Meng <mengferry@linux.alibaba.com>
---
 fs/nfs/dir.c      | 12 ++++++++----
 fs/nfs/nfs3proc.c | 19 +++++--------------
 2 files changed, 13 insertions(+), 18 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948d3a3e9dc50da0baad714ae6757cd..83b109a2549610f474a082b07a0e62ce3caae93d 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2326,8 +2326,7 @@ int nfs_atomic_open_v23(struct inode *dir, struct dentry *dentry,
 	if (open_flags & O_CREAT) {
 		error = nfs_do_create(dir, dentry, mode, open_flags);
 		if (!error) {
-			/* With UNCHECKED mode, a server may return NFS3_OK for
-			 * a pre-existing non-regular file (e.g. a symlink).
+			/* A server may return a non-regular file (e.g. a symlink).
 			 * Let the VFS handle it; calling finish_open() would
 			 * hit no_open() and return -ENXIO.
 			 */
@@ -2335,15 +2334,20 @@ int nfs_atomic_open_v23(struct inode *dir, struct dentry *dentry,
 				return finish_no_open(file, NULL);
 			file->f_mode |= FMODE_CREATED;
 			return finish_open(file, dentry, NULL);
-		} else if (error != -EEXIST || open_flags & O_EXCL)
+		} else if (error != -EEXIST || open_flags & O_EXCL ||
+			   !d_is_negative(dentry))
 			return error;
 	}
-	if (d_in_lookup(dentry)) {
+	if (error == -EEXIST || d_in_lookup(dentry)) {
 		/* The only flags nfs_lookup considers are
 		 * LOOKUP_EXCL and LOOKUP_RENAME_TARGET, and
 		 * we want those to be zero so the lookup isn't skipped.
 		 */
 		res = nfs_lookup(dir, dentry, 0);
+		if (error == -EEXIST && !res && d_is_negative(dentry)) {
+			d_drop(dentry);
+			return -EOPENSTALE;
+		}
 	}
 	return finish_no_open(file, res);
 
diff --git a/fs/nfs/nfs3proc.c b/fs/nfs/nfs3proc.c
index b5aa3100b6270e04c8ab1d66960b04da75813219..adbb27079ea36fc13b6c14bad8c435c90f92c744 100644
--- a/fs/nfs/nfs3proc.c
+++ b/fs/nfs/nfs3proc.c
@@ -355,7 +355,7 @@ nfs3_proc_create(struct inode *dir, struct dentry *dentry, struct iattr *sattr,
 	data->arg.create.len = dentry->d_name.len;
 	data->arg.create.sattr = sattr;
 
-	data->arg.create.createmode = NFS3_CREATE_UNCHECKED;
+	data->arg.create.createmode = NFS3_CREATE_GUARDED;
 	if (flags & O_EXCL) {
 		data->arg.create.createmode  = NFS3_CREATE_EXCLUSIVE;
 		data->arg.create.verifier[0] = cpu_to_be32(jiffies);
@@ -372,20 +372,11 @@ nfs3_proc_create(struct inode *dir, struct dentry *dentry, struct iattr *sattr,
 
 		if (status != -ENOTSUPP)
 			break;
-		/* If the server doesn't support the exclusive creation
-		 * semantics, try again with simple 'guarded' mode. */
-		switch (data->arg.create.createmode) {
-			case NFS3_CREATE_EXCLUSIVE:
-				data->arg.create.createmode = NFS3_CREATE_GUARDED;
-				break;
-
-			case NFS3_CREATE_GUARDED:
-				data->arg.create.createmode = NFS3_CREATE_UNCHECKED;
-				break;
-
-			case NFS3_CREATE_UNCHECKED:
-				goto out_release_acls;
+		if (data->arg.create.createmode != NFS3_CREATE_EXCLUSIVE) {
+			status = -EOPNOTSUPP;
+			goto out_release_acls;
 		}
+		data->arg.create.createmode = NFS3_CREATE_GUARDED;
 		nfs_fattr_init(data->res.dir_attr);
 		nfs_fattr_init(data->res.fattr);
 	}

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
