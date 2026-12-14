Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289002;
	b=n3Reqe/IaUXzeuTA+vp867PvXdhNmliQ7BMb+YPGzyXn0OGfrJMmJ2BqX1DmdWu41hjb
	 P39Khnksy4VZMxHadXOJ//yRGuJ81u6GSU5+TlKF+3OiHWLisPs6I0rwHChV/nYXUgqlY
	 RMfsAiluWDOYEN+ztTuW5qkTIRIjplTWt0D0eInhluU8p49bZIIKaDJX1QKrp+PE21Cz8
	 LcooGQoyfTM280maUaVb8s399vC3jiKpxoGN8sfu6x/yO21F2wJOTsYUhhKweak7XlrzE
	 B+M9j98g7fK/nghjHRoHtPoVIJldAe6GstGrcG3NM8Ti8Sn8nAp88oCd2VXPdkQMIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289002;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UUb1B4dkwn7O+wtn0rIGsaTEVal6m7vAkH+x8dxTw7Q=;
	b=lPwNozvg1ik1UWjlns1NN9/CAuRAj1+D8BL6A892m8VaVWTh8nFhh19QXf18WuG2wMi0
	 xd9ACmwAfsZdHejWaFzadn4Sq/3UuqyrSgCVpQl/NgudOmMIi3Khiu2khC11hQ9aPRBzB
	 JpFDLe2vc9CCPO0u94EZ0rTDXKOYkLw3Wk28cCVKuF4SxRMdnej1VV0nYLEzy7Q+IDLPg
	 DwgwQoexV04oGQUjSvyrBopLojxpNhH8dO81gsyFCa9IP2Ur25i0MKFHnzs9NmL5xnix1
	 MibT7SqLvZf2YsLzZ80f/sPvH5KNUi4PmuXcP9SYDaNplNnWga21wdVtrvgNC5kUrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXKSvGGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AAB606A331;
	Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXKSvGGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419E31F01567;
	Mon, 14 Dec 2026 22:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289002;
	bh=UUb1B4dkwn7O+wtn0rIGsaTEVal6m7vAkH+x8dxTw7Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HXKSvGGDRjXAMP2/nN6YdwdNMzK9AvzffuWvNjIH+12d3MJDlJ7gWSyn3sJm5iu4y
	 OjAl4nYrS5vGCfXxoLcMwtBxhYhxouyNV/XgxXjTB4Qm1ruGM1slge4Szk8PvURy+f
	 7AimAeEiB0oq4mY57AWMGkRnVjP43xmLKgWR7wxAI0BUEo/wiiEld9CDxcyqVG8+Ee
	 w85BMuLqGD1liUzI7ivWExNKEz2P1dB8U4sBj6dcmF72+q5I9FRjLLAJkpCuLH17vw
	 J+9MLKRjNWYUBI74rGmhjbA/ZGuGif3MYqkhKkGE9Thv0suuxsDSnj2wAhgD1wFEyE
	 woX7UJNy57V5w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:07 +0100
Subject: [PATCH 3/6] fs: free up FMODE_EXEC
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
Message-Id: <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5663; i=brauner@kernel.org;
 h=from:subject:message-id; bh=wqlCmbsd5Yc5E61DcpkgFOcpeW/UJqkF0lsKHm0Y4K4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQVfn+HCSB8JTeAIZCfYtrNbdLhm8Bp3GBQx
 jtwL/1N8RmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0FQAKCRCOsFbVPuyx
 LXOpD/4tm4KDgVZDaevCnO61ENUPUoq4kd4kJ3BIz5sFvLdKPJKJMiOjyouWo5tNGrSK5vKeBIB
 vXg/vpuRCj1mfH/uCAWzcp4jGB2GEFxgBiaRZXJqQZAzwvtLebjVkNfQ7ZnGNk0xfWhK+ziY/0x
 M5YUdyv6lYiAmyTtltqNJZWFb/ewQyakm/eEXlQtoFSIW8DGzCQTZk7EP4Du3VAYwkEo5ysJIUl
 f+BNbhwSmpxejLAi9OZEh4QLuc0GNErCr7sUYlv9PSR3418cwfZgM66T+Auhm1vuabgf6ZuLrdd
 bUQpciHwphO/iwBysB1j8A5pfBg5KmNqkIvYyxCYvVAMZYowLd/jPFmDCCjHS/uKsYxpZG/1udL
 vdEBLtoju7bzD/X1anyUcMlQATSGpll6lD1JNKg5G4OcICr+AjKBNYOeg8VdTEfmixFCV7SJ6hH
 9g8/beosY/lnTX9mHrlyBJ0TLdAYJWM+Zw7z8qSj/1cwVHvHNtPJ6snmJdqGmEecX4jcPoVr2xz
 Ep7hVpbRA0t7tosT2W/BH0XuQW7wDJzwk8vmzk/LmKob8oejwwDO1eBhodvbRu6g+LimPyYYHqp
 B6w44DY8dnKAcDF8S4Rvr+59kzbgOOR9kXDRINTovg2RnAYfapGfH+SoXqMmCh3knbvtdD5gWio
 zhtDxZd5lr/A2Tg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FMODE_EXEC is never set in file->f_mode. OPEN_FMODE() only keeps the
access mode of the open flags so the bit never makes it from the open
flags into f_mode. execve() passes it as __FMODE_EXEC in the open flags
and that's where the LSMs, fsnotify and NFS test for it, in
file->f_flags.

