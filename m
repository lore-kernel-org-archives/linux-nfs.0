Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863529;
	b=h8aVjijZA1VeDhzuM1atC7tPhnmaoliQB0GKVDoOrnLHKcJ3+hpyprVPI5qXWbrKc7M2
	 EbTm0HJS7Uskx4FXHau4oLb9AXOIES9IXnpZiG1/P8uPupbD1s9o4cLQEsRXWTTwY1p84
	 NR6VcDse3fI8B9/ShOPJweE0TQWUG8Fl9Mh6MFwdFMqS3WSn4/EMsxEgZH88zMzf8WTDj
	 iVZx4wNJr4O7Jad1NG+++zPu7zywLLegbZPdL+UWKeIlyHXfcOKJWKb/7FtAK86U3PRZi
	 hLgfVwrwbxHjbSTBcEOkwz5qXuJdIO6gp+TeFPr38VhfNrUo5KpcQG6MGDLDNOXEdfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AQe7eGALsnJxTgjsLS7yBGCOEX51THmZCnU89jiQxnA=;
	b=rFlk+ycBvmPG+cbtfLy5x/Pro3M2y/5cJYIl/LYx2KUwp52acPobvcZfrHlVG63Hmb5G
	 oA/fvLtOUQhi+U6UjyhFJ2nMhjn8tbCe4ueWxOxDME7BvuNOesXqthW6iv9YT5PD7xMg4
	 ChFhK4iNQ6V/aiNeecVDwdAoFooBdqyZXFLEvG2+RUnxyEoxQ2w+x7pEbl2wKRCrNzd90
	 ZPo3d3hB23kOqApmbrIIpedwCrb9DqHceANWJ/OenVjv9wmPMw8cV2YosZovp02lmFdBI
	 4NvdsKwlzDEU3qtvvXYtEv32fp0mnoBrb98/7AzQIzaBayP+AHROaAyE5Xnu6UkPXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S70GVzW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9C923606A31F;
	Sat,  2 Jan 2027 04:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S70GVzW3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C25971F000D1;
	Sat,  2 Jan 2027 04:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863529;
	bh=AQe7eGALsnJxTgjsLS7yBGCOEX51THmZCnU89jiQxnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S70GVzW3raGAiVtqR2eT07IHFTdC9PeY7fnKRJSoOqCNM2QSyTawmnyhrhSga6qfj
	 unq2PjrtdVBlgUpfGajdf1eTpC0piFN4oSi+Zf422RwBrXQJG51OYfwHO5YJV50661
	 EkGaJY9jl9QA+ERRZw9iLBzbhm1Nju8sL1V6T4G6msVx3Iwg24ECJ0LDk5ODYwrmrB
	 iDseyetbYF2HX/z9aegBJZslPtKxUGe7whKMP3YQoHzgDEIU5IxT0Bx1AoeDGvmdHp
	 us8FYQdyLfhohKgOs9yqzuJBdBhcmh8wn5BdeHIQ6XzPy7mHzxZlZeDV5v+V7DUhRb
	 rYcF5Agms8d2A==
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
Subject: [PATCH v11 05/15] KEYS: Add key_gc_flush() for draining RCU callbacks
Date: Sat,  2 Jan 2027 06:18:13 +0200
Message-ID: <20270102041823.1606873-6-jarkko@kernel.org>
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

Clearing a cache keyring defers key_put() to a work item that is
queued after an RCU grace period. The last put only schedules garbage
collection, so unused keys can still pin a module when userspace tries
to unload it.

Revoke the authorisation key even on a failed request-key upcall.
Invalidation alone leaves the target pinned until the helper task,
its credentials and its session keyring have all been released.

Drain the link and authorisation callbacks. rcu_barrier() only ensures
that keyring index teardown has been queued, so move that work to a
private workqueue and flush it too. Then collect unused keys of all
requested types in one pass. Take detached keys from the collector
first and reuse its grace period when possible. Serialize flushes so
none can miss keys being destroyed by another flush.

