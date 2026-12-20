Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797008;
	b=KVDWNuaVkMwB0Vfj1qFBWTAB/4BIIaWbRWftuwr1GfNGmtZYRs14d2fj2DQbOFY3ZrpB
	 QN2GljXZzJrV8Hq+sP5qa0yAlplyU2dQwXlz5AwyBQ+VpjE0ICUw86Eb75Xmt9f6gUuSI
	 KkFSnRJDdoWPSit6xjb2LZdDqZpiQSBfmuhDbQkxS93fe/iO73tdjVVuER/caGi4S6eJb
	 CQ/tVyqvspf3jiU5sWZ1w+bNoVRwJLNVGjuPXKs8CmqZJWTlGYFvRYB7UsVhFIklfxBED
	 aguobqMKqfYjw8VzMuF7WOc+FuE8vmgAW8c9cRNFKeOyQsZy10G5F7FOJFFsVLYwUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OTviilJTU+IPn5xzGtsspRoo/BrBzE+ESLq9jY8f2/c=;
	b=nHwVsGWPNpiELXy5N1QswbhSUGmhCtqcofBPdIG/XqkJGNWIVVuonvwpLfuPNkAGKuNb
	 TMw3G8VWpfN/Sac8ohPgbJVlNfTyw0KWzLv48uIzzdaMf0k+2lcouXNgM8z+gmEVP6GBo
	 qigKyZWWSk7nLLWDzBE0fsqTb1yWHa4f38dfTmVs3VAytZA6DMK2pP2j73fuhru9zCAib
	 TLNVstMPUdmM4vlejYt0FktsT4hZEsAm5OfQR6awfpVR6SB/hU7uYhCKnMVX4vsFQSj73
	 nPN2ksio7CM2sq2a04asLm27l1OVRBvNUNC1EOdI5RFdpnmYuub5xXUMTvUFKgYdvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWmEc2db;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ACD3D606A33C;
	Sun, 20 Dec 2026 20:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWmEc2db
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D20DB1F000DB;
	Sun, 20 Dec 2026 20:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797008;
	bh=OTviilJTU+IPn5xzGtsspRoo/BrBzE+ESLq9jY8f2/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EWmEc2db9vFn4nH7gieXsDVbDub3dx8ECMxHXppvIFL0nPOs/PQnt9hYTUU9WobZ9
	 1Nv24K9iI/DqTitoNpyC97Sz9EIHZTl9gQrH/wSvOQ5dOHdpYq8vr8UFg+FHA56Qkq
	 qVE2elkQJJE/84ynlb0bkY4vGmTfteX2YzM2EmdnhkPTGYmyn/nGW//+ykH/jboLte
	 +oeqV9U8Mb94M0+FXEBs5GbZWOQc/mH8kp23tCaqtESf0+GKEooPnc0X03t0Gu71fl
	 nr3xm0/iaeYFUoOrn53QqbjPEPW1k4Z8bh5qqMea+nyrA7o977WXgq1FTT7wT+UGwC
	 387Ks8E+4Ut1Q==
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
	Willem de Bruijn <willemb@google.com>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH v9 03/15] KEYS: Move key garbage collection to a dedicated workqueue
Date: Sun, 20 Dec 2026 22:02:56 +0200
Message-ID: <20261220200308.2963925-4-jarkko@kernel.org>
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

key_gc_work is currently scheduled on the default system workqueue,
sharing execution and flush domains with unrelated system work items.

Allocate a dedicated key_gc workqueue in key_init() with WQ_PERCPU to
preserve the per-CPU bound execution and cache locality of
schedule_work(), and queue key_gc_work onto key_gc_wq.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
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
index 4cf6b8070227..423c317eb0b7 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -172,6 +172,7 @@ extern void key_change_session_keyring(struct callback_head *twork);
 
 extern struct work_struct key_gc_work;
 extern unsigned key_gc_delay;
+extern struct workqueue_struct *key_gc_wq;
 extern void keyring_gc(struct key *keyring, time64_t limit);
 extern void keyring_restriction_gc(struct key *keyring,
 				   struct key_type *dead_type);
diff --git a/security/keys/key.c b/security/keys/key.c
index c08082443418..21a9d67f7f57 100644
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