Now that NFS doesn't use FMODE_EXEC anymore define __FMODE_EXEC as a
kernel internal open flag next to __O_REGULAR and free up FMODE_* bit 5.
__FMODE_EXEC keeps its value so nothing changes for the open flags and
fcntl_init() still makes sure that it doesn't alias an open flag.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/notify/fanotify/fanotify_user.c |  2 +-
 include/linux/fcntl.h              | 11 +++++++++++
 include/linux/fs.h                 |  7 +++----
 include/uapi/asm-generic/fcntl.h   |  4 ++--
 security/apparmor/lsm.c            |  2 +-
 security/tomoyo/tomoyo.c           |  2 +-
 6 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
index 63c9759fc3b0..29be75b8660b 100644
--- a/fs/notify/fanotify/fanotify_user.c
+++ b/fs/notify/fanotify/fanotify_user.c
@@ -200,7 +200,7 @@ static void fanotify_perm_watchdog_group_add(struct fsnotify_group *group)
  *
  * Internal and external open flags are stored together in field f_flags of
  * struct file. Only external open flags shall be allowed in event_f_flags.
- * Internal flags like FMODE_EXEC shall be excluded.
+ * Internal flags like __FMODE_EXEC shall be excluded.
  */
 #define	FANOTIFY_INIT_ALL_EVENT_F_BITS				( \
 		O_ACCMODE	| O_APPEND	| O_NONBLOCK	| \
diff --git a/include/linux/fcntl.h b/include/linux/fcntl.h
index 204e16bbe263..ff0c3e04e1b3 100644
--- a/include/linux/fcntl.h
+++ b/include/linux/fcntl.h
@@ -16,6 +16,17 @@
 /* List of all valid flags for openat2(2)'s how->flags argument. */
 #define VALID_OPENAT2_FLAGS	(VALID_OPEN_FLAGS | OPENAT2_REGULAR)
 
+/*
+ * Kernel-internal open flag for files opened for execution by execve() and
+ * execveat(), including interpreters and AT_EXECVE_CHECK. It propagates
+ * through op->open_flag into f->f_flags where LSMs and fsnotify test it. It
+ * is never set in f->f_mode.
+ *
+ * Bit 5 is not claimed by any O_* flag on any architecture. fcntl_init()
+ * enforces that it never aliases an open-flag bit.
+ */
+#define __FMODE_EXEC		(1 << 5)
+
 /*
  * Kernel-internal carrier for OPENAT2_REGULAR. The UAPI bit lives in the
  * upper 32 bits of open_how::flags so open()/openat() cannot encode it.
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 352fb2c31471..687c609b0086 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -115,8 +115,9 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define FMODE_PREAD		((__force fmode_t)(1 << 3))
 /* file can be accessed using pwrite */
 #define FMODE_PWRITE		((__force fmode_t)(1 << 4))
-/* File is opened for execution with sys_execve / sys_uselib */
-#define FMODE_EXEC		((__force fmode_t)(1 << 5))
+
+/* FMODE_* bit 5 */
+
 /* File writes are restricted (block device specific) */
 #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
 /* File supports atomic writes */
@@ -3689,8 +3690,6 @@ ssize_t simple_attr_write_signed(struct file *file, const char __user *buf,
 
 int __init list_bdev_fs_names(char *buf, size_t size);
 
-#define __FMODE_EXEC		((__force int) FMODE_EXEC)
-
 #define ACC_MODE(x) ("\004\002\006\006"[(x)&O_ACCMODE])
 #define OPEN_FMODE(flag) ((__force fmode_t)((flag + 1) & O_ACCMODE))
 
diff --git a/include/uapi/asm-generic/fcntl.h b/include/uapi/asm-generic/fcntl.h
index 883cfd7de2ef..b716764b2914 100644
--- a/include/uapi/asm-generic/fcntl.h
+++ b/include/uapi/asm-generic/fcntl.h
@@ -5,7 +5,7 @@
 #include <linux/types.h>
 
 /*
- * FMODE_EXEC is 0x20
+ * __FMODE_EXEC is 0x20
  * These cannot be used by userspace O_* until internal and external open
  * flags are split.
  * -Eric Paris
@@ -22,7 +22,7 @@
 /* (1 << 2) must not be used -- it collides with flags on alpha, sparc */
 /* (1 << 3) must not be used -- it collides with flags on alpha, mips, parisc, sparc */
 /* (1 << 4) must not be used -- it collides with flags on mips */
-/* (1 << 5) is free */
+/* (1 << 5) must not be used -- it is the kernel-internal __FMODE_EXEC */
 #ifndef O_CREAT
 #define O_CREAT		(1 << 6)	/* not fcntl */
 #endif
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5f4abc4eab8..b9c526dcd9af 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -477,7 +477,7 @@ static int apparmor_file_open(struct file *file)
 	 * implicit read and executable mmap which are required to
 	 * actually execute the image.
 	 *
-	 * Illogically, FMODE_EXEC is in f_flags, not f_mode.
+	 * Illogically, __FMODE_EXEC is in f_flags, not f_mode.
 	 */
 	if (file->f_flags & __FMODE_EXEC) {
 		fctx->allow = MAY_EXEC | MAY_READ | AA_EXEC_MMAP;
diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
index c66e02ed8ee3..6453669bdd7e 100644
--- a/security/tomoyo/tomoyo.c
+++ b/security/tomoyo/tomoyo.c
@@ -328,7 +328,7 @@ static int tomoyo_file_fcntl(struct file *file, unsigned int cmd,
 static int tomoyo_file_open(struct file *f)
 {
 	/* Don't check read permission here if called from execve(). */
-	/* Illogically, FMODE_EXEC is in f_flags, not f_mode. */
+	/* Illogically, __FMODE_EXEC is in f_flags, not f_mode. */
 	if (f->f_flags & __FMODE_EXEC)
 		return 0;
 	return tomoyo_check_open_permission(tomoyo_domain(), &f->f_path,

-- 
2.53.0

