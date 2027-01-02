Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863537;
	b=hTW+pY4I9nOK6+L4ybmKsHFlSXweaWbqMkuEd3IvvYyPDHy2bI5kqJdmyQ4r/XdIwsIW
	 fMZwKssvROL+n+mNq/Sd5PTLpt9Y9n1s+ttZxJZDrH8wq00w85AsuZ5yJXr/GebUQIiN0
	 +gDED/f+nBZDUP3frRgmmgDQjq5nwWcCzTFunZPcVeYaLo2oTXZZPrT984gN+P/LdVs8/
	 MCm+SITpa4BqLXqg2JlXVqdrEu97rulWKdb3yR605GcFgbWGfbhOeAg3rvAErmv3HBElb
	 4mRuHccK1ChVs/2sg3HY3hKlJWm14crsjRqeYzOq6VvA5fbG9lOlpRho65zb4d0s2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1G3TUBRBdhggsghsgMyBUnhr/LzGZrV91CFdc8trFTg=;
	b=WOibTkLPPMNBfKocoNqxXF4tmdWqE6kNFS0/nemQxjjcC9D1dkLSccQheyu9cxsooXVJ
	 0sXkLiIQpLHs3kSfrzxuUleutH5dT3uH+HzA+ATKHZduSoF5+biE0tKrw4DXFcqmyuyis
	 ogGECfInogbGB0L8Vv7B7vVTLzLX99rdFl8o24/QT2ihow49bHu8WUXgHmxPAC541bemb
	 FxyNKjN0tqzAUZqe2p1zZm6VHrixX7oDHOwrUfO9Gqc5tdA0Bv12Ulf/2icvZpwdUhKPb
	 FDpVKlTLqugCHS2s1rrKehbtaaDud6NIJwN7FekKZN6y9rksiu8QkePc4BucjjPcb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USE2F0dW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 56173606A683;
	Sat,  2 Jan 2027 04:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USE2F0dW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5315C1F000D8;
	Sat,  2 Jan 2027 04:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863537;
	bh=1G3TUBRBdhggsghsgMyBUnhr/LzGZrV91CFdc8trFTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=USE2F0dWLnZyhZsI0qfz9jw+vbKba0MV78vzghUHW3CskZPBpYRXr2YDCXdXi4G9M
	 IvMbdZjGbldSbhV1exCu491Hb+B8NjQYM17+DTBDaux2eC17+nXDc+IfDssr4Q3Nhp
	 C3upIqYmUkfZTe/KQbFTh8dl9XrBH9GZ7e+DxUWJaOuCbEYEUaBo3DEKEfQpnfoXw4
	 E+OF7MKPJmKo+tzET9dioSgFZ67ygH0JfnDQiz7umHTTV+G0BYmTfO8V4x+jjC+tXN
	 uNK8MoDT2f/FZrHt/+S23JZGOX1lClscuHpbjutj2Nb/96DiYxnk92OjKdRXzWbF0R
	 opTRJpM0qpRvA==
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
Subject: [PATCH v11 07/15] NFSv4: Move idmap key types into a separate module
Date: Sat,  2 Jan 2027 06:18:15 +0200
Message-ID: <20270102041823.1606873-8-jarkko@kernel.org>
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

The idmap cache must not pin nfsv4 until module exit, but clearing it
on the last unmount discards valid mappings and makes unmount wait
for key garbage collection.

Register both key types in nfs4idmap_keys and keep the cache in nfsv4.
Pass the legacy pipe upcall with the request so the key type needs no
permanent reference to nfsv4. Drop the authorisation key reference if
preparing the upcall fails.

Drop the task-local request cache on server teardown, even when other
mounts share the same client. Revoke the shared cache and flush both
key types only on idmapper shutdown.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nfs/Makefile             |  2 +-
 fs/nfs/nfs4client.c         |  1 +
 fs/nfs/nfs4idmap.c          | 79 +++++++++++--------------------------
 fs/nfs/nfs4idmap.h          | 11 ++++++
 fs/nfs/nfs4idmap_keys.c     | 72 +++++++++++++++++++++++++++++++++
 include/linux/key.h         |  6 +++
 security/keys/request_key.c | 14 +++++++
 7 files changed, 128 insertions(+), 57 deletions(-)
 create mode 100644 fs/nfs/nfs4idmap_keys.c

