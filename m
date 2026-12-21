Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811663;
	b=xDPhVcE1ZI+HhouxlRs4mhpK1uPnMl2LwRVK0u1TCNPucXatfex7H66AjapTGBY77EeP
	 jXAs374pR8qJyZkYk6CZuKT0eioHLeogmDkAr/DIuWXggh1FX46JBze5IWjb/mq9eOEMA
	 4gCbQPbhAcoZaYaUQuIEco1tqBi0E6YrfH4ILQk0M5c+/aXwQFEqCJjVSipX9K/9LBWLa
	 wgQMv5odyNpFkqTMScXrXlZ0Q0Sq2wDglMV75x2RRyq+XYfGoI6ebNcrCLmku9gvDimgi
	 H9hQf1Nt6slurNJ/b6fHIFYZ+S5zPKabX+esZ63nwcHTesKwj92JAyN29eNa3eyveQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lxrkDPyQpSs+zt0GdngK2+yaRGp9wUH7MXZfmYbk/KY=;
	b=zekTB1JfNFO5IVlLuAAJ4giHPQmeDxA22TsHZwYiwFJgwsDSK/Nx3je0hVaj4NCF4nlS
	 nbkV4aMVMIGJKFB/emeEx58LjcXVF/gRj7SvCfC+7Y97i42PlPChfgZD2PCmlodYO0CEF
	 XyTNWDjQQlLLWDwO4UChAjYLrqbhGPeNClSyFPkICFwF4x2pBLtOCZdg2LBqmzfjO9YYZ
	 VI5uK3K/L2Nz9cbMEdnKAmTBkBLxF1nt2q/a49NPECgBkf//Jca2Di7N2aAttQp2ZuIKL
	 2wSw84K23q4+juI4K3ncM3qZtRwWJkHlJvklcIHT6c48BbZFWyI3rkoBUksztBghzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NX/lT5oh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 15F18606A680;
	Mon, 21 Dec 2026 00:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX/lT5oh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E4C801F000DB;
	Mon, 21 Dec 2026 00:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811662;
	bh=lxrkDPyQpSs+zt0GdngK2+yaRGp9wUH7MXZfmYbk/KY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NX/lT5ohipOxI1TfuuU2igFv/i647vgODnYIb005LgOEkqg7fZdBsF6znrlZgt2cy
	 PxoVw8Kj4a4bXBeStYFt38900CXTQJaquPaIrrRDJsnTvJON3bFy+vliJYpRqK0M+Y
	 plFLg6kt0qlDWr1l9689m6w5hQM+DWC5Qls1gJPsbJs8TcZlkFAjxI0qAysy7dq16Z
	 lBmloydFAkxYxb8cT7Hc129wGSDM0IrU3GwroR+KzUkXCPw6zmW6Z7tVBwxUm7LaOy
	 4caUvGI5UGszS0ZMxiJYMDlzU0kFkLqjkeOuYQJIb/2JqkM+Cb/DPU85gGGiyJDFxH
	 MBC+ZAkGp9Uew==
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
Subject: [PATCH v10 07/15] NFSv4: Clear idmap keyring cache when the last client unloads
Date: Mon, 21 Dec 2026 02:06:49 +0200
Message-ID: <20261221000657.335245-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221000657.335245-1-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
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

The idmap cache retains keys until nfs_idmap_quit(). Once these keys
pin nfsv4, they prevent module exit from releasing the cache.

For unloadable builds, drop each departing task's cached idmap key
before decrementing the client count. Otherwise a concurrent last
unmount can flush the cache while the first task still holds a key.

Skip cleanup if neither resolver type is in use. On the last unmount,
clear the cache unless a new client has arrived. Recheck the count
before flushing outside the mutex. Wait for the work in normal process
context, but not from a worker or reclaim path.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nfs/nfs4idmap.c          | 48 +++++++++++++++++++++++++++++++++++++
 include/linux/key-type.h    |  5 ++++
 include/linux/key.h         |  6 +++++
 security/keys/gc.c          |  2 +-
 security/keys/request_key.c | 14 +++++++++++
 5 files changed, 74 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..886ded10446f 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -47,6 +47,9 @@
 #include <keys/request_key_auth-type.h>
 #include <linux/module.h>
 #include <linux/user_namespace.h>
+#include <linux/mutex.h>
+#include <linux/sched.h>
+#include <linux/workqueue.h>
 
 #include "internal.h"
 #include "netns.h"
@@ -58,6 +61,12 @@
 static const struct cred *id_resolver_cache;
 static struct key_type key_type_id_resolver_legacy;
 