Track keys and restrictions for registered types. Keep allocation and
final put counters on separate cache lines and skip both updates for
permanent key types.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/key-type.h    |   4 +
 include/linux/key.h         |   8 +-
 security/keys/gc.c          | 230 +++++++++++++++++++++++++++++++++---
 security/keys/internal.h    |   1 +
 security/keys/key.c         |  17 ++-
 security/keys/keyring.c     |  19 ++-
 security/keys/request_key.c |   7 +-
 7 files changed, 257 insertions(+), 29 deletions(-)

diff --git a/include/linux/key-type.h b/include/linux/key-type.h
index bb97bd3e5af4..448fe8825d8b 100644
--- a/include/linux/key-type.h
+++ b/include/linux/key-type.h
@@ -10,6 +10,7 @@
 
 #include <linux/key.h>
 #include <linux/errno.h>
+#include <linux/cache.h>
 
 #ifdef CONFIG_KEYS
 
@@ -163,6 +164,9 @@ struct key_type {
 	/* internal fields */
 	struct list_head	link;		/* link in types list */
 	struct lock_class_key	lock_class;	/* key->sem lock class */
+	bool			track_keys;	/* Type can be unregistered */
+	atomic_t		nr_keys ____cacheline_aligned_in_smp;
+	atomic_t		gc_pending ____cacheline_aligned_in_smp;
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
index 6def0eaaefc7..129628aeb235 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -5,6 +5,7 @@
  * Written by David Howells (dhowells@redhat.com)
  */
 
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/security.h>
 #include <keys/keyring-type.h>
@@ -28,6 +29,15 @@ static struct {
 	.work = __WORK_INITIALIZER(key_gc_work.work, key_garbage_collector),
 };
 
+/* Private, so that __key_gc_flush() can wait for keyring index teardown. */
+struct workqueue_struct *keyring_index_wq __ro_after_init;
+
+static LIST_HEAD(key_gc_graveyard);
+static DEFINE_MUTEX(key_gc_lock);
+static DEFINE_MUTEX(key_gc_flush_lock);
+
+#define KEY_GC_DESTROYING	0x04	/* Graveyard has passed a grace period */
+
 /*
  * Delay between key revocation/expiry in seconds
  */
@@ -160,10 +170,14 @@ void key_gc_keytype(struct key_type *ktype)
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
@@ -177,8 +191,8 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 #endif
 
 		/* Throw away the key data if the key is instantiated */
-		if (state == KEY_IS_POSITIVE && key->type->destroy)
-			key->type->destroy(key);
+		if (state == KEY_IS_POSITIVE && type->destroy)
+			type->destroy(key);
 
 		security_key_free(key);
 
@@ -192,9 +206,164 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
 
 		memzero_explicit(key, sizeof(*key));
 		kmem_cache_free(key_jar, key);
+		if (restrict_type)
+			atomic_dec_return_release(&restrict_type->nr_keys);
+		if (!type->track_keys)
+			continue;
+
+		/* The next key keeps the type alive across the batch. */
+		batch++;
+		if (chunk && !list_empty(keys) &&
+		    list_first_entry(keys, struct key, graveyard_link)->type == type)
+			continue;
+		atomic_sub_return_release(batch, &type->gc_pending);
+		atomic_sub_return_release(batch, &type->nr_keys);
+		batch = 0;
+	}
+}
+
+/* Match the first key at or above the saved serial number. */
+static int key_gc_cmp_serial(const void *data, const struct rb_node *node)
+{
+	const key_serial_t *serial = data;
+	const struct key *key = rb_entry(node, struct key, serial_node);
+
+	return key->serial < *serial;
+}
+
+static bool key_gc_match(struct key_type * const *types, struct key_type *type)
+{
+	for (; *types; types++)
+		if (*types == type)
+			return true;
+	return false;
+}
+
+static unsigned long key_gc_pending(struct key_type * const *types)
+{
+	unsigned long pending = 0;
+
+	for (; *types; types++)
+		pending += atomic_read_acquire(&(*types)->gc_pending);
+	return pending;
+}
+
+/* The worker may already have waited for a grace period for these keys. */
+static unsigned long key_gc_take_graveyard(struct key_type * const *types,
+					   struct list_head *graveyard,
+					   bool *need_sync)
+{
+	struct key *key, *tmp;
+	unsigned long count = 0;
+
+	list_for_each_entry_safe(key, tmp, &key_gc_graveyard, graveyard_link) {
+		if (!key_gc_match(types, key->type))
+			continue;
+		list_move_tail(&key->graveyard_link, graveyard);
+		count++;
 	}
+	if (count && !(key_gc_work.state & KEY_GC_DESTROYING))
+		*need_sync = true;
+	return count;
 }
 
