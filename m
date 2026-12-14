Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288999;
	b=RMGxqKpkHuRRnyGi5uMEmww+G5kLjQuKPidQWHCx+Nw5SU6gQ+AXb4P/hpK+EbKBWuQz
	 yX1wyxrFG6wV+G1YGFAAoP0zDfeLbR0dUAVrGsZJWpWm6LvePYTZGfLhSVp7e5gniaHMr
	 0POD9qaNdMHr7PFyydXi3sRvF5tkUzRwzgqIAIR5lA+Y/BClsI5DlosAtRugwlJiV/FQ+
	 4XSghEGw5Wm+wOn3A/j6gRc4qEabeyw6CeYiCgdeOYUGh+ESI6EbjArCOpynpthlSGK81
	 rnrQTc2ttmUxbu7h6TZOM53iNs1PhUuDMaMXtdxHRI8bjcGQaQFuQIkPv2jwBtfZD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288999;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w+zpxTSy3fXP/otqZ6dtzrC8QAo07flDorm4u2ZLYtQ=;
	b=5N9NxcfHi/l2LGSQSGe+6tpIBnXsQdn7CUP6bxOpFvkR2/l4Vl5jngsklCvlLWD1E/h9
	 ZPPWIDw1aoiSSg5m18LwmB+NX52Jlnwdk6aSqFRwp36uGA37+x0/1pW7VA/M+pa5eOSmO
	 IpDDe46mnw94jilDe63ic3QZr/wGly2Kr7LRWALOaRkkFhI+4ojJnOH85a4+n+BGiTOfG
	 UB4yJB99K4h6r7zJIwgzAMlBrol5TIlcp9dozW3YcLZUSSJw9fi1E7gN3MTcMvqBjJ5wJ
	 zNTkGd0yHd/BDWG2jn/9QV+xaj0o17+gucrvsW1Zt5MBAhSackuhCuDrbZebQdgDVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tng1bSJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3572606A31F;
	Mon, 14 Dec 2026 22:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tng1bSJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121C41F01567;
	Mon, 14 Dec 2026 22:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288998;
	bh=w+zpxTSy3fXP/otqZ6dtzrC8QAo07flDorm4u2ZLYtQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Tng1bSJ7Ettz5kSAIi1UCzxu4txoehtav02q4JZhgjTfoIsldS19qWXTQFNJx7Dae
	 m+9SlPqOH6M8aY1nEgjJd8nEXekzfOjmAlehXjbF2RAJTjytJsAehrKzcttNi6F3cH
	 aPi6gBcmQ1DDJtXZom2nx6namCTB4ioygz0Gn8JhzvBqMzFoMnxLjJNU1lFEF9wzQJ
	 SJy/GZiUCnDkTq/UVGgxxLA5Q6Ezzni5QR4EzPDbLW2QX0JaY94AGE/xBolqPpJAgu
	 MpuasBCyPYCb3PxJJaRVLgWBOz8hIHVBC2HBSLpzvPLMBF64gjzt71eNfK9zFMJ+3j
	 8dBdhDFQX+InQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:06 +0100
