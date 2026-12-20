Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797027;
	b=L0BRV3VqyM8MdxpHc/JipjEWwBi+QysjxzNHLoPCXEkhC9Nb/Ur8UTOE0J+RB1X0zL4Q
	 SRk3yUvarEIbQxROGr6F9KtKCGn5XL+N5w/tzxB4kowZK48hiLsgzYhr8BNzvUt8XU8S4
	 cWaP1rNCPISZtpGE4ocnHAjgxjYrnzUIYE1Kpt1yZCahcrWF8c8R12LT3367LaBqdmfBs
	 jp9SdLvyW+/50JocgbMDLOIuwAS92si95Y3Mt1uyUwWZNKhs1EcpUNKO2FQcE/x46YZRy
	 GBvNpPDKJLgo27qmvIM7pRqbxb2E4+mPVbGLh6w91brj2KgclHtufJwyGr8y0A4SRdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GeIUgs5TV4mW5FjZ7jKxljikNuXh6w/nh97ZQAGpHi0=;
	b=x3Mxro0PJMSJKzwF+hn+jXWbghQv8UY8P07Wax+r1lQqBBfIKxufoPUpWnPflpJ9xbVD
	 99CkKiJ36W+TzsiuoeBXNPICrha6jrGEL1xbZTt8xF3Kas8AUh6WPpAjh1ECGpT2di7kn
	 mzfYj+skZemabBNlT8CGrLKtig++A2XZrks2Mz6NGNR/J69ZRClZDEt3IAVmw0JtKz/EY
	 ghq+XC6Y1KM1r5T5QxXwoEXCLxks6KtPbLzznFn4clCzHSFSKjVA6ePjUK/1CUqjzQ6vI
	 VViDZyAnasjPvwxxqcn6E36WQzodT76d6HmveLbsSmOi6S35ajBluCJwh/hzpXJQwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuehQV6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B5890606A336;
	Sun, 20 Dec 2026 20:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuehQV6d
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E276B1F000D9;
	Sun, 20 Dec 2026 20:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797027;
	bh=GeIUgs5TV4mW5FjZ7jKxljikNuXh6w/nh97ZQAGpHi0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XuehQV6dA6eDWSNwtaQNpLLyYUZ8PaFZ/tZNN5rlG4XQNSjMPsu6KFi7aGEeYVh0w
	 wrq2lgz5RlmNZq/lsyRQVk5yHAc6KkEDzn9WMqF6UFuiOmYRKDVzC7t3I7/+VBmsgX
	 NqBQHYGB0n/ZdkYWmrSps/+PczQT3C9wQGIx1fT33bUOfsvO8MK5+beCCmX5VvpwfA
	 qicBvEjzfvqhFd0OP6iMXNVAOcTwi3LE4AGj/C3gMsgcXon044+AeL5kPQUbsgsTNp
	 M6hX81z3ZlnHXed9uGPJdlIhYQJ6i/YSLqoMLCkmT6VAm/sjoPN9kTeTKx7xAWNiM+
	 IJgW5ojQONeLA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH v9 08/15] smb: client: Clear idmap/SPNEGO caches when the last session is unloaded
Date: Sun, 20 Dec 2026 22:03:01 +0200
Message-ID: <20261220200308.2963925-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220200308.2963925-1-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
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

CIFS caches cifs.idmap and cifs.spnego keys in module-owned keyrings
that are only destroyed in module_exit().

Once keys pin the kernel module of the key type, the cached entries will
retain CIFS pinned after the last SMB session has been torn down.

When cifs is a module that can be unloaded, clear the idmap and SPNEGO
cache keyrings from a work item when the last session is freed, and
flush both key types outside cifs_session_mutex. Queue the work on
system_dfl_long_wq, as the flush can wait for a grace period, and wait
for it from normal process context while keeping workqueue and
noreclaim socket-demux session releases non-blocking and reclaim-safe.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/smb/client/cifs_spnego.c |  7 ++++++
 fs/smb/client/cifsacl.c     |  7 ++++++
 fs/smb/client/cifsfs.c      |  4 ++++
 fs/smb/client/cifsproto.h   | 10 +++++++++
 fs/smb/client/misc.c        | 45 +++++++++++++++++++++++++++++++++++--
 5 files changed, 71 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
index 3088f3643406..ed4eca705ced 100644
--- a/fs/smb/client/cifs_spnego.c
+++ b/fs/smb/client/cifs_spnego.c
@@ -15,6 +15,7 @@
 #include <linux/key-type.h>
 #include <linux/keyctl.h>
 #include <linux/inet.h>
+#include <linux/ratelimit.h>
 #include "cifsglob.h"
 #include "cifs_spnego.h"
 #include "cifs_debug.h"
@@ -200,6 +201,12 @@ cifs_get_spnego_key(struct cifs_ses *sesInfo,
 	return spnego_key;
 }
 
