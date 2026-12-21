Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811690;
	b=kGR+/30P7wDRIb/sA//xYIOT77qU/cSxOleuOkGOXaPK+BqVUXOH01u8uN/D77VndBz/
	 Ye+w6O0SS4AiiYVFqDBa3mxKunzhnIWsPQ98C8C8ZlwWGSNru+ySBuo1YwS3GzHvR+sAT
	 ADucSGUOx+4bqSJ5IuO+InQb2sujv4j7ipfihnIleLyz0LJ8niNQWQAZB2DzQ/WheLtDm
	 H1X9/thuDZFlS6ZlgzsgwT4yzuVsFdV2uEa3X3ylGldzWiQWZcUopMMmAYdNRIqmIODDd
	 UIJQunD/FXVX+TrjU0zIc962KcpeysZPt8Np1KyoTv5TIqgtQaaz+ghmq8V+nSN4Nqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qqsvd3dZuy8LJu9G3t9ur3/QJgeAKiIRStm/Z+FyJWM=;
	b=weOHEnYP7AyA2ZZTxhlL7WFB2cAdz59Poz717PYPubeqWZrhaoea3lo0F/bjfZ4usJe7
	 Ea6xte/CYbHZalop1hzJd2rllW28YB8kEqDv4kp74LJr8oEmtk9JSNnle0lFaz9Ann6r6
	 +az4mO8w2uKkdDe9oDrvZKEz8qGtiNABERnykZZqsF4UIDb/tlYNicZs7oAdrWXhDAiLG
	 krsV1J1hAVP0TJ/gzuHlitQWjd8qBK1zXirriRfXDA8/xVsfK2VrqxTviJAOWzH4nsXTA
	 sEYlm2yn/i8wa1tFa1kOd0IA5URvKWBzcirCBf5ErZW7uTJ5WD/jdsKgwb+vAU+J3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iqtd/V8O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 98470606A691;
	Mon, 21 Dec 2026 00:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iqtd/V8O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D4D41F000D9;
	Mon, 21 Dec 2026 00:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811690;
	bh=qqsvd3dZuy8LJu9G3t9ur3/QJgeAKiIRStm/Z+FyJWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iqtd/V8O1IXgoe4gz+SZzodOOKBfEM9jO5sgTozvEq9KFe9bnBqFDbb4OKsoVvmd2
	 7n3OOgbh91zI312O03una/Ay9T1WQqS/gNezWirJgXr9UaNSif4tZpr43d1RVyFEgt
	 gNIRx2RojwMKFulGEoDhS6/oh0xd/NKIf7tiyyaTTjtHfxQ8LcbkxIuHHzCGEPKW0f
	 O2+B9GmrrlcLV0vvbb+iRLZQrke7GLRAiByIPxMCpZSU0e4DAPaZBIjTM3irNU2HVk
	 1ESG9+a9GxrApLECLlaXn1i00SN6k+/tNVCrbSbLtxDZr7LMch5aSTYisMzjaY6jRD
	 Emhj5cbMtGBow==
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
Subject: [PATCH v10 14/15] KEYS: Pin the backing kernel module for a key type
Date: Mon, 21 Dec 2026 02:06:56 +0200
Message-ID: <20261221000657.335245-15-jarkko@kernel.org>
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

A key type can be looked up before its module has finished loading or
while its exit routine is running. The caller can invoke preparse()
before key_alloc() has a chance to take a module reference.

Record THIS_MODULE when registering a key type. Pin the owner in
key_type_lookup() until key_type_put(). Return -ENODEV if the module
is still initializing or going away, and -ENOKEY for an unknown type.

Take separate references for keys and keyring restrictions. Drop them
under RCU protection so that the type remains accessible until its
counters have been updated.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/key-type.h |  7 +++-
 security/keys/gc.c       | 35 ++++++++++++++-----
 security/keys/internal.h |  8 +++++
 security/keys/key.c      | 74 +++++++++++++++++++++++++---------------
 security/keys/keyring.c  | 35 +++++++++++++++----
 5 files changed, 114 insertions(+), 45 deletions(-)

diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index 2a2893b6e38c..1303978acf1a 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -10,10 +10,12 @@
 
 #include <linux/key.h>
 #include <linux/errno.h>
+#include <linux/init.h>
 #include <linux/cache.h>
 
 #ifdef CONFIG_KEYS
 