Subject: [PATCH 2/6] nfs: don't use FMODE_EXEC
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
Message-Id: <20261214-work-fmode-cleanups-v1-2-5ca8e0129dc6@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5622; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Ic1P1o+MkfJv6R5xFi53h9wbTc4I6E1fgB0wUl5/L3I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQT47kXqCgYnWVqydomhcw7A3FnF7CVOtFoi
 MhM6iNMS5qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0EwAKCRCOsFbVPuyx
 LbNzD/9oZuoCaxiZmT+d8l+kxDompa/20GnH0cN1lmWEWEmIdePGTF0V6FeojWjh+iZVNZa5u7w
 uUpj137Tq14CoxvVSlF7Qdxd5Wp63tTKWBzfqy4o/JJjZpjsPYTNrgZz3mLwd5JpxufVLCrJRvZ
 82HkJjpuPiI0WZeNFcsrFcpGwX7fZWmqxkAyLlVE4p1HxGUAqUhMSRprIseHjmmCGn0/kSC2CcG
 sydL5y3BOcMKwII2nQhIk8xeW6jhsa6dlmnPqUxDsfJA5RSZ4SOY+aEK9ja2kFwfLmLESePCUgA
 x/KCx9HEB4RW8IGnisNx9lFwH31RsWaMVI72D2MmleZuL74hHxsi/MGaYlmxH5UtpLEwmqMMi3S
 K0vAHLozhJwtgnRVQ4x/pTTox/6QfYgxCI1KX0amZP8h8Mjc0MDH+5PVp4pIzrYzvrTY6FK2+/b
 J9t7jgZ/OlU15WBDCKF6z1twunuHm2/SjKEJWDzjO5L1ydfFypjZYnv1nrTWkkhE2kjjK21N4S0
 XxgGpAp/zDb7bI7Vt9n4msWbJelgDuhKarxBZwH72XmsDRy9vdtREENCAlsiApMJwvkezavrLvM
 sjViqAHiBq/hNekP6paZTz787oZ9h4+jJkYoDhEi5T6E6aawZLU71CQHnUqUWF2gJXu9gLptMSf
 aNQ5EMn6mARo15w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FMODE_EXEC is never set in file->f_mode. The only place the bit is ever
raised is in the open flags as __FMODE_EXEC. NFS copies it from the open
flags into nfs_open_context->mode and tests it there. So NFS is the only
user of FMODE_EXEC as an fmode_t value and we can't reuse the bit for
something else as long as it does that.