diff --git a/fs/nfs/Makefile b/fs/nfs/Makefile
index c895521f27f3..a12df468a94e 100644
--- a/fs/nfs/Makefile
+++ b/fs/nfs/Makefile
@@ -22,7 +22,7 @@ obj-$(CONFIG_NFS_V3) += nfsv3.o
 nfsv3-y := nfs3super.o nfs3client.o nfs3proc.o nfs3xdr.o
 nfsv3-$(CONFIG_NFS_V3_ACL) += nfs3acl.o
 
-obj-$(CONFIG_NFS_V4) += nfsv4.o
+obj-$(CONFIG_NFS_V4) += nfs4idmap_keys.o nfsv4.o
 CFLAGS_nfs4trace.o += -I$(src)
 nfsv4-y := nfs4proc.o nfs4xdr.o nfs4state.o nfs4renewd.o nfs4super.o nfs4file.o \
 	  delegation.o nfs4idmap.o callback.o callback_xdr.o callback_proc.o \
diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index 440f8496b717..556fb0cbad46 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -645,6 +645,7 @@ static void nfs4_destroy_server(struct nfs_server *server)
 	nfs4_purge_state_owners(server, &freeme);
 	nfs4_free_state_owners(&freeme);
 	kfree(server->delegation_hash_table);
