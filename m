Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811655;
	b=ID60Fm8A8cNKwBgMaMml2xp10pHiINtPZzqudz9DWloxt+sf4d1h15qgaS4hdiyE/C6S
	 /VESMnriYkq5LZEQxVFpDsKNiz4dPcLSY7aJ3FfMC8I5GGDVIFde4/KZ/8WzXG3h54f4c
	 zIKPOSajjL7BSt+hNugFMWDqTKJ9My5irtrDPfz3ujWbpoG2RWSP2CNS8UkHzqp2sJmXX
	 nxhnXr/OaAArveKRkDZodLXCi3I5iYM5yKwtkeKo3BK5g6PpCEdKS5Y84XtQWgo3fRjbv
	 a1E9+046n4+1w7TQlreZJ7AE5au1J2D4tz2f7/vtUMPbOl2BZxbV2MPc8ILLNJfeSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YkuTD0th3amoUfs3mokwuQn3/6md24ha2aIKGGGBh7A=;
	b=5DBM5R7cyZqRahr5fc1ogYcGT2TlzDzl+4yWl1cRsDInV//IyEbZQY0fI6SKCbB5M7Le
	 3tK3k1ncPvIml7rcShqxaSOHrDKyyuaOZMHXgMDZihFG9tEUx94+cILYK5p5B8W+z2jWi
	 YarSBWc7HEejvgP+gLn6f1678HizUbfFEwaTsycfxVeETAFzR41m+Yq9EEHgL6xH1IQg6
	 njmPqYheUAA5M9llTnLcTnURruynNSxlSq0iiuuZbBuUTDcKMVTg4m1H3tOpHlnXY9Dhb
	 Hr5n2aF08tvyiJ6bNaF1lxYnyRvzNC9UVBCEVhwBV/gXaIuX9jXjM2ZYkipx6Y9oFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQNDTzdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3C3E5606A336;
	Mon, 21 Dec 2026 00:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQNDTzdc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 654721F000DB;
	Mon, 21 Dec 2026 00:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811655;
	bh=YkuTD0th3amoUfs3mokwuQn3/6md24ha2aIKGGGBh7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQNDTzdce/uvnIUf8tUviw/pzNb9RFupb42UTrw5qkxPUyZsoYCOZaRQuYA18O8cr
	 N3SGNq48NcMXyoDaWJh7G3CWaliWCVTfRdYAddlWexXFNXNZHRqYkH63Z9rCeeGsJW
	 HJK0EaGchdLMqt/LTNDZ6jtCZSzqqMtfWz5XJuYbprTAddGF0OxjbAhLkBr7DFQ9Xj
	 dVfr3uexm5GAImq6Y30VgiUps+Yo5CeWCXnQ8heLzSglv3t/uO8ZUsYIddG9zkJlcS
	 j4Y1K/iYHg4rCXDGasQh6tnYMsl369dUoHm3NW094StRhPH+8phoURx0X/M1MXPvnr
	 NoU6KZdvNYcOA==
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
Subject: [PATCH v10 05/15] KEYS: Add key_gc_flush() for draining RCU callbacks
Date: Mon, 21 Dec 2026 02:06:47 +0200
Message-ID: <20261221000657.335245-6-jarkko@kernel.org>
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

Clearing a keyring defers index teardown to RCU work. Unlinking a key
also defers key_put(), and the last put only schedules garbage
collection. A module can still be pinned by its cache when userspace
tries to unload it.

Add key_gc_flush() to drain link callbacks and index work, then reap
unused keys of the requested types. Use a separate queue for index
teardown so the flush need not wait for an unrelated GC pass. Drop the
collector locks between scan chunks and across synchronize_rcu().

Destroying a keyring releases its links synchronously. Follow these
references up to the keyring search depth while requested keys remain.
Reap request-key authorisation keys too: after a failed upcall their
RCU callbacks release the target and can queue another callback to
release the credentials.