Add NFS_FMODE_EXEC for nfs_open_context->mode. It uses the same value as
FMODE_EXEC so nothing changes. That includes the trace output. The trace
events that print nfs_open_context->mode use a new NFS specific helper
that knows about NFS_FMODE_EXEC and the generic helper doesn't print the
exec bit anymore as it's never set in f_mode.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/internal.h        | 5 ++++-
 fs/nfs/nfs4proc.c        | 6 +++---
 fs/nfs/nfs4trace.h       | 2 +-
 fs/nfs/nfstrace.h        | 4 ++--
 include/linux/nfs_fs.h   | 2 ++
 include/trace/misc/fs.h  | 3 +--
 include/trace/misc/nfs.h | 7 +++++++
 7 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f145..a5fbae20b99d 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -46,7 +46,10 @@ static inline bool nfs_lookup_is_soft_revalidate(const struct dentry *dentry)
 
 static inline fmode_t flags_to_mode(int flags)
 {
-	fmode_t res = (__force fmode_t)flags & FMODE_EXEC;
+	fmode_t res = 0;
+
+	if (flags & __FMODE_EXEC)
+		res |= NFS_FMODE_EXEC;
 	if ((flags & O_ACCMODE) != O_WRONLY)
 		res |= FMODE_READ;
 	if ((flags & O_ACCMODE) != O_RDONLY)
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..d9fd7abf2925 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -1292,14 +1292,14 @@ static bool nfs4_clear_cap_atomic_open_v1(struct nfs_server *server,
 
 static fmode_t _nfs4_ctx_to_accessmode(const struct nfs_open_context *ctx)
 {
-	 return ctx->mode & (FMODE_READ|FMODE_WRITE|FMODE_EXEC);
+	return ctx->mode & (FMODE_READ|FMODE_WRITE|NFS_FMODE_EXEC);
 }
 
 static fmode_t _nfs4_ctx_to_openmode(const struct nfs_open_context *ctx)
 {
 	fmode_t ret = ctx->mode & (FMODE_READ|FMODE_WRITE);
 
-	return (ctx->mode & FMODE_EXEC) ? FMODE_READ | ret : ret;
+	return (ctx->mode & NFS_FMODE_EXEC) ? FMODE_READ | ret : ret;
 }
 
 static u32
@@ -2702,7 +2702,7 @@ static int nfs4_opendata_access(const struct cred *cred,
 		return 0;
 
 	mask = 0;
-	if (fmode & FMODE_EXEC) {
+	if (fmode & NFS_FMODE_EXEC) {
 		/* ONLY check for exec rights */
 		if (S_ISDIR(state->inode->i_mode))
 			mask = NFS4_ACCESS_LOOKUP;
diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index b5c89eeef2bc..9178fac2b2f4 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -617,7 +617,7 @@ DECLARE_EVENT_CLASS(nfs4_open_event,
 			 show_nfs4_status(__entry->error),
 			 __entry->flags,
 			 show_fs_fcntl_open_flags(__entry->flags),
-			 show_fs_fmode_flags(__entry->fmode),
+			 show_nfs_fmode_flags(__entry->fmode),
 			 MAJOR(__entry->dev), MINOR(__entry->dev),
 			 (unsigned long long)__entry->fileid,
 			 __entry->fhandle,
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..063c013cebfa 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -543,7 +543,7 @@ TRACE_EVENT(nfs_atomic_open_enter,
 			"flags=0x%lx (%s) fmode=%s name=%02x:%02x:%llu/%s",
 			__entry->flags,
 			show_fs_fcntl_open_flags(__entry->flags),
-			show_fs_fmode_flags(__entry->fmode),
+			show_nfs_fmode_flags(__entry->fmode),
 			MAJOR(__entry->dev), MINOR(__entry->dev),
 			(unsigned long long)__entry->dir,
 			__get_str(name)
@@ -584,7 +584,7 @@ TRACE_EVENT(nfs_atomic_open_exit,
 			-__entry->error, show_nfs_status(__entry->error),
 			__entry->flags,
 			show_fs_fcntl_open_flags(__entry->flags),
-			show_fs_fmode_flags(__entry->fmode),
+			show_nfs_fmode_flags(__entry->fmode),
 			MAJOR(__entry->dev), MINOR(__entry->dev),
 			(unsigned long long)__entry->dir,
 			__get_str(name)
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index d2c716322c6f..ea352d0c26b3 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -103,6 +103,8 @@ struct nfs_open_context {
 	struct rpc_cred __rcu *ll_cred;	/* low-level cred - use to check for expiry */
 	struct nfs4_state *state;
 	fmode_t mode;
+/* Opened by execve(); private to NFS, never set in file->f_mode */
+#define NFS_FMODE_EXEC		((__force fmode_t)(1 << 5))
 
 	int error;
 	unsigned long flags;
diff --git a/include/trace/misc/fs.h b/include/trace/misc/fs.h
index 7ead1c61f0cb..f6860b8a9a2a 100644
--- a/include/trace/misc/fs.h
+++ b/include/trace/misc/fs.h
@@ -43,8 +43,7 @@
 #define show_fs_fmode_flags(x) \
 	__print_flags(x, "|", \
 		__fmode_flag(READ), \
-		__fmode_flag(WRITE), \
-		__fmode_flag(EXEC))
+		__fmode_flag(WRITE))
 
 #ifdef CONFIG_64BIT
 #define show_fs_fcntl_cmd(x) \
diff --git a/include/trace/misc/nfs.h b/include/trace/misc/nfs.h
index 3146813fc4fe..aa0038a35910 100644
--- a/include/trace/misc/nfs.h
+++ b/include/trace/misc/nfs.h
@@ -359,6 +359,13 @@ TRACE_DEFINE_ENUM(IOMODE_ANY);
 		{ IOMODE_RW,			"RW" }, \
 		{ IOMODE_ANY,			"ANY" })
 
+/* nfs_open_context::mode */
+#define show_nfs_fmode_flags(x) \
+	__print_flags(x, "|", \
+		{ (__force unsigned long)FMODE_READ,		"READ" }, \
+		{ (__force unsigned long)FMODE_WRITE,		"WRITE" }, \
+		{ (__force unsigned long)NFS_FMODE_EXEC,	"EXEC" })
+
 #define show_nfs4_seq4_status(x) \
 	__print_flags(x, "|", \
 		{ SEQ4_STATUS_CB_PATH_DOWN,		"CB_PATH_DOWN" }, \

-- 
2.53.0

