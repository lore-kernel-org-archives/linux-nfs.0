Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971954;
	b=0VVzastKWaDVuXL6P+arQGykw5glMBbrr7n8e8HCpDweZ4NeBb6IdpsgH3zY7mnsW/bu
	 6a/S8EkQ+09HmiEfVCh51ydTggRRTbKLTnN3sA2AF9e2y+kKlNon1Nk8vUo7Fc5WHWXOv
	 EbmPElCijLS5F7nMuAZC3mYwS2mK1PB0G1hPOGnp8bzO+LxkmtbQfRS/Uza2R33csZLzq
	 WMMoionRqUj0IKTVgTizj5hNUgkpWnsy1Fy10nmZz6Qzn6b1KIrfrluFOhPgy0I/T7bDT
	 UNbNLUZHoonZlZCtJQWzeD4lXgyO/Zs0wfNyP2QChjYFHC+4KCk/4ECWNnZ5evwGjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SG7VoDGRpAUqT1pEav+gwQ338D83g88QPv53y8hIL1E=;
	b=fE7WL42uo3In5/dzIdg0Swn1J0UDzoQ3j6G64rQN6AHv/4wazspZTiF94h08j4U7U/Iv
	 Y8VGETS8H4m7agxcDH131XxVEWJ1JlROgUUYDuj7UoCzhH6CHoMhEgACJiasK3EesXOKu
	 xMmLoqfk048rVPGQoQgp5mkm572Rgf3m6084byBgBdH6iwQe4VAzeudlFX+A44yLSiEC8
	 TCdYrW4QMTmHmtDrNY26Iqh2kz6pOhmWd9oKPHJaZ66hv9R+nljoYVpDP5LF1Na8Z/t5Y
	 CHouu9pDvd9/aiaN4SanHoWZV2p+w7JMxtdx8h8IrEqv08yC2E/mYGEcpTKpbk8MdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzlkwCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B28AA606A32F;
	Sun, 29 Nov 2026 17:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzlkwCn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1AA091F00927;
	Sun, 29 Nov 2026 17:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971953;
	bh=SG7VoDGRpAUqT1pEav+gwQ338D83g88QPv53y8hIL1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LTzlkwCnhuTGwWgxkDc0kNLha5igphu3Tr6PPyeyBhTs3LncPmnDvnMfCsLVrus7t
	 20xAS2IEjFRzMV9czJWhsoMvtJFTJVhSkX6rGuk2DwrwgNwh4TpB1DHxTFjgQ6uc+7
	 KJyE+Pd51f4knOrVPTiLKYyx6zeXt8fURyIe0I9MeBInyM9YEsiX0UG7kTvi7zRHab
	 QQ/XqfycrlxNWhngPtgoxDHTkYNufjo4Lm/w/bRTaGzedL/Q0lmJluIjkuRG/nNi2c
	 0fKkeal0S3PXltDG91GQ9RV2dD8Qq1arLdUZLtLy0GzHnZc8zzQLSHm4KLldEMiD1L
	 zojJSqnWbnzfw==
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
Subject: [PATCH v7 01/14] KEYS: Move key garbage collection to a dedicated workqueue
Date: Sun, 29 Nov 2026 19:05:30 +0200
Message-ID: <20261129170543.2915157-2-jarkko@kernel.org>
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

key_gc_work is currently scheduled on the default system workqueue,
sharing execution and flush domains with unrelated system work items.

Allocate a dedicated key_gc workqueue in key_init() with WQ_PERCPU to
preserve the per-CPU bound execution and cache locality of
schedule_work(), and queue key_gc_work onto key_gc_wq.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/gc.c       | 10 ++++++----
 security/keys/internal.h |  1 +
 security/keys/key.c      |  6 +++++-
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/security/keys/gc.c b/security/keys/gc.c
index 61cb2b9a7aaf..a095e5d48529 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -19,6 +19,8 @@ unsigned key_gc_delay = 5 * 60;
  * Reaper for unused keys.
  */
 static void key_garbage_collector(struct work_struct *work);
+
+struct workqueue_struct *key_gc_wq __ro_after_init;
 DECLARE_WORK(key_gc_work, key_garbage_collector);
 
 /*
@@ -59,7 +61,7 @@ void key_schedule_gc(time64_t gc_at)
 
 	if (gc_at <= now || test_bit(KEY_GC_REAP_KEYTYPE, &key_gc_flags)) {
 		kdebug("IMMEDIATE");
-		schedule_work(&key_gc_work);
+		queue_work(key_gc_wq, &key_gc_work);
 	} else if (gc_at < key_gc_next_run) {
 		kdebug("DEFERRED");
 		key_gc_next_run = gc_at;
@@ -87,7 +89,7 @@ void key_set_expiry(struct key *key, time64_t expiry)
 void key_schedule_gc_links(void)
 {
 	set_bit(KEY_GC_KEY_EXPIRED, &key_gc_flags);
-	schedule_work(&key_gc_work);
+	queue_work(key_gc_wq, &key_gc_work);
 }
 
 /*
@@ -121,7 +123,7 @@ void key_gc_keytype(struct key_type *ktype)
 	set_bit(KEY_GC_REAP_KEYTYPE, &key_gc_flags);
 
 	kdebug("schedule");
-	schedule_work(&key_gc_work);
+	queue_work(key_gc_wq, &key_gc_work);
 
 	kdebug("sleep");
 	wait_on_bit(&key_gc_flags, KEY_GC_REAPING_KEYTYPE,
@@ -335,7 +337,7 @@ static void key_garbage_collector(struct work_struct *work)
 	}
 
 	if (gc_state & KEY_GC_REAP_AGAIN)
-		schedule_work(&key_gc_work);
+		queue_work(key_gc_wq, &key_gc_work);
 	kleave(" [end %x]", gc_state);
 	return;
 
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 73d71de274c2..e7a999d226d3 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -166,6 +166,7 @@ extern void key_change_session_keyring(struct callback_head *twork);
 
 extern struct work_struct key_gc_work;
 extern unsigned key_gc_delay;
+extern struct workqueue_struct *key_gc_wq;
 extern void keyring_gc(struct key *keyring, time64_t limit);
 extern void keyring_restriction_gc(struct key *keyring,
 				   struct key_type *dead_type);
diff --git a/security/keys/key.c b/security/keys/key.c
index 3c3fe43d874c..4f38b58b1a45 100644
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -742,7 +742,7 @@ void key_put(struct key *key)
 			}
 			/* Mark key as safe for GC after key->user done. */
 			clear_bit_unlock(KEY_FLAG_USER_ALIVE, &key->flags);
-			schedule_work(&key_gc_work);
+			queue_work(key_gc_wq, &key_gc_work);
 		}
 	}
 }
@@ -1366,6 +1366,10 @@ void __init key_init(void)
 	key_jar = kmem_cache_create("key_jar", sizeof(struct key),
 			0, SLAB_HWCACHE_ALIGN | SLAB_PANIC | SLAB_NO_MERGE, NULL);
 
+	key_gc_wq = alloc_workqueue("key_gc", WQ_PERCPU, 0);
+	if (!key_gc_wq)
+		panic("Cannot create key_gc workqueue\n");
+
 	/* add the special key types */
 	list_add_tail(&key_type_keyring.link, &key_types_list);
 	list_add_tail(&key_type_dead.link, &key_types_list);
-- 
2.47.3