Batch counter updates for consecutive keys of the same type. Count
restrictions against their key type and reject restrictions on anything
but a keyring with -EINVAL.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/key-type.h |   6 ++
 include/linux/key.h      |   8 +-
 security/keys/gc.c       | 216 ++++++++++++++++++++++++++++++++++++---
 security/keys/internal.h |   2 +
 security/keys/key.c      |  13 ++-
 security/keys/keyring.c  |  25 ++---
 6 files changed, 237 insertions(+), 33 deletions(-)

diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index bb97bd3e5af4..ad49fffb7351 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -10,6 +10,7 @@
 
 #include <linux/key.h>
 #include <linux/errno.h>
+#include <linux/cache.h>
 
 #ifdef CONFIG_KEYS
 
@@ -163,6 +164,11 @@ struct key_type {
 	/* internal fields */
 	struct list_head	link;		/* link in types list */
 	struct lock_class_key	lock_class;	/* key->sem lock class */
+	struct {
+		atomic_t	nr_keys;	/* Keys and restrictions */
+		atomic_t	gc_pending;	/* Unreferenced keys pending GC */
+		unsigned long	gc_busy;	/* Serialize flushes of this type */
+	} ____cacheline_aligned_in_smp;
 } __randomize_layout;
 
 extern struct key_type key_type_keyring;
diff --git a/include/linux/key.h b/include/linux/key.h
index 0d2d64e10f7b..79864e86d5ec 100644
--- a/include/linux/key.h
+++ b/include/linux/key.h
@@ -30,6 +30,7 @@ typedef int32_t key_serial_t;
 typedef uint32_t key_perm_t;
 
 struct key;
+struct key_type;
 struct net;
 
 #ifdef CONFIG_KEYS