+struct key_type *cifs_spnego_clear_cache(void)
+{
+	keyring_clear(spnego_cred->thread_keyring);
+	return &cifs_spnego_key_type;
+}
+
 int
 init_cifs_spnego(void)
 {
diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index fd5a0b72f574..5840ea9c0a4d 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -13,6 +13,7 @@
 #include <linux/string.h>
 #include <linux/keyctl.h>
 #include <linux/key-type.h>
+#include <linux/ratelimit.h>
 #include <uapi/linux/posix_acl.h>
 #include <linux/posix_acl.h>
 #include <linux/posix_acl_xattr.h>
@@ -539,6 +540,12 @@ sid_to_id(struct cifs_sb_info *cifs_sb, struct smb_sid *psid,
 	return 0;
 }
 
+struct key_type *cifs_idmap_clear_cache(void)
+{
+	keyring_clear(root_cred->thread_keyring);
+	return &cifs_idmap_key_type;
+}
+
 int
 init_cifs_idmap(void)
 {
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..59fdd0a50fe0 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -2293,6 +2293,7 @@ init_cifs(void)
 
 out_clean_proc:
 	cifs_proc_clean();
+	cifs_cancel_session_cache_clear();
 	exit_cifs_idmap();
 out_cifs_swn_init:
 #ifdef CONFIG_CIFS_SWN_UPCALL
@@ -2341,6 +2342,9 @@ exit_cifs(void)
 	unregister_filesystem(&smb3_fs_type);
 	cifs_proc_clean();
 	cifs_release_automount_timer();
+	flush_workqueue(serverclose_wq);
+	flush_workqueue(cifsiod_wq);
+	cifs_cancel_session_cache_clear();
 	exit_cifs_idmap();
 #ifdef CONFIG_CIFS_SWN_UPCALL
 	cifs_genl_exit();
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index df5837ace319..263801719fb1 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -58,8 +58,18 @@ do {									\
 } while (0)
 int init_cifs_idmap(void);
 void exit_cifs_idmap(void);
+struct key_type *cifs_idmap_clear_cache(void);
+void cifs_cancel_session_cache_clear(void);
 int init_cifs_spnego(void);
 void exit_cifs_spnego(void);
+#ifdef CONFIG_CIFS_UPCALL
+struct key_type *cifs_spnego_clear_cache(void);
+#else
+static inline struct key_type *cifs_spnego_clear_cache(void)
+{
+	return NULL;
+}
+#endif
 const char *build_path_from_dentry(struct dentry *direntry, void *page);
 char *__build_path_from_dentry_optional_prefix(struct dentry *direntry,
 					       void *page, const char *tree,
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index e0110f2a8a1b..9f6b3bbe4604 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -9,7 +9,10 @@
 #include <linux/slab.h>
 #include <linux/ctype.h>
 #include <linux/mempool.h>
+#include <linux/mutex.h>
+#include <linux/sched.h>
 #include <linux/vmalloc.h>
+#include <linux/workqueue.h>
 #include "cifsglob.h"
 #include "cifsproto.h"
 #include "cifs_debug.h"
@@ -33,6 +36,11 @@ struct tcon_list {
 	struct cifs_tcon *tcon;
 };
 
+/* Serialize session admission with deferred idmap/SPNEGO cache clearing. */
+static DEFINE_MUTEX(cifs_session_mutex);
+static void cifs_cache_clear_workfn(struct work_struct *work);
+static DECLARE_WORK(cifs_cache_clear_work, cifs_cache_clear_workfn);
+
 /* The xid serves as a useful identifier for each incoming vfs request,
    in a similar way to the mid which is useful to track each sent smb,
    and CurrentXid can also provide a running counter (although it
@@ -74,7 +82,6 @@ sesInfoAlloc(void)
 
 	ret_buf = kzalloc_obj(struct cifs_ses);
 	if (ret_buf) {
-		atomic_inc(&sesInfoAllocCount);
 		spin_lock_init(&ret_buf->ses_lock);
 		ret_buf->ses_status = SES_NEW;
 		++ret_buf->ses_count;
@@ -86,10 +93,36 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->chan_lock);
 		get_random_bytes(&ret_buf->enc_nonce_high,
 				 sizeof(ret_buf->enc_nonce_high));
+
+		mutex_lock(&cifs_session_mutex);
+		atomic_inc(&sesInfoAllocCount);
+		mutex_unlock(&cifs_session_mutex);
 	}
 	return ret_buf;
 }
 
+static void
+cifs_cache_clear_workfn(struct work_struct *work)
+{
+	struct key_type *idmap = NULL, *spnego = NULL;
+
+	mutex_lock(&cifs_session_mutex);
+	if (!atomic_read(&sesInfoAllocCount)) {
+		idmap = cifs_idmap_clear_cache();
+		spnego = cifs_spnego_clear_cache();
+	}
+	mutex_unlock(&cifs_session_mutex);
+
+	if (idmap)
+		key_gc_flush(idmap, spnego);
+}
+
+void
+cifs_cancel_session_cache_clear(void)
+{
+	cancel_work_sync(&cifs_cache_clear_work);
+}
+
 void
 sesInfoFree(struct cifs_ses *buf_to_free)
 {
@@ -101,7 +134,6 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 	}
 
 	unload_nls(buf_to_free->local_nls);
-	atomic_dec(&sesInfoAllocCount);
 	kfree(buf_to_free->serverOS);
 	kfree(buf_to_free->serverDomain);
 	kfree(buf_to_free->serverNOS);
@@ -117,6 +149,15 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 		kref_put(&iface->refcount, release_iface);
 	spin_unlock(&buf_to_free->iface_lock);
 	kfree_sensitive(buf_to_free);
+
+	if (atomic_dec_and_test(&sesInfoAllocCount) &&
+	    IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		queue_work(system_dfl_long_wq, &cifs_cache_clear_work);
+		if (!(current->flags &
+		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+		       PF_MEMALLOC_NOIO)))
+			flush_work(&cifs_cache_clear_work);
+	}
 }
 
 struct cifs_tcon *
-- 
2.47.3

