Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863541;
	b=oGDjfidyK2280vI5i5G/x/ENOl8v6CRJdL4CUE2KjlSDfOyOoEt/4NMlV2uDNPjLMGhT
	 o9PrZmzbnRMssj8szhADVuSzArbFrPa++0TbJ6DIAXgEDTjK4VF1KTB1jDkI3J2JziAPh
	 K+yjmVV2M+byPfaSBIliecl8q0hSWVRPphGODymrizUxf/ORQVLeZ9i4P3Kppi+yU9Wxm
	 YO/BvhQ25gVOT2HBUFq5HkCH50v7BfqlzdKAsdTqfN/3AfchjmP3iU8fFzxdSRwwqkmwC
	 QxcAH2VwPQi7r/cX93Py+sTVaoZ847nDQXz+Ww8oCJjJYXcHNO092tzBRq63tBcdqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=89swsG8hezQY34G304WHLD71eew0XTxmKx0Z3gMUyqg=;
	b=eB3Y9IuLQEzzkIlam0fdYTPkfeOyVugIBSpJyd5u2NHW+SUBw4LXZnf+Q6HppoIYG3Rt
	 5XJSKF0ZVHUrB4L5S0+ryatzMAEzEJXdHUnh+R7LodsrzBuNmHJDHv0BhgC9dNGmjRclB
	 EKFTDKo1A0gVptegZ0IMRp9q/d2Y8vvRECwgNu6LkSxkfDPJnbvAtsDmO0+DnOJlu70pF
	 leFVqhbLDUK8SqoPRRatqteApjdrIbUsxjlI/SQqySEjgcVJ3kOla+7v8V7ftvrXneaan
	 yNF6Oi9ZNgTbAA4iIIyXpWDCNyZavfUSRc9j38jr7hqovuIG/cJU587CDMRHUGVOQWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kWRqau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ED579606A68D;
	Sat,  2 Jan 2027 04:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kWRqau
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 240CF1F000CA;
	Sat,  2 Jan 2027 04:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863540;
	bh=89swsG8hezQY34G304WHLD71eew0XTxmKx0Z3gMUyqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9kWRqauvgbmEkFkVvrLFZFcTxUglzyPkMAyJrFIm0NDwRaxTBDhvKnPzEQmGmJC8
	 bsQdUpzXuk7HWk9DxgJ/ukrVSSPawWyQBFiq34vZG5gPyUIAwo5+DQiKLwt42fwu4t
	 L+GbKtMe9EKl6Uu1eXCu4GtPLI61WLjFHbXyW9f8rL5qZ6GJP/Pn9Rwzaha8Fvswq4
	 V4Qimokj9dP5Z2ETykXN5racOqAAUUiW6THdTT92romyau7NeYWGh1cTpEO8/iHqSH
	 fs7klN7/p9O+XLB1zf9FPgUjhLF2Pho8UKK2IZ7BUiclC228EPbostnX/eLD5FLfYd
	 8qdrvWm7nWzIg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org,
	samba-technical@lists.samba.org,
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
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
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
Subject: [PATCH v11 08/15] smb: client: Clear idmap/SPNEGO caches when the last session is unloaded
Date: Sat,  2 Jan 2027 06:18:16 +0200
Message-ID: <20270102041823.1606873-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102041823.1606873-1-jarkko@kernel.org>
References: <20270102041823.1606873-1-jarkko@kernel.org>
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

CIFS caches idmap and SPNEGO keys until module exit. Once the keys pin
CIFS, the module cannot unload to release them.

For unloadable builds, drop any matching key from the current task
before decrementing the session count. Clear the caches when the last
session is freed and flush both key types outside cifs_session_mutex.
Wait for the work in normal process context, but not from a worker or
reclaim path. Skip the work entirely if neither key type is in use.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/smb/client/cifs_spnego.c |  6 ++++
 fs/smb/client/cifsacl.c     |  8 ++++-
 fs/smb/client/cifsfs.c      |  4 +++
 fs/smb/client/cifsproto.h   | 11 +++++++
 fs/smb/client/misc.c        | 58 +++++++++++++++++++++++++++++++++++--
 include/linux/key-type.h    |  5 ++++
 security/keys/gc.c          |  2 +-
 7 files changed, 90 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