@@ -261,7 +262,7 @@ struct key {
 
 	/* This is set on a keyring to restrict the addition of a link to a key
 	 * to it.  If this structure isn't provided then it is assumed that the
-	 * keyring is open to any addition.  It is ignored for non-keyring
+	 * keyring is open to any addition.  It must be NULL for non-keyring
 	 * keys. Only set this value using keyring_restrict(), keyring_alloc(),
 	 * or key_alloc().
 	 *
@@ -424,6 +425,9 @@ extern int restrict_link_reject(struct key *keyring,
 
 extern int keyring_clear(struct key *keyring);
 bool keyring_is_empty(const struct key *keyring);
+void __key_gc_flush(struct key_type * const *types);
+#define key_gc_flush(...) \
+	__key_gc_flush((struct key_type *[]){ __VA_ARGS__, NULL })
 
 extern key_ref_t keyring_search(key_ref_t keyring,
 				struct key_type *type,
@@ -512,6 +516,8 @@ extern void key_init(void);
 #define key_remove_domain(d)		do { } while(0)
 #define key_lookup(k)			NULL
 
+#define key_gc_flush(...)		do { } while (0)
+
 #endif /* CONFIG_KEYS */
 #endif /* __KERNEL__ */
 #endif /* _LINUX_KEY_H */
diff --git a/security/keys/gc.c b/security/keys/gc.c
index 559ec8749b8e..cf7037d2ddcf 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -5,6 +5,7 @@
  * Written by David Howells (dhowells@redhat.com)
  */
 
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/security.h>
 #include <keys/keyring-type.h>
@@ -18,6 +19,7 @@
 static void key_garbage_collector(struct work_struct *work);
 
 struct workqueue_struct *key_gc_wq __ro_after_init;
+struct workqueue_struct *keyring_index_wq __ro_after_init;
 
 static struct {
 	time64_t start;			/* expiry range start */
@@ -30,6 +32,9 @@ static struct {
 	.work = __WORK_INITIALIZER(key_gc_work.work, key_garbage_collector),
 };
 
+static LIST_HEAD(key_gc_graveyard);
+static DEFINE_MUTEX(key_gc_lock);
+
 /*
  * Delay between key revocation/expiry in seconds
  */
@@ -162,10 +167,14 @@ void key_gc_keytype(struct key_type *ktype)
 static noinline void key_gc_unused_keys(struct list_head *keys)
 {
 	unsigned int chunk = KEY_GC_CHUNK_SIZE;
+	unsigned int batch = 0;
 
 	while (!list_empty(keys) && chunk--) {
 		struct key *key =
 			list_entry(keys->next, struct key, graveyard_link);
+		struct key_type *type = key->type;
+		struct key_type *restrict_type =
+			key->restrict_link ? key->restrict_link->keytype : NULL;
 		short state = key->state;
 
 		list_del(&key->graveyard_link);
@@ -179,8 +188,8 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 #endif
 
 		/* Throw away the key data if the key is instantiated */
-		if (state == KEY_IS_POSITIVE && key->type->destroy)
-			key->type->destroy(key);
+		if (state == KEY_IS_POSITIVE && type->destroy)
+			type->destroy(key);
 
 		security_key_free(key);
 
@@ -194,9 +203,155 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 
 		memzero_explicit(key, sizeof(*key));
 		kmem_cache_free(key_jar, key);
+		if (restrict_type)
+			atomic_dec_return_release(&restrict_type->nr_keys);
+
+		/* The next key keeps the type alive across the batch. */
+		batch++;
+		if (chunk && !list_empty(keys) &&
+		    list_first_entry(keys, struct key, graveyard_link)->type == type)
+			continue;
+		atomic_sub_return_release(batch, &type->gc_pending);
+		atomic_sub_return_release(batch, &type->nr_keys);
+		batch = 0;
 	}
 }
 
+/* Match the first key at or above the saved serial number. */
+static int key_gc_cmp_serial(const void *data, const struct rb_node *node)
+{
+	const key_serial_t *serial = data;
+	const struct key *key = rb_entry(node, struct key, serial_node);
+
+	return key->serial < *serial;
+}
+
+static void key_gc_reap(struct key_type *type)
+{
+	unsigned int chunk = KEY_GC_CHUNK_SIZE;
+	struct key *key, *tmp;
+	struct rb_node *cursor;
+	int detached = 0;
+	LIST_HEAD(graveyard);
+
+	if (!atomic_read_acquire(&type->gc_pending))
+		return;
+
+	wait_on_bit_lock(&type->gc_busy, 0, TASK_UNINTERRUPTIBLE);
+	if (!atomic_read_acquire(&type->gc_pending))
+		goto out;
+	mutex_lock(&key_gc_lock);
+	spin_lock(&key_serial_lock);
+	cursor = rb_first(&key_serial_tree);
+	while (cursor) {
+		key = rb_entry(cursor, struct key, serial_node);
+		cursor = rb_next(cursor);
+
+		if (key->type == type &&
+		    !test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags)) {
+			if (key_gc_work.cursor == &key->serial_node)
+				key_gc_work.cursor = cursor;
+			rb_erase(&key->serial_node, &key_serial_tree);
+			list_add_tail(&key->graveyard_link, &graveyard);
+			detached++;
+			if (detached == atomic_read_acquire(&type->gc_pending))
+				break;
+		}
+
+		if (cursor && (!--chunk || spin_is_contended(&key_serial_lock) ||
+			       need_resched())) {
+			key_serial_t next;
+
+			next = rb_entry(cursor, struct key, serial_node)->serial;
+
+			spin_unlock(&key_serial_lock);
+			mutex_unlock(&key_gc_lock);
+			cond_resched();
+			mutex_lock(&key_gc_lock);
+			spin_lock(&key_serial_lock);
+			cursor = rb_find_first(&next, &key_serial_tree,
+					       key_gc_cmp_serial);
+			chunk = KEY_GC_CHUNK_SIZE;
+		}
+	}
+	spin_unlock(&key_serial_lock);
+
+	/* The worker may have detached keys while we dropped the locks. */
+	if (detached < atomic_read_acquire(&type->gc_pending)) {
+		list_for_each_entry_safe(key, tmp, &key_gc_graveyard, graveyard_link) {
+			if (key->type == type)
+				list_move_tail(&key->graveyard_link, &graveyard);
+		}
+	}
+	mutex_unlock(&key_gc_lock);
+
+	if (!list_empty(&graveyard)) {
+		synchronize_rcu();
+		while (!list_empty(&graveyard)) {
+			key_gc_unused_keys(&graveyard);
+			cond_resched();
+		}
+	}
+out:
+	clear_and_wake_up_bit(0, &type->gc_busy);
+}
+
+static bool key_gc_needed(struct key_type * const *types)
+{
+	for (; *types; types++)
+		if (atomic_read_acquire(&(*types)->nr_keys))
+			return true;
+	return false;
+}
+
+static void key_gc_reap_keys(struct key_type * const *types)
+{
+	struct key_type * const *p;
+	unsigned int depth;
+
+	/* Try the requested types first. Most cache clears need no more.
+	 * Then allow one pass per searchable keyring level, plus the root.
+	 */
+	for (depth = 0; ; depth++) {
+		bool pending = atomic_read_acquire(&key_type_keyring.gc_pending);
+
+		for (p = types; *p; p++)
+			key_gc_reap(*p);
+		if (!pending || depth > KEYRING_SEARCH_MAX_DEPTH ||
+		    !key_gc_needed(types))
+			break;
+		key_gc_reap(&key_type_keyring);
+	}
+}
+
+/**
+ * __key_gc_flush - Drain deferred keyring releases and collect unused keys
+ * @types: NULL-terminated array of key types to collect
+ *
+ * Live references are not waited on. May sleep.
+ */
+void __key_gc_flush(struct key_type * const *types)
+{
+	if (!key_gc_needed(types))
+		return;
+
+	rcu_barrier();
+	flush_workqueue(keyring_index_wq);
+	key_gc_reap_keys(types);
+	if (!key_gc_needed(types))
+		return;
+
+	/* A failed upcall leaves the auth key in its session keyring.
+	 * Its RCU callback drops the target and may queue put_cred_rcu(),
+	 * which can in turn release the requester's keyrings.
+	 */
+	key_gc_reap(&key_type_request_key_auth);
+	rcu_barrier();
+	rcu_barrier();
+	key_gc_reap_keys(types);
+}
+EXPORT_SYMBOL_GPL(__key_gc_flush);
+
 /*
  * Garbage collector for unused keys.
  *
@@ -206,11 +361,11 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
  */
 static void key_garbage_collector(struct work_struct *work)
 {
-	static LIST_HEAD(graveyard);
 	typeof(key_gc_work) *gc = &key_gc_work;
 #define KEY_GC_REAP_AGAIN	0x01	/* - Need another cycle */
 #define KEY_GC_REAPING_LINKS	0x02	/* - We need to reap links */
 #define KEY_GC_DESTROYING	0x04	/* - We need to destroy keys */
+#define KEY_GC_SCANNING		0x08	/* - Scan in progress */
 #define KEY_GC_REAPING_DEAD_1	0x10	/* - We need to mark dead keys */
 #define KEY_GC_REAPING_DEAD_2	0x20	/* - We need to reap dead key links */
 #define KEY_GC_REAPING_DEAD_3	0x40	/* - We need to reap dead keys */
@@ -223,9 +378,11 @@ static void key_garbage_collector(struct work_struct *work)
 
 	kenter("[%lx,%x]", gc->flags, gc->state);
 
+	mutex_lock(&key_gc_lock);
+
 	if (gc->state & KEY_GC_DESTROYING)
 		goto destroy_keys;
-	if (gc->cursor) {
+	if (gc->state & KEY_GC_SCANNING) {
 		spin_lock(&key_serial_lock);
 		goto continue_scanning;
 	}
@@ -247,17 +404,20 @@ static void key_garbage_collector(struct work_struct *work)
 
 	gc->end = TIME64_MAX;
 
-	/* As only this function is permitted to remove things from the key
-	 * serial tree, if cursor is non-NULL then it will always point to a
-	 * valid node in the tree - even if lock got dropped.
+	/* Only holders of key_gc_lock remove entries from key_serial_tree,
+	 * so a non-NULL cursor remains valid when key_serial_lock is dropped.
 	 */
 	spin_lock(&key_serial_lock);
 	gc->cursor = rb_first(&key_serial_tree);
+	if (gc->cursor)
+		gc->state |= KEY_GC_SCANNING;
 
 continue_scanning:
 	while (gc->cursor && chunk) {
 		key = rb_entry(gc->cursor, struct key, serial_node);
 		gc->cursor = rb_next(gc->cursor);
+		if (!gc->cursor)
+			gc->state &= ~KEY_GC_SCANNING;
 		chunk--;
 
 		if (!test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags)) {
@@ -273,7 +433,9 @@ static void key_garbage_collector(struct work_struct *work)
 				goto skip_dead_key;
 			} else if (key->type == &key_type_keyring &&
 				   key->restrict_link) {
-				goto found_restricted_keyring;
+				if (refcount_inc_not_zero(&key->usage))
+					goto found_restricted_keyring;
+				goto wait_unreferenced_key;
 			}
 		}
 
@@ -298,9 +460,13 @@ static void key_garbage_collector(struct work_struct *work)
 				goto found_keyring;
 		}
 
-		if (unlikely(gc->state & KEY_GC_REAPING_DEAD_3))
-			if (key->type == key_gc_dead_keytype)
-				goto destroy_dead_key;
+		if (unlikely(gc->state & KEY_GC_REAPING_DEAD_3)) {
+			if (key->type == key_gc_dead_keytype) {
+				if (refcount_inc_not_zero(&key->usage))
+					goto destroy_dead_key;
+				goto wait_unreferenced_key;
+			}
+		}
 
 	skip_dead_key:
 		if (spin_is_contended(&key_serial_lock) || need_resched())
@@ -308,10 +474,12 @@ static void key_garbage_collector(struct work_struct *work)
 	}
 
 contended:
