Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124122;
	b=o0JpcYZb0xexy+PdHYdztRPoplRLiY+A+UpUj/xOM+jyxg/J4Tk7lXZuYIs3XP/+YmBQ
	 SbPJQD3womIZhnElg4eWB+JTfLQFSVsysU2HueB6EnR1R+yTLzYUix3ciRsUZs4SdtPgj
	 852B5itYEUPZnwm+CuyFXTkCOqWmcWb/z/51p6Pna/FGz8SawT/SjEG3iVPw0QTkt5Q7x
	 tVd7boxAGM6hm3GfyNi8YYatJnYhdSkEKgZb+h2/JZhzYe8eiQe2xd5w8NWet5B4yOihk
	 zN30zk4lZtSAygsWknLePn6rxyUrqJ5IT9bDQayGZVfBI0Go11SoO4Ro3c7MnVhxCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
	b=RTI3uTpnQq03zGmIfR47JBtVTa5JQK8TLY3JHKky52DgTCnwuPjtTM1KiBRCcPqOVZBr
	 cNkKGLu779bjgTD2IIynPFse0yp92M4oEfwGf3/wB18QYfMuJ00K68/oa2/qCugOI9Myw
	 sxFUV/KOxmEgvhwQqoS+Uh0GgQzt5T4RsBivq64wQXIsLSmGHetf/q2v7vL2vk+VRDo+2
	 BXzj7fMOmeSQzTy1zzAld/rTgNVQ8ovh/wN3T/5LOvYgzPNu1kN4MyRkWNfNLV5SjxcPT
	 u5fWFw1avWwT+DCeTsQPtUIeiY+6g+/HHDdrS9tiO57upXvZG3bOMv7L0pJeOj1LG9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=XYTbdQzp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCA8606A32A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCA8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=XYTbdQzp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so70583035e9.0
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124120; x=1796728920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
        b=XYTbdQzpDu/tKdindvIkYA1lY/CFew+U/0i3DwZyz1K5geTh5JVxzgEeXy8Ei1Qvxd
         sIFfx90MIV4k1ldognCCLaykRZNNSUjjAbigeliM2J+cE+8u4rArRtbQ7kriXpoQV9HG
         MHSwa6Zi29x8j0zNcsKqiU/MSXKbci4MWTSHBdIIKefRvQtGNPWgG+bkd010xmpZ1MUs
         vMbsrCmNtu5Vq9Nfx5+xZ93pjk2aMIPuNCN4KuMWUDsdvOUvJDcDL2B4g8wGe6d0OiT6
         5/NRuBoZqF5IZXfbGy5o5r5pFz68PIQ7EjCz7lOMb3Oy4A5r0dIoNTcr437UTQh23/8A
         xJ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124120; x=1796728920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
        b=f5z1Nh1/4QC1cKWT8KKibCeWudHCKAeOY/eFrFcHN2QCE8B2F2LMv9npDQfZe1RDsf
         OTp5zZmTFWZ4wQwQTYbAoJP9p+kNfNnPzkh28/GK5gAuGoHmnBmX31dZhcbsJyNFsBPp
         l48Xbk1hX7xFksUm5DEHxYxo8eGrMVcoznuh/xPNpftxdZqGBfhvB2YvsthkuqkfUvM6
         kWZN6uTiiHzILrJfvttyd0Zq6tqWw441KJESX7R4NscYdpnkxYFPphQstnB7h5RwvRc/
         1rYzGaPXms2ucEmjB996JdCUHa6BOhdcuxFs6DGF2xjLRTJRgzbxoh6X6PvpJ2YQWjI6
         uhUw==
X-Gm-Message-State: APuU4Z+8OUsRxQ1AbVfl2hUDuAb0YlY4bZseOxPDG0dh6HN9PTnraui7
	25I2Rtc6ZM9+uDI7nJ0+dETLyj/Xt98bIdX5NXA1ikHmgJXMLU7dufpZEyiEO4/hkSf1Q4dtJeR
	pFnh8