index 3088f3643406..34575ca7e745 100644
--- a/fs/smb/client/cifs_spnego.c
+++ b/fs/smb/client/cifs_spnego.c
@@ -200,6 +200,12 @@ cifs_get_spnego_key(struct cifs_ses *sesInfo,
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
index d0f6a55c61cd..5ad25b180368 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -114,7 +114,7 @@ cifs_idmap_key_vet_description(const char *description)
 	return 0;
 }
 
-static struct key_type cifs_idmap_key_type = {
+struct key_type cifs_idmap_key_type = {
 	.name        = "cifs.idmap",
 	.vet_description = cifs_idmap_key_vet_description,
 	.instantiate = cifs_idmap_key_instantiate,
@@ -539,6 +539,12 @@ sid_to_id(struct cifs_sb_info *cifs_sb, struct smb_sid *psid,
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
index d1c12eab3df0..6f551b2a9d42 100644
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
index df5837ace319..580e8486c7e2 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -58,8 +58,19 @@ do {									\
 } while (0)
 int init_cifs_idmap(void);
 void exit_cifs_idmap(void);
+extern struct key_type cifs_idmap_key_type;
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
index e0110f2a8a1b..87419fee7282 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -8,10 +8,15 @@
 
 #include <linux/slab.h>
 #include <linux/ctype.h>
+#include <linux/key-type.h>
 #include <linux/mempool.h>
+#include <linux/mutex.h>
+#include <linux/sched.h>
 #include <linux/vmalloc.h>
+#include <linux/workqueue.h>
 #include "cifsglob.h"
 #include "cifsproto.h"
+#include "cifs_spnego.h"
 #include "cifs_debug.h"
 #include "smberr.h"
 #include "nterr.h"
@@ -33,6 +38,11 @@ struct tcon_list {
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
@@ -74,7 +84,6 @@ sesInfoAlloc(void)
 
 	ret_buf = kzalloc_obj(struct cifs_ses);
 	if (ret_buf) {
-		atomic_inc(&sesInfoAllocCount);
 		spin_lock_init(&ret_buf->ses_lock);
 		ret_buf->ses_status = SES_NEW;
 		++ret_buf->ses_count;
@@ -86,10 +95,36 @@ sesInfoAlloc(void)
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
+	if (idmap && !atomic_read(&sesInfoAllocCount))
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
@@ -101,7 +136,6 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 	}
 
 	unload_nls(buf_to_free->local_nls);
-	atomic_dec(&sesInfoAllocCount);
 	kfree(buf_to_free->serverOS);
 	kfree(buf_to_free->serverDomain);
 	kfree(buf_to_free->serverNOS);
@@ -117,6 +151,26 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 		kref_put(&iface->refcount, release_iface);
 	spin_unlock(&buf_to_free->iface_lock);
 	kfree_sensitive(buf_to_free);
+
+	if (IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		key_drop_cached_request(&cifs_idmap_key_type);
+		if (IS_ENABLED(CONFIG_CIFS_UPCALL))
+			key_drop_cached_request(&cifs_spnego_key_type);
+	}
+
+	if (atomic_dec_and_test(&sesInfoAllocCount) &&
+	    IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		if (!key_type_in_use(&cifs_idmap_key_type) &&
+		    (!IS_ENABLED(CONFIG_CIFS_UPCALL) ||
+		     !key_type_in_use(&cifs_spnego_key_type)))
+			return;
+
+		queue_work(system_dfl_long_wq, &cifs_cache_clear_work);
+		if (!(current->flags &
+		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+		       PF_MEMALLOC_NOIO)))
+			flush_work(&cifs_cache_clear_work);
+	}
 }
 
 struct cifs_tcon *
diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index 448fe8825d8b..f7b35d958270 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -171,6 +171,11 @@ struct key_type {
 
 extern struct key_type key_type_keyring;
 
+/* Includes restrictions and keys awaiting destruction. */
+static inline bool key_type_in_use(const struct key_type *type)
+{
+	return atomic_read_acquire(&type->nr_keys) != 0;
+}
 extern int register_key_type(struct key_type *ktype);
 extern void unregister_key_type(struct key_type *ktype);
 
diff --git a/security/keys/gc.c b/security/keys/gc.c
index 129628aeb235..784b27e2c528 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -339,7 +339,7 @@ static void key_gc_reap(struct key_type * const *types)
 static bool key_gc_needed(struct key_type * const *types)
 {
 	for (; *types; types++)
-		if (atomic_read_acquire(&(*types)->nr_keys))
+		if (key_type_in_use(*types))
 			return true;
 	return false;
 }
-- 
2.47.3