+/* Serializes new idmap admission with deferred idmap cache clearing. */
+static DEFINE_MUTEX(nfs_idmap_cache_mutex);
+static atomic_t nfs_idmap_users = ATOMIC_INIT(0);
+static void nfs_idmap_clear_workfn(struct work_struct *work);
+static DECLARE_WORK(nfs_idmap_clear_work, nfs_idmap_clear_workfn);
+
 struct idmap_legacy_upcalldata {
 	struct rpc_pipe_msg pipe_msg;
 	struct idmap_msg idmap_msg;
@@ -242,6 +251,7 @@ int nfs_idmap_init(void)
 
 void nfs_idmap_quit(void)
 {
+	cancel_work_sync(&nfs_idmap_clear_work);
 	key_revoke(id_resolver_cache->thread_keyring);
 	unregister_key_type(&key_type_id_resolver);
 	unregister_key_type(&key_type_id_resolver_legacy);
@@ -469,6 +479,11 @@ nfs_idmap_new(struct nfs_client *clp)
 	if (error)
 		goto err_destroy_pipe;
 
+	if (IS_MODULE(CONFIG_NFS_V4) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		mutex_lock(&nfs_idmap_cache_mutex);
+		atomic_inc(&nfs_idmap_users);
+		mutex_unlock(&nfs_idmap_cache_mutex);
+	}
 	clp->cl_idmap = idmap;
 	return 0;
 err_destroy_pipe:
@@ -479,6 +494,22 @@ nfs_idmap_new(struct nfs_client *clp)
 	return error;
 }
 
+static void nfs_idmap_clear_workfn(struct work_struct *work)
+{
+	struct key *keyring = id_resolver_cache->thread_keyring;
+
+	mutex_lock(&nfs_idmap_cache_mutex);
+	if (atomic_read(&nfs_idmap_users)) {
+		mutex_unlock(&nfs_idmap_cache_mutex);
+		return;
+	}
+	keyring_clear(keyring);
+	mutex_unlock(&nfs_idmap_cache_mutex);
+
+	if (!atomic_read(&nfs_idmap_users))
+		key_gc_flush(&key_type_id_resolver, &key_type_id_resolver_legacy);
+}
+
 void
 nfs_idmap_delete(struct nfs_client *clp)
 {
@@ -493,6 +524,23 @@ nfs_idmap_delete(struct nfs_client *clp)
 	rpc_destroy_pipe_data(idmap->idmap_pipe);
 	put_user_ns(idmap->user_ns);
 	kfree(idmap);
+
+	if (!IS_MODULE(CONFIG_NFS_V4) || !IS_ENABLED(CONFIG_MODULE_UNLOAD))
+		return;
+
+	key_drop_cached_request(&key_type_id_resolver);
+	key_drop_cached_request(&key_type_id_resolver_legacy);
+	if (!atomic_dec_and_test(&nfs_idmap_users))
+		return;
+
+	if (!key_type_in_use(&key_type_id_resolver) &&
+	    !key_type_in_use(&key_type_id_resolver_legacy))
+		return;
+
+	queue_work(system_dfl_long_wq, &nfs_idmap_clear_work);
+	if (!(current->flags & (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+				PF_MEMALLOC_NOIO)))
+		flush_work(&nfs_idmap_clear_work);
 }
 
 static int nfs_idmap_prepare_message(char *desc, struct idmap *idmap,
diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index ad49fffb7351..2a2893b6e38c 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -173,6 +173,11 @@ struct key_type {
 
 extern struct key_type key_type_keyring;
 
+/* Includes restrictions and keys awaiting destruction. */
+static inline bool key_type_in_use(const struct key_type *type)
+{
+	return atomic_read_acquire(&type->nr_keys) != 0;
+}
 extern int register_key_type(struct key_type *ktype);
 extern void unregister_key_type(struct key_type *ktype);
 
diff --git a/include/linux/key.h b/include/linux/key.h
index 79864e86d5ec..a4a610f9b0d5 100644
--- a/include/linux/key.h
+++ b/include/linux/key.h
@@ -429,6 +429,12 @@ void __key_gc_flush(struct key_type * const *types);
 #define key_gc_flush(...) \
 	__key_gc_flush((struct key_type *[]){ __VA_ARGS__, NULL })
 
+#ifdef CONFIG_KEYS_REQUEST_CACHE
+void key_drop_cached_request(const struct key_type *type);
+#else
+static inline void key_drop_cached_request(const struct key_type *type) {}
+#endif
+
 extern key_ref_t keyring_search(key_ref_t keyring,
 				struct key_type *type,
 				const char *description,
diff --git a/security/keys/gc.c b/security/keys/gc.c
index cf7037d2ddcf..5297574dd482 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -299,7 +299,7 @@ static void key_gc_reap(struct key_type *type)
 static bool key_gc_needed(struct key_type * const *types)
 {
 	for (; *types; types++)
-		if (atomic_read_acquire(&(*types)->nr_keys))
+		if (key_type_in_use(*types))
 			return true;
 	return false;
 }
diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 40fbcd15be43..b8bbe6b5ea72 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -47,6 +47,20 @@ static void cache_requested_key(struct key *key)
 #endif
 }
 
+#ifdef CONFIG_KEYS_REQUEST_CACHE
+/* Drop the current task's reference before flushing a key type. */
+void key_drop_cached_request(const struct key_type *type)
+{
+	struct key *key = current->cached_requested_key;
+
+	if (key && key->type == type) {
+		current->cached_requested_key = NULL;
+		key_put(key);
+	}
+}
+EXPORT_SYMBOL_GPL(key_drop_cached_request);
+#endif
+
 /**
  * complete_request_key - Complete the construction of a key.
  * @authkey: The authorisation key.
-- 
2.47.3

