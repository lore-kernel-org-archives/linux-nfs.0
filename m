Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863522;
	b=OQOA9T6Wq3zH0jVC8+vizNBuiBUkzhtc1E+SboCn9OEJ9pqc8i2zLZtL6TtbdL+2mQyH
	 SvLvbHKGr0anqPmpu0sGIHM09nqNDDZ6bRWWY07u6T/gIlqTpUC2r5E72hP/AODdSWNfm
	 7LeVV9d3jaywXcTf2z1n4f6Sv4boluxL5sDHO7Q8HBgS3QvB79ceZbUl6FbqOoc4JA2zc
	 6ZZRLIHvirnxddT/qSl0WzCgFlNKsRhRWfPOorApb4lKiuqZr3JjVSh4ufS0dRcrKkKqd
	 gx3Zgn6nOrqKOYJi/OaHndVi0AeyXrs/IHWjyT7uv4rzI94zanvkBhE2xrS6Hae+OcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fBQit0/9WrhDmEyLw4NdlSwncqrkvjlBFUmuxbTtPHI=;
	b=yetCcC/Y4xPxOLZ+n+MqxuzWTefv4udak4RL9lHnsxY1znCOPjlKQKTTR8S4UTuGozFs
	 Z70+qm4Z7mzTXvGglOzrVzmqaiA6Ttgu1bANVNzZLriaNPJTwT/Gw81JAMyjUfUoWY6Qk
	 D7v2uyGlJDO/Mfef6ZXlaPkCGariGXG+at4I8nzYHQO115Awin47Fh8bG6h94JN6wGJfQ
	 tbPY6Wle9KPd7ZPv9Hr1qhbxHJjfgK9CB7nrSP5MwRSfwko+ppV4Jg6qVuvpZHseIMbYj
	 tYadJFEcgUTkgxhLmGECnnNh/Tx+t2H7bGkOXWQfrzzOWtaY4Z6PjLXDUL+bIbBIGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv5ULVak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EE192606A684;
	Sat,  2 Jan 2027 04:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv5ULVak
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 197A41F00A36;
	Sat,  2 Jan 2027 04:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863521;
	bh=fBQit0/9WrhDmEyLw4NdlSwncqrkvjlBFUmuxbTtPHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nv5ULVakZlwuKPeO8Ft9uQv+un+Y0+lnZsAQMdu7yHBY3JwKtWyFV5ygaJpZBeO6n
	 DVQvEJ2h/ityaOLngf0zo30q+tdxSrC6+ed1M9bqfgeJLq3bhlidaJupabBOg7DAoF
	 A4I9zGQkF4foiAnwcwTXPycnC/2tZDZPSYDYe7923K+kURtZaTuQ3UAj/fhZl1+8c0
	 wk6whKdLa58GKIAAMoS8D7j3oN8ZZ6jKoLrHK3naDcNOyFZ3TE20Ov9plVpXCJQSLY
	 GVqn+Pfb9HmYfww9jtxyOmF8UFgN/06EqGlTNqppLoYn4pDHvTKpftDfeChbxoHiQK
	 we7CFiILVMX4Q==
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
Subject: [PATCH v11 03/15] KEYS: Run garbage collection on system_dfl_long_wq
Date: Sat,  2 Jan 2027 06:18:11 +0200
Message-ID: <20270102041823.1606873-4-jarkko@kernel.org>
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

A key serial tree scan can occupy a per-CPU worker for seconds. Queue
the collector on the unbound workqueue for long-running work instead.
The collector has a single work item and needs no private flush domain.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/gc.c  | 8 ++++----
 security/keys/key.c | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/security/keys/gc.c b/security/keys/gc.c
index 61cb2b9a7aaf..c454f2719458 100644
--- a/security/keys/gc.c
+++ b/security/keys/gc.c
@@ -59,7 +59,7 @@ void key_schedule_gc(time64_t gc_at)
 
 	if (gc_at <= now || test_bit(KEY_GC_REAP_KEYTYPE, &key_gc_flags)) {
 		kdebug("IMMEDIATE");
-		schedule_work(&key_gc_work);
+		queue_work(system_dfl_long_wq, &key_gc_work);
 	} else if (gc_at < key_gc_next_run) {
 		kdebug("DEFERRED");
 		key_gc_next_run = gc_at;
@@ -87,7 +87,7 @@ void key_set_expiry(struct key *key, time64_t expiry)
 void key_schedule_gc_links(void)
 {
 	set_bit(KEY_GC_KEY_EXPIRED, &key_gc_flags);
-	schedule_work(&key_gc_work);
+	queue_work(system_dfl_long_wq, &key_gc_work);
 }
 
 /*
@@ -121,7 +121,7 @@ void key_gc_keytype(struct key_type *ktype)
 	set_bit(KEY_GC_REAP_KEYTYPE, &key_gc_flags);
 
 	kdebug("schedule");
-	schedule_work(&key_gc_work);
+	queue_work(system_dfl_long_wq, &key_gc_work);
 
 	kdebug("sleep");
 	wait_on_bit(&key_gc_flags, KEY_GC_REAPING_KEYTYPE,
@@ -335,7 +335,7 @@ static void key_garbage_collector(struct work_struct *work)
 	}
 
 	if (gc_state & KEY_GC_REAP_AGAIN)
-		schedule_work(&key_gc_work);
+		queue_work(system_dfl_long_wq, &key_gc_work);
 	kleave(" [end %x]", gc_state);
 	return;
 
diff --git a/security/keys/key.c b/security/keys/key.c
index c08082443418..5ffafe049c1e 100644
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -742,7 +742,7 @@ void key_put(struct key *key)
 			}
 			/* Mark key as safe for GC after key->user done. */
 			clear_bit_unlock(KEY_FLAG_USER_ALIVE, &key->flags);
-			schedule_work(&key_gc_work);
+			queue_work(system_dfl_long_wq, &key_gc_work);
 		}
 	}
 }
-- 
2.47.3