+	nfs_idmap_drop_cached_request();
 }
 
 /*
diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..5103149eff3e 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -56,7 +56,6 @@
 #define NFS_UINT_MAXLEN 11
 
 static const struct cred *id_resolver_cache;
-static struct key_type key_type_id_resolver_legacy;
 
 struct idmap_legacy_upcalldata {
 	struct rpc_pipe_msg pipe_msg;
@@ -183,25 +182,10 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
-static struct key_type key_type_id_resolver = {
-	.name		= "id_resolver",
-	.preparse	= user_preparse,
-	.free_preparse	= user_free_preparse,
-	.instantiate	= generic_key_instantiate,
-	.revoke		= user_revoke,
-	.destroy	= user_destroy,
-	.describe	= user_describe,
-	.read		= user_read,
-};
-
 int nfs_idmap_init(void)
 {
 	struct cred *cred;
 	struct key *keyring;
-	int ret = 0;
-
-	printk(KERN_NOTICE "NFS: Registering the %s key type\n",
-		key_type_id_resolver.name);
 
 	cred = prepare_kernel_cred(&init_task);
 	if (!cred)
@@ -213,39 +197,22 @@ int nfs_idmap_init(void)
 				KEY_USR_VIEW | KEY_USR_READ,
 				KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
 	if (IS_ERR(keyring)) {
-		ret = PTR_ERR(keyring);
-		goto failed_put_cred;
+		put_cred(cred);
+		return PTR_ERR(keyring);
 	}
 
-	ret = register_key_type(&key_type_id_resolver);
-	if (ret < 0)
-		goto failed_put_key;
-
-	ret = register_key_type(&key_type_id_resolver_legacy);
-	if (ret < 0)
-		goto failed_reg_legacy;
-
 	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
 	cred->thread_keyring = keyring;
 	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
 	id_resolver_cache = cred;
 	return 0;
-
-failed_reg_legacy:
-	unregister_key_type(&key_type_id_resolver);
-failed_put_key:
-	key_put(keyring);
-failed_put_cred:
-	put_cred(cred);
-	return ret;
 }
 
 void nfs_idmap_quit(void)
 {
 	key_revoke(id_resolver_cache->thread_keyring);
-	unregister_key_type(&key_type_id_resolver);
-	unregister_key_type(&key_type_id_resolver_legacy);
 	put_cred(id_resolver_cache);
+	key_gc_flush(&key_type_id_resolver, &key_type_id_resolver_legacy);
 }
 
 /*
@@ -276,6 +243,8 @@ static ssize_t nfs_idmap_get_desc(const char *name, size_t namelen,
 	return desclen;
 }
 
+static int nfs_idmap_legacy_upcall(struct key *authkey, struct idmap *idmap);
+
 static struct key *nfs_idmap_request_key(const char *name, size_t namelen,
 					 const char *type, struct idmap *idmap)
 {
@@ -290,9 +259,14 @@ static struct key *nfs_idmap_request_key(const char *name, size_t namelen,
 	if (!idmap->user_ns || idmap->user_ns == &init_user_ns)
 		rkey = request_key(&key_type_id_resolver, desc, "");
 	if (IS_ERR(rkey)) {
+		struct nfs_idmap_request request = {
+			.upcall = nfs_idmap_legacy_upcall,
+			.idmap = idmap,
+		};
+
 		mutex_lock(&idmap->idmap_mutex);
 		rkey = request_key_with_auxdata(&key_type_id_resolver_legacy,
-						desc, NULL, "", 0, idmap);
+						desc, NULL, "", 0, &request);
 		mutex_unlock(&idmap->idmap_mutex);
 	}
 	if (!IS_ERR(rkey))
@@ -392,7 +366,6 @@ static const match_table_t nfs_idmap_tokens = {
 	{ Opt_find_err, NULL }
 };
 
-static int nfs_idmap_legacy_upcall(struct key *, void *);
 static ssize_t idmap_pipe_downcall(struct file *, const char __user *,
 				   size_t);
 static void idmap_release_pipe(struct inode *);
@@ -405,18 +378,6 @@ static const struct rpc_pipe_ops idmap_upcall_ops = {
 	.destroy_msg	= idmap_pipe_destroy_msg,
 };
 
-static struct key_type key_type_id_resolver_legacy = {
-	.name		= "id_legacy",
-	.preparse	= user_preparse,
-	.free_preparse	= user_free_preparse,
-	.instantiate	= generic_key_instantiate,
-	.revoke		= user_revoke,
-	.destroy	= user_destroy,
-	.describe	= user_describe,
-	.read		= user_read,
-	.request_key	= nfs_idmap_legacy_upcall,
-};
-
 static void nfs_idmap_pipe_destroy(struct dentry *dir,
 		struct rpc_pipe_dir_object *pdo)
 {
@@ -479,6 +440,14 @@ nfs_idmap_new(struct nfs_client *clp)
 	return error;
 }
 
+void nfs_idmap_drop_cached_request(void)
+{
+	if (IS_MODULE(CONFIG_NFS_V4) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		key_drop_cached_request(&key_type_id_resolver);
+		key_drop_cached_request(&key_type_id_resolver_legacy);
+	}
+}
+
 void
 nfs_idmap_delete(struct nfs_client *clp)
 {
@@ -493,6 +462,7 @@ nfs_idmap_delete(struct nfs_client *clp)
 	rpc_destroy_pipe_data(idmap->idmap_pipe);
 	put_user_ns(idmap->user_ns);
 	kfree(idmap);
+	nfs_idmap_drop_cached_request();
 }
 
 static int nfs_idmap_prepare_message(char *desc, struct idmap *idmap,
@@ -564,18 +534,14 @@ static void nfs_idmap_abort_pipe_upcall(struct idmap *idmap,
 		nfs_idmap_complete_pipe_upcall(data, ret);
 }
 
-static int nfs_idmap_legacy_upcall(struct key *authkey, void *aux)
+static int nfs_idmap_legacy_upcall(struct key *authkey, struct idmap *idmap)
 {
 	struct idmap_legacy_upcalldata *data;
 	struct request_key_auth *rka = get_request_key_auth(authkey);
 	struct rpc_pipe_msg *msg;
 	struct idmap_msg *im;
-	struct idmap *idmap = aux;
 	struct key *key = rka->target_key;
-	int ret = -ENOKEY;
-
-	if (!aux)
-		goto out1;
+	int ret;
 
 	/* msg and im are freed in idmap_pipe_destroy_msg */
 	ret = -ENOMEM;
