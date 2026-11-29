Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972005;
	b=pa0eY2sZWMqy1AkJ78NRsQwrSBtz89p0qTCOdy3jL8z8okp1ftdBHbE9gwOXuQopF2Ve
	 M/xUnUwH7AD04f+7Rm4mdL2ObRAcvHKdGRyecFJ7kKHwpQnqOeyNrDCH3kV0YAxtIVxxN
	 hxaAEeFHlNVnTUdfy8fcW8z8ot/EIT3dqD3yNuQa0fURBxckEk7d6kDTNT4yrZvH38qOF
	 R0LZCcS6CjET8V201GwkvqBkud4IhuMqjGczKWkGkCoDRqG3EwCOK1t6IMiP1SZYufeSf
	 XQsQKg1WzmNw5pJqhphIIEzh002JfQ8hSYfhRUnQ+KFZ2gJnvHJi/9E6AVn9u+6Lydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rWBrMeopqW4iA2gq4c6vhpMBHJ/tdEloYrNlw4Cb4u8=;
	b=zo/4iuCUS9iZxL1hEqjbE/3Hcx8+vLwJvSaGjmqoPnMGrXmbWdGqTnlZP1vyo4oMMNsY
	 BlY+baDKiQCv7o78HW6Z/GAWtXWY5y5TpyGn9+GJH70gz+2WEpfM7mhI6+ZWGgz1rrQXz
	 YG+eCXgsGCkxDTh2AYwoHiKszqpr/kHE2RIa6CVlKoWF5jc3itf/OV/rEpwfrAkpwvLLk
	 Y4UCL30qeducCjGXnjPNszC+2vpOgQGH9MQpUEEApUt8dpyNQEcBQCc+LTN6eznnydPyq
	 9zsV9oDWDFnFAHQfwOVvgIlGeHKHOg9pMJIjmudPYEcOHZsRyg4NKnWU84te0GJnt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTp5UY2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6989F60A2639;
	Sun, 29 Nov 2026 17:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTp5UY2X
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B0991F00933;
	Sun, 29 Nov 2026 17:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972005;
	bh=rWBrMeopqW4iA2gq4c6vhpMBHJ/tdEloYrNlw4Cb4u8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTp5UY2XBZZjkYm7FXC8XxdLEuErGKjYAxzj7blGBnOTh3NBMy2firFa450lZ25Zb
	 TIehgP90v6S6xnwXc2jz2H5A4eDi0FSKFg69cJX736HKL/ynmJQP0g4pzahsF8Ezsv
	 7QApkZA9hR4gwqr3tLti1fS8zzktgpSUOsduyuxOcUaEclj27lTT1SV79PLG4wohBB
	 SPkr2ZO0/XGaC000yqcxdtvgRGmBKgaqK0u2w7+/O1C/5XlEYQGVb/5AhilOtZrzD8
	 i1Wjb+z5BteA1l3Sjajs1kgI8Scc8pwW4P5cExqpKR55lhDkivq2jprzQVJTnzTdL/
	 SrZlEBlO9PCAw==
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
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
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
Subject: [PATCH v7 13/14] KEYS: Pin the backing kernel module for a key type
Date: Sun, 29 Nov 2026 19:05:42 +0200
Message-ID: <20261129170543.2915157-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-1-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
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

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/key-type.h |  6 ++++-
 security/keys/gc.c       | 20 ++++++++++++++--
 security/keys/key.c      | 49 ++++++++++++++++++++++++++++------------
 security/keys/keyring.c  | 33 +++++++++++++++++++++------
 4 files changed, 84 insertions(+), 24 deletions(-)

diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index 668793bf613a..0fb2276b8f61 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -10,9 +10,11 @@
 
 #include <linux/key.h>
 #include <linux/errno.h>
+#include <linux/init.h>
 
 #ifdef CONFIG_KEYS
 
+struct module;
 struct kernel_pkey_query;
 struct kernel_pkey_params;
 
@@ -164,13 +166,15 @@ struct key_type {
 	atomic64_t		index_id;	/* Opaque keyring index ID */
 	atomic_t		nr_keys;	/* Number of allocated keys */
 	atomic_t		gc_pending;	/* Unreferenced keys pending GC */
+	struct module		*owner;
 	struct list_head	link;		/* link in types list */
 	struct lock_class_key	lock_class;	/* key->sem lock class */
 } __randomize_layout;
 
 extern struct key_type key_type_keyring;
 
-extern int register_key_type(struct key_type *ktype);
+int __register_key_type(struct key_type *ktype, struct module *owner);
+#define register_key_type(ktype) __register_key_type(ktype, THIS_MODULE)
 extern void unregister_key_type(struct key_type *ktype);
 
 extern int key_payload_reserve(struct key *key, size_t datalen);