X-Gm-Gg: AZFdTZeBGqhmcqOL2AE2rOkJ/QWY3aLhgqpyeHTC4C6CjFgpNnVUjd+yBNkKV9kAlsH
	nzBcKXvXogq34syXNzn11WEbb3xrsefnQRDSlVgNgQl5bbIs5hQ/uBqstW+eWQvTdBlri/yo8cD
	rkwdcMzukGj4UefuV3ITxlP+y0XZM79NhRKFh7oC1maaKH1tLBmXN8jH+nI1WOzK2+8eqji909W
	0qAcarzeb3ffUs4HWvJhe0UgSJ6dHXTUomo6m2jyEOnfaBW+kM07ehzJnMSrHoo0fcJHYvDqe11
	PXEcQrI2lx2xPexkRb2/nvmChvXY7SRiTaU/FHGDmpR8hCvfeqUMJPTDDDHOXW4Y1GQ2W1wTXSl
	J5rKuzEL/4Z3fhLPfkbDAiEgtqGku9rWpxLPW4My1SfMmnAgA47PzClQQ+2CfXj9jxZ2smTPm/Z
	fdrausTCbSjnMSz/0K/xVKdowgiekDFuC7mpbm+3TmqODIXgAMRAdYaSm7NYT5M7l30MmmHK56k
	P4r0JN/n01tsEHMQjF0Gf+gN+z59WnIEaEVikqmtH1EphwAhTVkdTb+9TzqUUFJ+UwfOk6agXYs
	8sw3f+G9/dNOjntpjUG4A9QEQVwR4NhI+0fLwCnElyqgJqzFaJIigjCZbg6kJAvWU9YU7rTWAvB
	qBQs=
X-Received: by 2002:a05:600c:47d6:b0:4bb:aa6b:b7fc with SMTP id 5b1f17b1804b1-4bbaa6bb854mr248664325e9.15.1796124120335;
        Tue, 01 Dec 2026 03:22:00 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:59 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 3/6] nfs: run the direct write completion tail from task_work
Date: Tue,  1 Dec 2026 12:37:16 +0200
Message-ID: <20261201103843.2855815-4-avi@lists.scylladb.com>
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

When a direct write does need the sleepable tail - an unstable reply
requiring a COMMIT, or writes to resend - it still goes through nfsiod.
For an asynchronous request the submitting task is a better place to run
it: nfs_direct_write_finish() only submits further RPC calls, it never
waits for them, so it is safe from task_work, and the submitter is about
to return to userspace anyway.  That removes the workqueue wakeup.

Record the submitting task on the dreq and prefer task_work_add() over
queue_work(), falling back to nfsiod if the task is on its way out.

aio is deliberately left on nfsiod.  task_work_add() must use TWA_SIGNAL
to break the TASK_INTERRUPTIBLE sleep in read_events(), and
io_getevents() turns a pending TIF_NOTIFY_SIGNAL into -EINTR, so aio
would see a spurious error on every completion.  io_uring drains
task_work in its own wait loop and has no such problem.  Kernel threads
and io-wq workers are excluded as well, since they need not reach the
exit-to-user work loop.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c   | 51 ++++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfs/internal.h |  2 ++
 2 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 9531bb1a00b8b..736af5cf2f6eb 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -45,10 +45,11 @@
 #include <linux/file.h>
 #include <linux/pagemap.h>
 #include <linux/kref.h>
 #include <linux/slab.h>
 #include <linux/task_io_accounting_ops.h>
+#include <linux/task_work.h>
 #include <linux/module.h>
 
 #include <linux/nfs_fs.h>
 #include <linux/nfs_page.h>
 #include <linux/sunrpc/clnt.h>
