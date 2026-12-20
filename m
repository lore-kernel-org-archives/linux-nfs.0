Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797051;
	b=lDImOFUR4g2r5jCXAsk0dCp3rJD9ijjXzhy1J26eGaH2ALtTdBfHzRnvOz9HH240pVVk
	 hckyVKJv+yI/QjoT+YqiCIdoVBeVhNvI41e9zuskML5L3CLhe3EADvIofl8CoXE75SIY6
	 jTnHAKuOdXpSWHuRInYfmNpNitw5PGPEF8FZHUmDpz8MskvC6flMtoVEiOJbJL6+LYQZe
	 1mstAOz3b1wWnMUoVMfK17NeVUYRL/jkv21YdEwn3j/50kxs3bkshMyMGCmo5ffWrI01L
	 dcywh/ojC5TgkmHML/0/8o2lNC8ktFaNK8E1MsBTV1jmxY9wD72tJuivtuZjkwuGNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pmBO5R0Kq85OIvQ/YXvuMHCTlz7emp1kuqB11wZ+4cs=;
	b=uES/9y/GLpRjdQSgNBb1U5JT8+Iiv8HyqAEGEgaDA7nPHiLHiGUxw2xQX9PClTCi3zMd
	 4Zv9vCBo1igEkaanibyxxeKgxUizwrUTwoyi1e3F3bmuV6aPNptYYIUXDISyt/B9VcO37
	 eYud75orc7zB+2w6bsplYgIzdineH/sAy6HzuqOzF1Qd1k6iCM5CZso9xWNBp9nwJDA2k
	 uio8HF9d45NvovemheQQ5QZlf5rijoGrw8LlXY8Q1MexyMxoAUfa/ci2uViNndNTTJWY9
	 nGtIs3gdXyeHrqV9tt5BczwnAiX2yT4A6nxpzdWeA0reuIeQRXMnkuNgbtrm1Z57HAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVf1Tp9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4832C606A69B;
	Sun, 20 Dec 2026 20:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVf1Tp9H
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7706D1F000DB;
	Sun, 20 Dec 2026 20:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797051;
	bh=pmBO5R0Kq85OIvQ/YXvuMHCTlz7emp1kuqB11wZ+4cs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVf1Tp9H5xLVPGttoFYLlkuzJUR1fDmYLfwPpBfFER4iia9JZqZu42LGhNBIPfXV5
	 bhxY7+waMqBDm/jmo6Nz4f73Yug9XM4czbC0eHMB1MJAoy6aKNWYrCqds+TQoSxuUA
	 lZcTwtVHjD4qTPIwPbB3mavIKJjj3qmx48FpB0RSLJ1TYoVd8jTQahVhAYuySKHCpj
	 Fgg9n4AVgElABPapBc95eNO4rDk0Ly4ftxCnY/8Rj8+a3yghfLLDuprS9fpJxq3drj
	 qkV41FKOauTvoWgZXxzRPI61BfdoDAeYWXq8CHrU4mq2QPCTgH2+hVhPya0nW322yd
	 1r+bijtxzaKHw==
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
Subject: [PATCH v9 14/15] KEYS: Pin the backing kernel module for a key type
Date: Sun, 20 Dec 2026 22:03:07 +0200
Message-ID: <20261220200308.2963925-15-jarkko@kernel.org>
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

Add the owner field (populated with THIS_MODULE) to struct key_type.

Pin the module in key_alloc() and keyring_restrict(), and release both
key and restriction module references in key_gc_unused_keys() under RCU
read lock after freeing the key.

Keep the restriction type under RCU protection on keyring allocation
failure too, until its key count reflects the dropped module reference.

Do not hand out key types of modules whose initialization is still in
progress, as a failing init frees the module without unregistering keys
created against it. Return -ENODEV when the owning module is going
away or still initializing.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/key-type.h |  6 ++++-
 security/keys/gc.c       | 23 ++++++++++++++---
 security/keys/internal.h |  8 ++++++
 security/keys/key.c      | 54 +++++++++++++++++++++++++++++-----------
 security/keys/keyring.c  | 35 ++++++++++++++++++++------
 5 files changed, 100 insertions(+), 26 deletions(-)

diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index ad49fffb7351..ee4b86f6ff22 100644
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
@@ -173,7 +176,8 @@ struct key_type {
 
 extern struct key_type key_type_keyring;
 
-extern int register_key_type(struct key_type *ktype);
+int __register_key_type(struct key_type *ktype, struct module *owner);
+#define register_key_type(ktype) __register_key_type(ktype, THIS_MODULE)
 extern void unregister_key_type(struct key_type *ktype);
 
 extern int key_payload_reserve(struct key *key, size_t datalen);
diff --git a/security/keys/gc.c b/security/keys/gc.c
index 48638a55f8d2..308cf6bcc1d6 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -7,6 +7,7 @@
 
 #include <linux/mutex.h>
 #include <linux/slab.h>
+#include <linux/module.h>
 #include <linux/security.h>
 #include <keys/keyring-type.h>
 #include "internal.h"
@@ -170,8 +171,11 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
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
@@ -185,8 +189,13 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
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
 
@@ -200,10 +209,17 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 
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
 		atomic_dec_return_release(&type->nr_keys);
 		atomic_dec_return_release(&type->gc_pending);
+		rcu_read_unlock();
 	}
 }
 
@@ -563,6 +579,7 @@ static void key_garbage_collector(struct work_struct *work)
 	kdebug("destroy key %d", key->serial);
 	down_write(&key->sem);
 	atomic_inc(&key_type_dead.nr_keys);
+	module_put(key_gc_dead_keytype->owner);
 	atomic_dec_return_release(&key_gc_dead_keytype->nr_keys);
 	key->type = &key_type_dead;
 	if (key_gc_dead_keytype->destroy)
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 1e2a96c3fcf6..5d0131f7b9a2 100644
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
index 94cc041f509a..53a7003f3a92 100644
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
 
@@ -809,8 +828,11 @@ struct key_type *key_type_lookup(const char *type)
 	/* look up the key type to see if it's one of the registered kernel
 	 * types */
 	list_for_each_entry(ktype, &key_types_list, link) {
-		if (strcmp(ktype->name, type) == 0)
+		if (strcmp(ktype->name, type) == 0) {
+			if (ktype->owner && module_is_coming(ktype->owner))
+				break;
 			goto found_kernel_type;
+		}
 	}
 
 	up_read(&key_types_sem);
@@ -1309,20 +1331,19 @@ int generic_key_instantiate(struct key *key, struct key_preparsed_payload *prep)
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
 
@@ -1332,6 +1353,9 @@ int register_key_type(struct key_type *ktype)
 			goto out;
 	}
 
+	memset(&ktype->lock_class, 0, sizeof(ktype->lock_class));
+	ktype->owner = owner;
+
 	/* store the type */
 	list_add(&ktype->link, &key_types_list);
 
@@ -1342,7 +1366,7 @@ int register_key_type(struct key_type *ktype)
 	up_write(&key_types_sem);
 	return ret;
 }
-EXPORT_SYMBOL(register_key_type);
+EXPORT_SYMBOL(__register_key_type);
 
 /**
  * unregister_key_type - Unregister a type of key.
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 519666e009d5..2217e415e378 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -7,6 +7,7 @@
 
 #include <linux/export.h>
 #include <linux/init.h>
+#include <linux/module.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/security.h>
@@ -493,8 +494,12 @@ struct key *keyring_alloc(const char *description, kuid_t uid, kgid_t gid,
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
@@ -923,7 +928,7 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
 		if (!restrict_type->lookup_restriction) {
 			ret = -ENOENT;
-			goto error;
+			goto out;
 		}
 
 		restrict_link = restrict_type->lookup_restriction(restriction);
@@ -931,7 +936,13 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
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
@@ -951,12 +962,21 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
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
 
@@ -1725,6 +1745,7 @@ void keyring_restriction_gc(struct key *keyring, struct key_type *dead_type)
 
 		key_put(keyres->key);
 		keyres->key = NULL;
+		module_put(dead_type->owner);
 		atomic_dec_return_release(&dead_type->nr_keys);
 		keyres->keytype = NULL;
 	}
-- 
2.47.3