+	if (!gc->cursor)
+		gc->state &= ~KEY_GC_SCANNING;
 	spin_unlock(&key_serial_lock);
 
 maybe_resched:
-	if (gc->cursor) {
+	if (gc->state & KEY_GC_SCANNING) {
 		if (!chunk) {
 			queue_work(key_gc_wq, &key_gc_work.work);
 			goto out;
@@ -342,23 +510,25 @@ static void key_garbage_collector(struct work_struct *work)
 	}
 
 	if (unlikely(gc->state & KEY_GC_REAPING_DEAD_2) ||
-	    !list_empty(&graveyard)) {
+	    !list_empty(&key_gc_graveyard)) {
 		/* Make sure that all pending keyring payload destructions are
 		 * fulfilled and that people aren't now looking at dead or
 		 * dying keys that they don't have a reference upon or a link
 		 * to.
 		 */
 		kdebug("gc sync");
+		mutex_unlock(&key_gc_lock);
 		synchronize_rcu();
+		mutex_lock(&key_gc_lock);
 	}
 
 	gc->state |= KEY_GC_DESTROYING;
 
 destroy_keys:
-	if (!list_empty(&graveyard)) {
+	if (!list_empty(&key_gc_graveyard)) {
 		kdebug("gc keys");
-		key_gc_unused_keys(&graveyard);
-		if (!list_empty(&graveyard)) {
+		key_gc_unused_keys(&key_gc_graveyard);
+		if (!list_empty(&key_gc_graveyard)) {
 			queue_work(key_gc_wq, &key_gc_work.work);
 			goto out;
 		}
@@ -388,9 +558,17 @@ static void key_garbage_collector(struct work_struct *work)
 	    test_bit(KEY_GC_REAP_REQUESTED, &gc->flags))
 		queue_work(key_gc_wq, &key_gc_work.work);
 out:
+	mutex_unlock(&key_gc_lock);
 	kleave(" [end %x]", gc->state);
 	return;
 
+	/* Wait for an in-flight final key_put() to finish clearing USER_ALIVE. */
+wait_unreferenced_key:
+	spin_unlock(&key_serial_lock);
+	while (test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags))
+		cpu_relax();
+	spin_lock(&key_serial_lock);
+
 	/* We found an unreferenced key - once we've removed it from the tree,
 	 * we can safely drop the lock.
 	 */
@@ -399,7 +577,7 @@ static void key_garbage_collector(struct work_struct *work)
 	rb_erase(&key->serial_node, &key_serial_tree);
 	spin_unlock(&key_serial_lock);
 
-	list_add_tail(&key->graveyard_link, &graveyard);
+	list_add_tail(&key->graveyard_link, &key_gc_graveyard);
 	gc->state |= KEY_GC_REAP_AGAIN;
 	goto maybe_resched;
 
@@ -409,6 +587,7 @@ static void key_garbage_collector(struct work_struct *work)
 found_restricted_keyring:
 	spin_unlock(&key_serial_lock);
 	keyring_restriction_gc(key, key_gc_dead_keytype);
+	key_put(key);
 	goto maybe_resched;
 
 	/* We found a keyring and we need to check the payload for links to
@@ -428,10 +607,13 @@ static void key_garbage_collector(struct work_struct *work)
 	spin_unlock(&key_serial_lock);
 	kdebug("destroy key %d", key->serial);
 	down_write(&key->sem);
+	atomic_inc(&key_type_dead.nr_keys);
+	atomic_dec_return_release(&key_gc_dead_keytype->nr_keys);
 	key->type = &key_type_dead;
 	if (key_gc_dead_keytype->destroy)
 		key_gc_dead_keytype->destroy(key);
 	memset(&key->payload, KEY_DESTROY, sizeof(key->payload));
 	up_write(&key->sem);
+	key_put(key);
 	goto maybe_resched;
 }
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 1e2a96c3fcf6..863002554df6 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -117,6 +117,7 @@ extern void __key_link_end(struct key *keyring,
 extern key_ref_t find_key_to_update(key_ref_t keyring_ref,
 				    const struct keyring_index_key *index_key);
 
+#define KEYRING_SEARCH_MAX_DEPTH	6
 struct keyring_search_context {
 	struct keyring_index_key index_key;
 	const struct cred	*cred;
@@ -172,6 +173,7 @@ extern void key_change_session_keyring(struct callback_head *twork);
 
 extern unsigned key_gc_delay;
 extern struct workqueue_struct *key_gc_wq;
+extern struct workqueue_struct *keyring_index_wq;
 extern void keyring_gc(struct key *keyring, time64_t limit);
 extern void keyring_restriction_gc(struct key *keyring,
 				   struct key_type *dead_type);
diff --git a/security/keys/key.c b/security/keys/key.c
index f2e6d62bc8ea..15a0fa8c29cc 100644
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -197,7 +197,7 @@ static inline void key_alloc_serial(struct key *key)
  * @cred: The credentials specifying UID namespace.
  * @perm: The permissions mask of the new key.
  * @flags: Flags specifying quota properties.
- * @restrict_link: Optional link restriction for new keyrings.
+ * @restrict_link: Link restriction, or NULL. Must be NULL for non-keyrings.
  *
  * Allocate a key of the specified type with the attributes given.  The key is
  * returned in an uninstantiated state and the caller needs to instantiate the
@@ -235,6 +235,8 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	key = ERR_PTR(-EINVAL);
 	if (!desc || !*desc)
 		goto error;
+	if (restrict_link && type != &key_type_keyring)
+		goto error;
 
 	if (type->vet_description) {
 		ret = type->vet_description(desc);
@@ -322,6 +324,9 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	/* publish the key by giving it a serial number */
 	refcount_inc(&key->domain_tag->usage);
 	atomic_inc(&user->nkeys);
+	atomic_inc(&type->nr_keys);
+	if (restrict_link && restrict_link->keytype)
+		atomic_inc(&restrict_link->keytype->nr_keys);
 	key_alloc_serial(key);
 
 error:
@@ -741,6 +746,7 @@ void key_put(struct key *key)
 				spin_unlock_irqrestore(&key->user->lock, flags);
 			}
 			/* Mark key as safe for GC after key->user done. */
+			atomic_inc(&key->type->gc_pending);
 			clear_bit_unlock(KEY_FLAG_USER_ALIVE, &key->flags);
 			key_schedule_gc_work(false);
 		}
@@ -1367,8 +1373,9 @@ void __init key_init(void)
 			0, SLAB_HWCACHE_ALIGN | SLAB_PANIC | SLAB_NO_MERGE, NULL);
 
 	key_gc_wq = alloc_workqueue("key_gc", WQ_PERCPU, 0);
