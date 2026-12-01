Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124124;
	b=MvaRFiIA/NRrsgTi2TiKiLQdv+3eWok0RhHrTF1WthBlKZYD4yhyRy6+cQ/Xn+E40l/A
	 R95bsDiYfkmx1b0rbufZwnkwST2CkJi+BfyyEKUSE51nuR/n9YdFcixGvVPVsOMfVUKpy
	 YA0BFjP2CQga3D3azZjv+a/WxM0b4yBjwPu+62ikhr5eStiZJX/phk++ZTDC8f9j1cdrK
	 /uSjFnevWRrIJw7cdaf3ijqYd+seBwVGUh11jlLWDDVfk1np8mU4NeKDrr8lfxuZWHBU1
	 ixyFw77xLL+OgaH886JgLzL8m/1PyKSPB8QqDz2iWmlm9cC6jFZFh/TqPPS19oxU6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
	b=RS2LprtoQzqJq3rw1Oppu5yQbgPZpv0QEOEdg7QsWBp0xatR5bLixvxWsBSR4HEErC2J
	 RkDZ129dzWCQ30W3JZAQimv5CCepJUoAGulhdEfoPHtCU1koRVnKRq9Uo/ulGGXSCYffH
	 WRP14yrMUDCzydHCuh12VwB1NDjLCgfSN0EhRU1dFXtgBDc+yGGmp3td1ulkEAsCo+5Oa
	 unhPJ2oiH28ocktnFrwvX6SlEz816q4COW3O2lmXGDvnEcEWJvWRo6Y+Em1/H2U4C3aPo
	 Jp3zyroddu5QpIlkiTRDN5k89lnyqw/9tEsSpo3ZMhDKc7OBqCw97ONoHUWTXIlzHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=DjH2ijpA;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED91606A33A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED91606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=DjH2ijpA
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7860609f8f.3
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124123; x=1796728923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
        b=DjH2ijpAsBQJ4704pSLT4z64o+yUXTEh846tLgvVRKhvbAhEKPLtUsyoHmOkSvrX03
         qNnQVeEd36stpwti8DSsHF2tHybLVRef5og68RG/lRzugmOMa38nE3nlO5OlsqhahfCo
         70sYJfs9wfclKdq46See8ICJfUhuFCcjyOpP85rYl0yIbHWAyDcbOZ9w2E/23LqnbX/D
         b34MCyKAznCyu7vuI9uJ+nyCUHnZf7HKiG4KXaC294yRfIFKCB7VYlMYm85bqu6uB83q
         MhECnqmSvNI2v9AsI7MQMQXz3/sG1j7W7xpsOkbJZNYgMedJiAQBvEu797tcA4JEePsB
         620Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124123; x=1796728923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFOi4zwW3bfVYVdXZoXjRSngjxlUbfQ5Itz8e16Cpmw=;
        b=uu9ocr2iuS1TBCtLvA2T0Zxi495F7fa5ggQfwCoCR3uF/n/KhNtm8QvLG8E/qmRcdv
         zjhYzwTImNyLsLmN4dVea3d0VQKWa9vTkuUp4mazrjZi746hpdFcm/jm8Jv5OrWWP+VJ
         MtDeQbX9vnZuiUUmsGfVLasNtk2BEM3tz81E2yvBxcSucEuCSF2Ngj9VhpqrV9imeZfi
         lHiEqi2vZpsjTnr87ymbjfce6t110wPTAQjF2FDc6uHj6XzSy6/yMZUyb43lh/2VgMAs
         bxvTvhq4eMII8q9NRcERt2CyN+At4n4wba4lX3iVYZvcI2OT7AWlf5/0XNrIGqklGPGR
         +52A==
X-Gm-Message-State: APuU4Z+c84C1RvPu76S7pV5v8tIZktNS2t374YX98lfWd0pQ5iF759aP
	fGp2cXVYdoYaUeNFyHqvee1BLQTMOHJUyQxi7EYoW+1rDp2FHNyLxg3UKlunFmoS7CIuUJfTOVM
	t6+6K