@@ -228,10 +229,12 @@ static inline struct nfs_direct_req *nfs_direct_req_alloc(void)
 static void nfs_direct_req_free(struct kref *kref)
 {
 	struct nfs_direct_req *dreq = container_of(kref, struct nfs_direct_req, kref);
 
 	pnfs_release_ds_info(&dreq->ds_cinfo, dreq->inode);
+	if (dreq->task != NULL)
+		put_task_struct(dreq->task);
 	if (dreq->l_ctx != NULL)
 		nfs_put_lock_context(dreq->l_ctx);
 	if (dreq->ctx != NULL)
 		put_nfs_open_context(dreq->ctx);
 	kmem_cache_free(nfs_direct_cachep, dreq);
@@ -240,10 +243,38 @@ static void nfs_direct_req_free(struct kref *kref)
 static void nfs_direct_req_release(struct nfs_direct_req *dreq)
 {
 	kref_put(&dreq->kref, nfs_direct_req_free);
 }
 
+/*
+ * Remember the submitting task so that the tail of the write completion can be
+ * run from task_work instead of being handed to nfsiod.  That keeps the
+ * COMMIT/resend machinery on the CPU that issued the I/O and saves a workqueue
+ * wakeup per request.
+ *
+ * task_work is only usable when the submitter will actually run it soon:
+ *
+ *  - aio is excluded because task_work_add() has to raise TIF_NOTIFY_SIGNAL to
+ *    break the io_getevents() sleep, which userspace would see as a spurious
+ *    -EINTR.  aio does not need it anyway: aio_complete_rw() can post the
+ *    event from any context.
+ *  - kernel threads and io-wq workers are excluded since they may never reach
+ *    the exit-to-user work loop.
+ *
+ * Anything else - io_uring task context in particular - drains task_work
+ * before it waits, so the completion is picked up immediately.
+ */
+static void nfs_direct_req_set_task(struct nfs_direct_req *dreq,
+				    struct kiocb *iocb)
+{
+	if (is_sync_kiocb(iocb) || (iocb->ki_flags & IOCB_AIO_RW))
+		return;
+	if (current->flags & (PF_KTHREAD | PF_IO_WORKER | PF_EXITING))
+		return;
+	dreq->task = get_task_struct(current);
+}
+
 ssize_t nfs_dreq_bytes_left(struct nfs_direct_req *dreq, loff_t offset)
 {
 	loff_t start = offset - dreq->io_start;
 	return dreq->max_count - start;
 }
@@ -766,10 +797,18 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
 
 	nfs_direct_write_finish(dreq);
 }
 
+static void nfs_direct_write_task_work(struct callback_head *cb)
+{
+	struct nfs_direct_req *dreq = container_of(cb, struct nfs_direct_req,
+						   task_work);
+
+	nfs_direct_write_finish(dreq);
+}
+
 /*
  * Is anything still sitting on this request's commit lists?  Only called once
  * the final reference has been dropped, so the counters cannot change under us
  * and no locking is needed.
  */
@@ -801,10 +840,18 @@ static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 		nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
 		nfs_direct_complete(dreq);
 		return;
 	}
 
+	/* Otherwise prefer the submitting task over nfsiod. */
+	if (dreq->task) {
+		init_task_work(&dreq->task_work, nfs_direct_write_task_work);
+		if (!task_work_add(dreq->task, &dreq->task_work, TWA_SIGNAL))
+			return;
+		/* The task is exiting; fall back to the workqueue. */
+	}
+
 	queue_work(nfsiod_workqueue, &dreq->work); /* Calls nfs_direct_write_schedule_work */
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 {
@@ -1061,12 +1108,14 @@ ssize_t nfs_file_direct_write(struct kiocb *iocb, struct iov_iter *iter,
 		result = PTR_ERR(l_ctx);
 		nfs_direct_req_release(dreq);
 		goto out_release;
 	}
 	dreq->l_ctx = l_ctx;
-	if (!is_sync_kiocb(iocb))
+	if (!is_sync_kiocb(iocb)) {
 		dreq->iocb = iocb;
+		nfs_direct_req_set_task(dreq, iocb);
+	}
 	pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 
 	if (swap) {
 		requested = nfs_direct_write_schedule_iovec(dreq, iter, pos,
 							    FLUSH_STABLE);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f1454..a7142982d5cd6 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -1034,10 +1034,12 @@ struct nfs_direct_req {
 
 	/* commit state */
 	struct nfs_mds_commit_info mds_cinfo;	/* Storage for cinfo */
 	struct pnfs_ds_commit_info ds_cinfo;	/* Storage for cinfo */
 	struct work_struct	work;
+	struct callback_head	task_work;	/* completion via task_work */
+	struct task_struct	*task;		/* submitter, if task_work usable */
 	int			flags;
 	/* for write */
 #define NFS_ODIRECT_DO_COMMIT		(1)	/* an unstable reply was received */
 #define NFS_ODIRECT_RESCHED_WRITES	(2)	/* write verification failed */
 	/* for read */
-- 
2.56.1