@@ -602,6 +568,7 @@ static int nfs_idmap_legacy_upcall(struct key *authkey, void *aux)
 
 	return ret;
 out2:
+	key_put(data->authkey);
 	kfree(data);
 out1:
 	complete_request_key(authkey, ret);
diff --git a/fs/nfs/nfs4idmap.h b/fs/nfs/nfs4idmap.h
index de44d7330ab3..4ac1e67e4043 100644
--- a/fs/nfs/nfs4idmap.h
+++ b/fs/nfs/nfs4idmap.h
@@ -45,11 +45,22 @@ struct nfs_client;
 struct nfs_server;
 struct nfs_fattr;
 struct nfs4_string;
+struct idmap;
+struct key;
+
+extern struct key_type key_type_id_resolver;
+extern struct key_type key_type_id_resolver_legacy;
+
+struct nfs_idmap_request {
+	int (*upcall)(struct key *authkey, struct idmap *idmap);
+	struct idmap *idmap;
+};
 
 int nfs_idmap_init(void);
 void nfs_idmap_quit(void);
 int nfs_idmap_new(struct nfs_client *);
 void nfs_idmap_delete(struct nfs_client *);
+void nfs_idmap_drop_cached_request(void);
 
 void nfs_fattr_init_names(struct nfs_fattr *fattr,
 		struct nfs4_string *owner_name,
diff --git a/fs/nfs/nfs4idmap_keys.c b/fs/nfs/nfs4idmap_keys.c
new file mode 100644
index 000000000000..6bd6d8de8423
--- /dev/null
+++ b/fs/nfs/nfs4idmap_keys.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Key types for the NFSv4 idmapper. */
+
+#include <linux/key-type.h>
+#include <linux/module.h>
+#include <keys/user-type.h>
+
+#include "nfs4idmap.h"
+
+struct key_type key_type_id_resolver = {
+	.name		= "id_resolver",
+	.preparse	= user_preparse,
+	.free_preparse	= user_free_preparse,
+	.instantiate	= generic_key_instantiate,
+	.revoke		= user_revoke,
+	.destroy	= user_destroy,
+	.describe	= user_describe,
+	.read		= user_read,
+};
+EXPORT_SYMBOL_GPL(key_type_id_resolver);
+
+static int nfs_idmap_request_legacy(struct key *authkey, void *aux)
+{
+	struct nfs_idmap_request *request = aux;
+
+	/* Only the NFS client supplies a pipe for a legacy request. */
+	if (!request) {
+		complete_request_key(authkey, -ENOKEY);
+		return -ENOKEY;
+	}
+
+	/* The caller in nfsv4 owns the request until this call returns. */
+	return request->upcall(authkey, request->idmap);
+}
+
+struct key_type key_type_id_resolver_legacy = {
+	.name		= "id_legacy",
+	.preparse	= user_preparse,
+	.free_preparse	= user_free_preparse,
+	.instantiate	= generic_key_instantiate,
+	.revoke		= user_revoke,
+	.destroy	= user_destroy,
+	.describe	= user_describe,
+	.read		= user_read,
+	.request_key	= nfs_idmap_request_legacy,
+};
+EXPORT_SYMBOL_GPL(key_type_id_resolver_legacy);
+
+static int __init nfs_idmap_keys_init(void)
+{
+	int ret;
+
+	ret = register_key_type(&key_type_id_resolver);
+	if (ret)
+		return ret;
+	ret = register_key_type(&key_type_id_resolver_legacy);
+	if (ret)
+		unregister_key_type(&key_type_id_resolver);
+	return ret;
+}
+
+static void __exit nfs_idmap_keys_exit(void)
+{
+	unregister_key_type(&key_type_id_resolver_legacy);
+	unregister_key_type(&key_type_id_resolver);
+}
+
+module_init(nfs_idmap_keys_init);
+module_exit(nfs_idmap_keys_exit);
+
+MODULE_DESCRIPTION("NFSv4 idmapper key types");
+MODULE_LICENSE("GPL");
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
diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 7cbead02a114..61e96452dd79 100644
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