X-Gm-Gg: AZFdTZdebYw0hl3DJdL+YGJQIiK166UNT8q/fKbmLyF07+eiM64i2lrqVWHCeM43Ica
	X3e2X3mTLkWitRJ2yybk9sH2F6b5AbfSIYjQ4o+nI8qtDvsJemg/FqnIQm9h6f7iLtTd137CHGV
	gwg49NMUwRPo2ZfJHF6zGAIJYmdcWEAIaA0b4tsJE1tKXCAWimedGgGndCiMwQ8E9W/BPDKjuPk
	jiUAKGk9oDcgW3sewFm4iLE2P2BM8diJRIUAlyQ41ysQ9Fv74PKcuB2wZnpk9Mwc86JRXQffKxZ
	CxZmTQlzGvKejoq9xPqU9NxVusaIbphICWov2aB3tpF0qGxPfPrv2P3CtIAHN7liurDUXywGESz
	fxiGpUxbnUVl3JIV+4e0pULYO1u3hKzZDZs0OCd10Qfo+5g06rdRxbN49WJmZo8nNmb5aB4T/eJ
	HQAmnVmm7E2ymjtFNhVRl2cq3OM8Iqf1Kg+GJAUHXB7UIqs8XGS9zsChvwIZjt4+rtxixT0N0in
	cE3fM+ZZ8KD/Dvx4RPDkhxvMfFLkc+53oK6rh0wnDjW6pJePb9NitoyXTzoP/c5RHWkc6xXRx5p
	NbkN2CyM2CGYZnL9X0B9U1tQ6Kxru/WEr1R36rBH8MgqFULqMwd/lifOnQ==
X-Received: by 2002:a05:6000:178f:b0:4a3:d77e:4659 with SMTP id ffacd0b85a97d-4ac37756993mr70569192f8f.6.1796124122600;
        Tue, 01 Dec 2026 03:22:02 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:02 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 5/6] nfs: advertise FMODE_NOWAIT on writable files
Date: Tue,  1 Dec 2026 12:37:18 +0200
Message-ID: <20261201103843.2855815-6-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

FMODE_NOWAIT was only set on read-only files, and only by
nfs_file_open() - nfs4_file_open() never set it at all, so on NFSv4
mounts even read-only files did not get it.  io_uring gates
REQ_F_SUPPORT_NOWAIT on this flag, so every read and write on an
O_DIRECT NFS file was punted to an io-wq worker before the request ever
reached NFS.

Now that nfs_file_direct_write() honours IOCB_NOWAIT, set the flag
regardless of the access mode from all three open paths:
nfs_file_open(), nfs4_file_open(), and nfs_atomic_open().  The last one
matters because on NFSv4 a file opened with O_CREAT goes through
->atomic_open() and never reaches nfs4_file_open(); without it every
newly created file would still lack the flag.  The buffered write path
returns -EAGAIN instead of warning; move that check below the O_DIRECT
dispatch so direct writes are not caught by it.

pNFS is excluded.  pnfs_update_layout() is reached from ->pg_init() in
the submission loop and blocks - on NFS_LAYOUT_DRAIN, on a pending
layoutreturn, and on the LAYOUTGET RPC itself - so claiming NOWAIT there
would only move the stall into the io_uring submitter.  Making that path
non-blocking needs a nowait flag plumbed through pnfs_update_layout() and
the layout drivers, which is left for later.

Assisted-by: Claude:claude-opus-5
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/dir.c      |  4 ++++
 fs/nfs/file.c     | 24 ++++++++++++++++--------
 fs/nfs/nfs4file.c |  3 +++
 fs/nfs/pnfs.h     |  5 +++++
 4 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948d..a3089cbdc1cf2 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -42,10 +42,11 @@
 
 #include "delegation.h"
 #include "iostat.h"
 #include "internal.h"
 #include "fscache.h"
+#include "pnfs.h"
 
 #include "nfstrace.h"
 
 /* #define NFS_DEBUG_VERBOSE 1 */
 