+struct module;
 struct kernel_pkey_query;
 struct kernel_pkey_params;
 
@@ -162,6 +164,7 @@ struct key_type {
 				     const void *in, const void *in2);
 
 	/* internal fields */
+	struct module		*owner;
 	struct list_head	link;		/* link in types list */
 	struct lock_class_key	lock_class;	/* key->sem lock class */
 	struct {
@@ -178,7 +181,9 @@ static inline bool key_type_in_use(const struct key_type *type)
 {
 	return atomic_read_acquire(&type->nr_keys) != 0;
 }
-extern int register_key_type(struct key_type *ktype);
+
+int __register_key_type(struct key_type *ktype, struct module *owner);
+#define register_key_type(ktype) __register_key_type(ktype, THIS_MODULE)
 extern void unregister_key_type(struct key_type *ktype);
 
 extern int key_payload_reserve(struct key *key, size_t datalen);
diff --git a/security/keys/gc.c b/security/keys/gc.c
index 5297574dd482..0ef3ba7a2d80 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -7,6 +7,7 @@
 
 #include <linux/mutex.h>
 #include <linux/slab.h>
+#include <linux/module.h>
 #include <linux/security.h>
 #include <keys/keyring-type.h>
 #include "internal.h"
@@ -173,8 +174,11 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 		struct key *key =
 			list_entry(keys->next, struct key, graveyard_link);
 		struct key_type *type = key->type;
+		struct module *owner = type->owner;
 		struct key_type *restrict_type =
 			key->restrict_link ? key->restrict_link->keytype : NULL;
+		struct module *restrict_owner =
+			restrict_type ? restrict_type->owner : NULL;
 		short state = key->state;
 
 		list_del(&key->graveyard_link);
@@ -188,8 +192,13 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 #endif
 
 		/* Throw away the key data if the key is instantiated */
-		if (state == KEY_IS_POSITIVE && type->destroy)
-			type->destroy(key);
+		if (state == KEY_IS_POSITIVE) {
+			if (type->destroy)
+				type->destroy(key);
+		} else if (key->restrict_link) {
+			key_put(key->restrict_link->key);
+			kfree(key->restrict_link);
+		}
 
 		security_key_free(key);
 
@@ -203,17 +212,24 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 
 		memzero_explicit(key, sizeof(*key));
 		kmem_cache_free(key_jar, key);
-		if (restrict_type)
+
+		/* Keep types mapped across free_module()'s synchronize_rcu(). */
+		rcu_read_lock();
+		if (restrict_type) {
+			module_put(restrict_owner);
 			atomic_dec_return_release(&restrict_type->nr_keys);
+		}
+		module_put(owner);
 
 		/* The next key keeps the type alive across the batch. */
 		batch++;
-		if (chunk && !list_empty(keys) &&
-		    list_first_entry(keys, struct key, graveyard_link)->type == type)
-			continue;
-		atomic_sub_return_release(batch, &type->gc_pending);
-		atomic_sub_return_release(batch, &type->nr_keys);
-		batch = 0;
+		if (!chunk || list_empty(keys) ||
+		    list_first_entry(keys, struct key, graveyard_link)->type != type) {
+			atomic_sub_return_release(batch, &type->gc_pending);
+			atomic_sub_return_release(batch, &type->nr_keys);
+			batch = 0;
+		}
+		rcu_read_unlock();
 	}
 }
 
@@ -608,6 +624,7 @@ static void key_garbage_collector(struct work_struct *work)
 	kdebug("destroy key %d", key->serial);
 	down_write(&key->sem);
 	atomic_inc(&key_type_dead.nr_keys);
+	module_put(key_gc_dead_keytype->owner);
 	atomic_dec_return_release(&key_gc_dead_keytype->nr_keys);
 	key->type = &key_type_dead;
 	if (key_gc_dead_keytype->destroy)
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 863002554df6..9253c8aaf8bb 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -12,6 +12,7 @@
 #include <linux/wait_bit.h>
 #include <linux/cred.h>
 #include <linux/key-type.h>
+#include <linux/module.h>
 #include <linux/task_work.h>
 #include <linux/keyctl.h>
 #include <linux/refcount.h>