diff --git a/security/keys/gc.c b/security/keys/gc.c
index ca5c1a6bdd45..eaddd1bab37c 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -7,6 +7,7 @@
 
 #include <linux/mutex.h>
 #include <linux/slab.h>
+#include <linux/module.h>
 #include <linux/security.h>
 #include <keys/keyring-type.h>
 #include "internal.h"
@@ -169,8 +170,11 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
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
@@ -184,8 +188,13 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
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
 
@@ -199,12 +208,18 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 
 		memzero_explicit(key, sizeof(*key));
 		kmem_cache_free(key_jar, key);
+
+		/* Keep types mapped across free_module()'s synchronize_rcu(). */
+		rcu_read_lock();
 		if (restrict_type) {
+			module_put(restrict_owner);
 			atomic_dec_return_release(&restrict_type->nr_keys);
 			atomic_dec_return_release(&restrict_type->gc_pending);
 		}
+		module_put(owner);
 		atomic_dec_return_release(&type->nr_keys);
 		atomic_dec_return_release(&type->gc_pending);
+		rcu_read_unlock();
 	}
 }
 
@@ -554,6 +569,7 @@ static void key_garbage_collector(struct work_struct *work)
 	kdebug("destroy key %d", key->serial);
 	down_write(&key->sem);
 	atomic_inc(&key_type_dead.nr_keys);
+	module_put(key_gc_dead_keytype->owner);
 	atomic_dec_return_release(&key_gc_dead_keytype->nr_keys);
 	key->type = &key_type_dead;
 	if (key_gc_dead_keytype->destroy)
diff --git a/security/keys/key.c b/security/keys/key.c
index fecf8c3a991c..dff8f02a262c 100644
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
+	if (!try_module_get(type->owner)) {
+		key = ERR_PTR(-ENOENT);
+		goto out;
+	}
+
+	if (restrict_link && restrict_link->keytype &&
+	    !try_module_get(restrict_link->keytype->owner)) {
+		key = ERR_PTR(-ENOENT);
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
 
@@ -1311,20 +1330,19 @@ int generic_key_instantiate(struct key *key, struct key_preparsed_payload *prep)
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
 
@@ -1334,6 +1352,9 @@ int register_key_type(struct key_type *ktype)
 			goto out;
 	}
 
+	memset(&ktype->lock_class, 0, sizeof(ktype->lock_class));
+	ktype->owner = owner;
+
 	/* store the type */
 	list_add(&ktype->link, &key_types_list);
 
@@ -1344,7 +1365,7 @@ int register_key_type(struct key_type *ktype)
 	up_write(&key_types_sem);
 	return ret;
 }
-EXPORT_SYMBOL(register_key_type);
+EXPORT_SYMBOL(__register_key_type);
 
 /**
  * unregister_key_type - Unregister a type of key.
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 4f906073d312..b9a639723fbe 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -7,6 +7,7 @@
 
 #include <linux/export.h>
 #include <linux/init.h>
+#include <linux/module.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/security.h>
@@ -540,8 +541,10 @@ struct key *keyring_alloc(const char *description, kuid_t uid, kgid_t gid,
 	if (!IS_ERR(keyring)) {
 		ret = key_instantiate_and_link(keyring, NULL, 0, dest, NULL);
 		if (ret < 0) {
-			if (restrict_link && restrict_link->keytype)
+			if (restrict_link && restrict_link->keytype) {
+				module_put(restrict_link->keytype->owner);
 				atomic_dec_return_release(&restrict_link->keytype->nr_keys);
+			}
 			keyring->restrict_link = NULL;
 			key_put(keyring);
 			keyring = ERR_PTR(ret);
@@ -1065,7 +1068,7 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
 		if (!restrict_type->lookup_restriction) {
 			ret = -ENOENT;
-			goto error;
+			goto out;
 		}
 
 		restrict_link = restrict_type->lookup_restriction(restriction);
@@ -1073,7 +1076,13 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 
 	if (IS_ERR(restrict_link)) {
 		ret = PTR_ERR(restrict_link);
-		goto error;
+		goto out;
+	}
+
+	if (restrict_link && restrict_link->keytype &&
+	    !try_module_get(restrict_link->keytype->owner)) {
+		ret = -ENOENT;
+		goto out_free_restriction;
 	}
 
 	down_write(&keyring->sem);
@@ -1093,12 +1102,21 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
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
 
@@ -1818,6 +1836,7 @@ void keyring_restriction_gc(struct key *keyring, struct key_type *dead_type)
 
 		key_put(keyres->key);
 		keyres->key = NULL;
+		module_put(dead_type->owner);
 		atomic_dec_return_release(&dead_type->nr_keys);
 		keyres->keytype = NULL;
 	}
-- 
2.47.3