-	if (!key_gc_wq)
-		panic("Cannot create key_gc workqueue\n");
+	keyring_index_wq = alloc_workqueue("keyring_index", WQ_PERCPU, 0);
+	if (!key_gc_wq || !keyring_index_wq)
+		panic("Cannot create key garbage collection workqueues\n");
 
 	/* add the special key types */
 	list_add_tail(&key_type_keyring.link, &key_types_list);
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index e286ef301db5..d3c754b479aa 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -25,12 +25,6 @@
 #include <net/net_namespace.h>
 #include "internal.h"
 
-/*
- * When plumbing the depths of the key tree, this sets a hard limit
- * set on how deep we're willing to go.
- */
-#define KEYRING_SEARCH_MAX_DEPTH 6
-
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -178,7 +172,7 @@ static void keyring_index_free(struct key *keyring)
 
 	rcu_assign_pointer(keyring->index, NULL);
 	/* rhashtable_destroy() may sleep, so defer via rcu_work. */
-	queue_rcu_work(system_dfl_wq, &index->rcu_work);
+	queue_rcu_work(keyring_index_wq, &index->rcu_work);
 }
 
 static DEFINE_RWLOCK(keyring_name_lock);
@@ -493,6 +487,9 @@ struct key *keyring_alloc(const char *description, kuid_t uid, kgid_t gid,
 	if (!IS_ERR(keyring)) {
 		ret = key_instantiate_and_link(keyring, NULL, 0, dest, NULL);
 		if (ret < 0) {
+			if (restrict_link && restrict_link->keytype)
+				atomic_dec_return_release(&restrict_link->keytype->nr_keys);
+			keyring->restrict_link = NULL;
 			key_put(keyring);
 			keyring = ERR_PTR(ret);
 		}
@@ -939,6 +936,8 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
 		ret = -EDEADLK;
 	} else {
+		if (restrict_link && restrict_link->keytype)
+			atomic_inc(&restrict_link->keytype->nr_keys);
 		keyring->restrict_link = restrict_link;
 		notify_key(keyring, NOTIFY_KEY_SETATTR, 0);
 	}
@@ -1715,12 +1714,14 @@ void keyring_restriction_gc(struct key *keyring, struct key_type *dead_type)
 	down_write(&keyring->sem);
 
 	keyres = keyring->restrict_link;
+	if (keyres->keytype == dead_type) {
+		keyres->check = restrict_link_reject;
 
-	keyres->check = restrict_link_reject;
-
-	key_put(keyres->key);
-	keyres->key = NULL;
-	keyres->keytype = NULL;
+		key_put(keyres->key);
+		keyres->key = NULL;
+		atomic_dec_return_release(&dead_type->nr_keys);
+		keyres->keytype = NULL;
+	}
 
 	up_write(&keyring->sem);
 
-- 
2.47.3