@@ -100,6 +101,13 @@ extern void key_set_index_key(struct keyring_index_key *index_key);
 extern struct key_type *key_type_lookup(const char *type);
 extern void key_type_put(struct key_type *ktype);
 
+static inline bool key_type_try_get(struct key_type *type)
+{
+	struct module *owner = type->owner;
+
+	return !owner || (!module_is_coming(owner) && try_module_get(owner));
+}
+
 extern int __key_link_lock(struct key *keyring,
 			   const struct keyring_index_key *index_key);
 extern int __key_move_lock(struct key *l_keyring, struct key *u_keyring,
diff --git a/security/keys/key.c b/security/keys/key.c
index 15a0fa8c29cc..921f51357fde 100644
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -7,6 +7,7 @@
 
 #include <linux/export.h>
 #include <linux/init.h>
+#include <linux/module.h>
 #include <linux/poison.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
@@ -234,21 +235,32 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 
 	key = ERR_PTR(-EINVAL);
 	if (!desc || !*desc)
-		goto error;
+		goto out;
 	if (restrict_link && type != &key_type_keyring)
-		goto error;
+		goto out;
+
+	if (!key_type_try_get(type)) {
+		key = ERR_PTR(-ENODEV);
+		goto out;
+	}
+
+	if (restrict_link && restrict_link->keytype &&
+	    !key_type_try_get(restrict_link->keytype)) {
+		key = ERR_PTR(-ENODEV);
+		goto out_put_module;
+	}
 
 	if (type->vet_description) {
 		ret = type->vet_description(desc);
 		if (ret < 0) {
 			key = ERR_PTR(ret);
-			goto error;
+			goto out_put_restrict_module;
 		}
 	}
 
 	desclen = strlen(desc);
 	if (desclen >= KEY_MAX_DESC_SIZE)
-		goto error;
+		goto out_put_restrict_module;
 	quotalen = desclen + 1 + type->def_datalen;
 
 	/* get hold of the key tracking for this user */
@@ -328,8 +340,6 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	if (restrict_link && restrict_link->keytype)
 		atomic_inc(&restrict_link->keytype->nr_keys);
 	key_alloc_serial(key);
-
-error:
 	return key;
 
 security_error:
@@ -343,7 +353,7 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	}
 	key_user_put(user);
 	key = ERR_PTR(ret);
-	goto error;
+	goto out_put_restrict_module;
 
 no_memory_3:
 	kmem_cache_free(key_jar, key);
@@ -357,13 +367,22 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	key_user_put(user);
 no_memory_1:
 	key = ERR_PTR(-ENOMEM);
-	goto error;
+	goto out_put_restrict_module;
 
 no_quota:
 	spin_unlock_irqrestore(&user->lock, irqflags);
 	key_user_put(user);
 	key = ERR_PTR(-EDQUOT);
-	goto error;
+
+out_put_restrict_module:
+	if (restrict_link && restrict_link->keytype)
+		module_put(restrict_link->keytype->owner);
+
+out_put_module:
+	module_put(type->owner);
+
+out:
+	return key;
 }
 EXPORT_SYMBOL(key_alloc);
 
@@ -795,29 +814,25 @@ struct key *key_lookup(key_serial_t id)
 EXPORT_SYMBOL(key_lookup);
 
 /*
- * Find and lock the specified key type against removal.
- *
- * We return with the sem read-locked if successful.  If the type wasn't
- * available -ENOKEY is returned instead.
+ * Pin the type's module before the caller can invoke any of its methods.
+ * On success key_type_put() releases both the pin and key_types_sem.
  */
 struct key_type *key_type_lookup(const char *type)
 {
 	struct key_type *ktype;
+	int ret = -ENOKEY;
 
 	down_read(&key_types_sem);
-
-	/* look up the key type to see if it's one of the registered kernel
-	 * types */
 	list_for_each_entry(ktype, &key_types_list, link) {
-		if (strcmp(ktype->name, type) == 0)
-			goto found_kernel_type;
+		if (strcmp(ktype->name, type))
+			continue;
+		if (key_type_try_get(ktype))
+			return ktype;
+		ret = -ENODEV;
+		break;
 	}
-
 	up_read(&key_types_sem);
-	ktype = ERR_PTR(-ENOKEY);
-
-found_kernel_type:
-	return ktype;
+	return ERR_PTR(ret);
 }
 
 void key_set_timeout(struct key *key, unsigned timeout)