+static void key_gc_reap(struct key_type * const *types)
+{
+	unsigned int chunk = KEY_GC_CHUNK_SIZE;
+	unsigned long detached, pending;
+	struct rb_node *cursor;
+	bool need_sync = false;
+	LIST_HEAD(graveyard);
+	struct key *key;
+
+	/* Don't miss keys on another flush's private graveyard. */
+	guard(mutex)(&key_gc_flush_lock);
+	mutex_lock(&key_gc_lock);
+	pending = key_gc_pending(types);
+	if (!pending)
+		goto unlock;
+
+	detached = key_gc_take_graveyard(types, &graveyard, &need_sync);
+	if (detached == pending)
+		goto unlock;
+
+	spin_lock(&key_serial_lock);
+	cursor = rb_first(&key_serial_tree);
+	while (cursor) {
+		key = rb_entry(cursor, struct key, serial_node);
+		cursor = rb_next(cursor);
+
+		if (key_gc_match(types, key->type) &&
+		    !test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags)) {
+			if (key_gc_work.cursor == &key->serial_node)
+				key_gc_work.cursor = cursor;
+			rb_erase(&key->serial_node, &key_serial_tree);
+			list_add_tail(&key->graveyard_link, &graveyard);
+			need_sync = true;
+			if (++detached == key_gc_pending(types))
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
+	if (detached < key_gc_pending(types))
+		key_gc_take_graveyard(types, &graveyard, &need_sync);
+unlock:
+	mutex_unlock(&key_gc_lock);
+
+	if (need_sync)
+		synchronize_rcu();
+	while (!list_empty(&graveyard)) {
+		key_gc_unused_keys(&graveyard);
+		cond_resched();
+	}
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
+/**
+ * __key_gc_flush - Drain deferred releases and collect unused keys
+ * @types: NULL-terminated array of registered key types to collect
+ *
+ * Clear or revoke the cache keyring before calling.  Wait for deferred
+ * link removal and request-key authorisation payload disposal, not for
+ * live references or the destruction of unrelated keyrings.  May sleep.
+ */
+void __key_gc_flush(struct key_type * const *types)
+{
+	if (!key_gc_needed(types))
+		return;
+
+	/* The barrier only queues index teardown. That work puts the keys. */
+	rcu_barrier();
+	flush_workqueue(keyring_index_wq);
+	key_gc_reap(types);
+}
+EXPORT_SYMBOL_GPL(__key_gc_flush);
+
 /*
  * Garbage collector for unused keys.
  *
@@ -204,11 +373,10 @@ static noinline void key_gc_unused_keys(struct list_head *keys)
  */
 static void key_garbage_collector(struct work_struct *work)
 {
-	static LIST_HEAD(graveyard);
 	typeof(key_gc_work) *gc = &key_gc_work;
 #define KEY_GC_REAP_AGAIN	0x01	/* - Need another cycle */
 #define KEY_GC_REAPING_LINKS	0x02	/* - We need to reap links */
-#define KEY_GC_DESTROYING	0x04	/* - We need to destroy keys */
+#define KEY_GC_SCANNING		0x08	/* - Scan in progress */
 #define KEY_GC_REAPING_DEAD_1	0x10	/* - We need to mark dead keys */
 #define KEY_GC_REAPING_DEAD_2	0x20	/* - We need to reap dead key links */
 #define KEY_GC_REAPING_DEAD_3	0x40	/* - We need to reap dead keys */
@@ -221,9 +389,11 @@ static void key_garbage_collector(struct work_struct *work)
 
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
@@ -245,17 +415,20 @@ static void key_garbage_collector(struct work_struct *work)
 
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
@@ -271,7 +444,9 @@ static void key_garbage_collector(struct work_struct *work)
 				goto skip_dead_key;
 			} else if (key->type == &key_type_keyring &&
 				   key->restrict_link) {
-				goto found_restricted_keyring;
+				if (refcount_inc_not_zero(&key->usage))
+					goto found_restricted_keyring;
+				goto wait_unreferenced_key;
 			}
 		}
 
@@ -296,9 +471,13 @@ static void key_garbage_collector(struct work_struct *work)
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
@@ -306,10 +485,12 @@ static void key_garbage_collector(struct work_struct *work)
 	}
 
 contended:
+	if (!gc->cursor)
+		gc->state &= ~KEY_GC_SCANNING;
 	spin_unlock(&key_serial_lock);
 
 maybe_resched:
-	if (gc->cursor) {
+	if (gc->state & KEY_GC_SCANNING) {
 		if (!chunk) {
 			queue_work(system_dfl_long_wq, &key_gc_work.work);
 			goto out;
@@ -340,23 +521,25 @@ static void key_garbage_collector(struct work_struct *work)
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
 			queue_work(system_dfl_long_wq, &key_gc_work.work);
 			goto out;
 		}
@@ -386,9 +569,17 @@ static void key_garbage_collector(struct work_struct *work)
 	    test_bit(KEY_GC_REAP_REQUESTED, &gc->flags))
 		queue_work(system_dfl_long_wq, &key_gc_work.work);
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
@@ -397,7 +588,7 @@ static void key_garbage_collector(struct work_struct *work)
 	rb_erase(&key->serial_node, &key_serial_tree);
 	spin_unlock(&key_serial_lock);
 
-	list_add_tail(&key->graveyard_link, &graveyard);
+	list_add_tail(&key->graveyard_link, &key_gc_graveyard);
 	gc->state |= KEY_GC_REAP_AGAIN;
 	goto maybe_resched;
 
@@ -407,6 +598,7 @@ static void key_garbage_collector(struct work_struct *work)
 found_restricted_keyring:
 	spin_unlock(&key_serial_lock);
 	keyring_restriction_gc(key, key_gc_dead_keytype);
+	key_put(key);
 	goto maybe_resched;
 
 	/* We found a keyring and we need to check the payload for links to
@@ -426,10 +618,12 @@ static void key_garbage_collector(struct work_struct *work)
 	spin_unlock(&key_serial_lock);
 	kdebug("destroy key %d", key->serial);
 	down_write(&key->sem);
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
index 8abb0980930e..5750655c0186 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -171,6 +171,7 @@ extern long join_session_keyring(const char *name);
 extern void key_change_session_keyring(struct callback_head *twork);
 
 extern unsigned key_gc_delay;
+extern struct workqueue_struct *keyring_index_wq;
 extern void keyring_gc(struct key *keyring, time64_t limit);
 extern void keyring_restriction_gc(struct key *keyring,
 				   struct key_type *dead_type);
diff --git a/security/keys/key.c b/security/keys/key.c
index 3d69845f1787..ab0f22b48bc2 100644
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
@@ -322,6 +324,10 @@ struct key *key_alloc(struct key_type *type, const char *desc,
 	/* publish the key by giving it a serial number */
 	refcount_inc(&key->domain_tag->usage);
 	atomic_inc(&user->nkeys);
+	if (type->track_keys)
+		atomic_inc(&type->nr_keys);
+	if (restrict_link && restrict_link->keytype)
+		atomic_inc(&restrict_link->keytype->nr_keys);
 	key_alloc_serial(key);
 
 error:
@@ -741,6 +747,8 @@ void key_put(struct key *key)
 				spin_unlock_irqrestore(&key->user->lock, flags);
 			}
 			/* Mark key as safe for GC after key->user done. */