@@ -2209,10 +2210,13 @@ int nfs_atomic_open(struct inode *dir, struct dentry *dentry,
 			break;
 		}
 		goto out;
 	}
 	file->f_mode |= FMODE_CAN_ODIRECT;
+	/* See the FMODE_NOWAIT comment in nfs_file_open() */
+	if (!pnfs_enabled_sb(NFS_SERVER(dir)))
+		file->f_mode |= FMODE_NOWAIT;
 	if (test_bit(NFS_CONTEXT_O_DIRECT, &ctx->flags)) {
 		file->f_flags |= O_DIRECT;
 		open_flags |= O_DIRECT;
 	}
 
diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 38f830a6467c9..8e119b55577d9 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -71,12 +71,22 @@ nfs_file_open(struct inode *inode, struct file *filp)
 		return res;
 
 	res = nfs_open(inode, filp);
 	if (res == 0) {
 		filp->f_mode |= FMODE_CAN_ODIRECT;
-		/* flag NOWAIT on read-only files only */
-		if (!(filp->f_mode & FMODE_WRITE))
+		/*
+		 * Both nfs_file_read() and nfs_file_write() honour IOCB_NOWAIT:
+		 * the O_DIRECT paths make a genuine non-blocking attempt, and
+		 * the buffered paths report -EAGAIN.  Without FMODE_NOWAIT
+		 * io_uring punts every request on a writable file to an io-wq
+		 * worker before it ever reaches us.
+		 *
+		 * pNFS is excluded: issuing an I/O for which no layout segment
+		 * is cached requires a synchronous LAYOUTGET, and there is no
+		 * way to ask for that without blocking yet.
+		 */
+		if (!pnfs_enabled_sb(NFS_SERVER(inode)))
 			filp->f_mode |= FMODE_NOWAIT;
 	}
 	return res;
 }
 
@@ -743,23 +753,21 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 	errseq_t since;
 	int error;
 
 	trace_nfs_file_write(iocb, from);
 
-	/*
-	 * FMODE_NOWAIT is not set for writable files
-	 */
-	if (WARN_ON_ONCE(iocb->ki_flags & IOCB_NOWAIT))
-		return -EAGAIN;
-
 	result = nfs_key_timeout_notify(file, inode);
 	if (result)
 		return result;
 
 	if (iocb->ki_flags & IOCB_DIRECT)
 		return nfs_file_direct_write(iocb, from, false);
 
+	/* NOWAIT is only supported on direct writes */
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return -EAGAIN;
+
 	dprintk("NFS: write(%pD2, %zu@%Ld)\n",
 		file, iov_iter_count(from), (long long) iocb->ki_pos);
 
 	if (IS_SWAPFILE(inode))
 		goto out_swapfile;
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 9a434f5dda8d3..1cbb4160377c3 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -89,10 +89,13 @@ nfs4_file_open(struct inode *inode, struct file *filp)
 
 	nfs_file_set_open_context(filp, ctx);
 	nfs_fscache_open_file(inode, filp);
 	err = 0;
 	filp->f_mode |= FMODE_CAN_ODIRECT;
+	/* See the FMODE_NOWAIT comment in nfs_file_open() */
+	if (!pnfs_enabled_sb(NFS_SERVER(inode)))
+		filp->f_mode |= FMODE_NOWAIT;
 	if (test_bit(NFS_CONTEXT_O_DIRECT, &ctx->flags))
 		filp->f_flags |= O_DIRECT;
 
 out_put_ctx:
 	put_nfs_open_context(ctx);
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index ce98fe5264acd..13b4ee7c6febb 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -908,10 +908,15 @@ static inline void set_pnfs_layoutdriver(struct nfs_server *s,
 
 static inline void unset_pnfs_layoutdriver(struct nfs_server *s)
 {
 }
 
+static inline int pnfs_enabled_sb(struct nfs_server *nfss)
+{
+	return 0;
+}
+
 static inline int
 pnfs_commit_list(struct inode *inode, struct list_head *mds_pages, int how,
 		 struct nfs_commit_info *cinfo)
 {
 	return PNFS_NOT_ATTEMPTED;
-- 
2.56.1