@@ -840,6 +855,7 @@ EXPORT_SYMBOL_GPL(key_set_timeout);
  */
 void key_type_put(struct key_type *ktype)
 {
+	module_put(ktype->owner);
 	up_read(&key_types_sem);
 }
 
@@ -1309,20 +1325,19 @@ int generic_key_instantiate(struct key *key, struct key_preparsed_payload *prep)
 EXPORT_SYMBOL(generic_key_instantiate);
 
 /**
- * register_key_type - Register a type of key.
+ * __register_key_type - Register a type of key.
  * @ktype: The new key type.
+ * @owner: Module owning the key type.
  *
  * Register a new key type.
  *
  * Returns 0 on success or -EEXIST if a type of this name already exists.
  */
-int register_key_type(struct key_type *ktype)
+int __register_key_type(struct key_type *ktype, struct module *owner)
 {
 	struct key_type *p;
 	int ret;
 
-	memset(&ktype->lock_class, 0, sizeof(ktype->lock_class));
-
 	ret = -EEXIST;
 	down_write(&key_types_sem);
 
@@ -1332,6 +1347,9 @@ int register_key_type(struct key_type *ktype)
 			goto out;
 	}
 
+	memset(&ktype->lock_class, 0, sizeof(ktype->lock_class));
+	ktype->owner = owner;
+
 	/* store the type */
 	list_add(&ktype->link, &key_types_list);
 
@@ -1342,7 +1360,7 @@ int register_key_type(struct key_type *ktype)
 	up_write(&key_types_sem);
 	return ret;
 }
-EXPORT_SYMBOL(register_key_type);
+EXPORT_SYMBOL(__register_key_type);
 
 /**
  * unregister_key_type - Unregister a type of key.
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index d3c754b479aa..017409ecac1c 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -7,6 +7,7 @@
 
 #include <linux/export.h>
 #include <linux/init.h>
+#include <linux/module.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/security.h>
@@ -487,8 +488,12 @@ struct key *keyring_alloc(const char *description, kuid_t uid, kgid_t gid,
 	if (!IS_ERR(keyring)) {
 		ret = key_instantiate_and_link(keyring, NULL, 0, dest, NULL);
 		if (ret < 0) {
-			if (restrict_link && restrict_link->keytype)
+			if (restrict_link && restrict_link->keytype) {
+				rcu_read_lock();
+				module_put(restrict_link->keytype->owner);
 				atomic_dec_return_release(&restrict_link->keytype->nr_keys);
+				rcu_read_unlock();
+			}
 			keyring->restrict_link = NULL;
 			key_put(keyring);
 			keyring = ERR_PTR(ret);
@@ -917,7 +922,7 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
 		if (!restrict_type->lookup_restriction) {
 			ret = -ENOENT;
-			goto error;
+			goto out;
 		}
 
 		restrict_link = restrict_type->lookup_restriction(restriction);
@@ -925,7 +930,13 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
 	if (IS_ERR(restrict_link)) {
 		ret = PTR_ERR(restrict_link);
-		goto error;
+		goto out;
+	}
+
+	if (restrict_link && restrict_link->keytype &&
+	    !key_type_try_get(restrict_link->keytype)) {
+		ret = -ENODEV;
+		goto out_free_restriction;
 	}
 
 	down_write(&keyring->sem);
@@ -945,12 +956,21 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 	up_write(&keyring_serialise_restrict_sem);
 	up_write(&keyring->sem);
 
-	if (ret < 0) {
+	if (ret < 0)
+		goto out_put_module;
+
+	goto out;
+
+out_put_module:
+	if (restrict_link && restrict_link->keytype)
+		module_put(restrict_link->keytype->owner);
+
+out_free_restriction:
+	if (restrict_link)
 		key_put(restrict_link->key);
-		kfree(restrict_link);
-	}
+	kfree(restrict_link);
 
-error:
+out:
 	if (restrict_type)
 		key_type_put(restrict_type);
 
@@ -1719,6 +1739,7 @@ void keyring_restriction_gc(struct key *keyring, struct key_type *dead_type)
 
 		key_put(keyres->key);
 		keyres->key = NULL;
+		module_put(dead_type->owner);
 		atomic_dec_return_release(&dead_type->nr_keys);
 		keyres->keytype = NULL;
 	}
-- 
2.47.3