+			if (key->type->track_keys)
+				atomic_inc(&key->type->gc_pending);
 			clear_bit_unlock(KEY_FLAG_USER_ALIVE, &key->flags);
 			key_schedule_gc_work(false);
 		}
@@ -1326,7 +1334,8 @@ int register_key_type(struct key_type *ktype)
 			goto out;
 	}
 
-	/* store the type */
+	/* Permanent types installed by key_init() never need flushing. */
+	ktype->track_keys = true;
 	list_add(&ktype->link, &key_types_list);
 
 	pr_notice("Key type %s registered\n", ktype->name);
@@ -1366,6 +1375,10 @@ void __init key_init(void)
 	key_jar = kmem_cache_create("key_jar", sizeof(struct key),
 			0, SLAB_HWCACHE_ALIGN | SLAB_PANIC | SLAB_NO_MERGE, NULL);
 
+	keyring_index_wq = alloc_workqueue("keyring_index", WQ_UNBOUND, 0);
+	if (!keyring_index_wq)
+		panic("Cannot create keyring_index workqueue\n");
+
 	/* add the special key types */
 	list_add_tail(&key_type_keyring.link, &key_types_list);
 	list_add_tail(&key_type_dead.link, &key_types_list);
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index e286ef301db5..e091d0183835 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -178,7 +178,7 @@ static void keyring_index_free(struct key *keyring)
 
 	rcu_assign_pointer(keyring->index, NULL);
 	/* rhashtable_destroy() may sleep, so defer via rcu_work. */
-	queue_rcu_work(system_dfl_wq, &index->rcu_work);
+	queue_rcu_work(keyring_index_wq, &index->rcu_work);
 }
 
 static DEFINE_RWLOCK(keyring_name_lock);
@@ -493,6 +493,9 @@ struct key *keyring_alloc(const char *description, kuid_t uid, kgid_t gid,
 	if (!IS_ERR(keyring)) {
 		ret = key_instantiate_and_link(keyring, NULL, 0, dest, NULL);
 		if (ret < 0) {
+			if (restrict_link && restrict_link->keytype)
+				atomic_dec_return_release(&restrict_link->keytype->nr_keys);
+			keyring->restrict_link = NULL;
 			key_put(keyring);
 			keyring = ERR_PTR(ret);
 		}
@@ -939,6 +942,8 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
 		ret = -EDEADLK;
 	} else {
+		if (restrict_link && restrict_link->keytype)
+			atomic_inc(&restrict_link->keytype->nr_keys);
 		keyring->restrict_link = restrict_link;
 		notify_key(keyring, NOTIFY_KEY_SETATTR, 0);
 	}
@@ -1715,12 +1720,14 @@ void keyring_restriction_gc(struct key *keyring, struct key_type *dead_type)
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
 
diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 40fbcd15be43..7cbead02a114 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -65,8 +65,11 @@ void complete_request_key(struct key *authkey, int error)
 
 	if (error < 0)
 		key_negate_and_link(key, key_negative_timeout, NULL, authkey);
-	else
-		key_revoke(authkey);
+
+	/* Invalidation alone leaves the target pinned by the helper's
+	 * session keyring until its task and credentials have been freed.
+	 */
+	key_revoke(authkey);
 }
 EXPORT_SYMBOL(complete_request_key);
 
-- 
2.47.3

