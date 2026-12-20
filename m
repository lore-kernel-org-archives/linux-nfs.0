Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797001;
	b=CzMSgtTJgauZmyyB+/Y+D+TPfnFyRz1Qv6kMAwqvjkAMy4BXqEMgXtuANlSu5gl8dten
	 H1bew5Ok4A6MpByrJs6qE7SaPPuTs13CLm6Sbsu1AZLFWQJlVUDA7beJ3o0G7W+kQaiYK
	 g1zMlqKSxzWmZ/7gfOP2ur0zTJIxzUgvbbej8Fl03VBnqt9EF6MNH5dahiEqDpkmLF7K+
	 BsmISeI4jwZ9UntDhYPkgSyXbBq3ywfwjY8A/18MzV1NaikypplZBouMqEMzrd3B+VpXU
	 JoBy0VJqG8Bm0pYCmunS3CHiSSv5tjdOJ2kyu0hn7cEVsoI5jegTlTDNVcERrk59C3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nparL/f1oJ+Z/wQVikhtHTd8peOiDZfQZUg58xUNQNI=;
	b=VepOUpe07XfdV2LnNuZvE9NnFhtjedXpJ3CtEELoxMuG3y8xy0KFnNngrom1Kwm5uo4S
	 gtF+9CepYFMJadgD66+Mm4Pl7bCWdMvwaJfRhPlThGXbtAvCaHZyiZxrbOTAWjXs7GlfH
	 ffRcx3kqlr1g/aU5OZGaqZGGES6QNwOe0B+WWyONTvS6SOiqdbBu3M2P85h635LzpXHtL
	 KwUD867Y0GmSfgrRQqgO7xzlK5QjgRY9aI4ID+eTa4chh2enaqEDkzLw0Mowo3rlxRJrh
	 x/IrCDttvhkoNsOZhYqeRSMF/loPLNU/KOmUGXRJ/C7LpDUNdRbPUC59f6VhwQLx/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPgA7h9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F3CDF606A31A;
	Sun, 20 Dec 2026 20:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPgA7h9k
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 28E051F000E4;
	Sun, 20 Dec 2026 20:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797000;
	bh=nparL/f1oJ+Z/wQVikhtHTd8peOiDZfQZUg58xUNQNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NPgA7h9kT21ROSg5JvxX7QrmrsYQulAeO5ulYQRciWBMe7ZGsxZf5x8+YfB8oTnQc
	 43luvcAtwEOyZzFtJd3MGRJ9oJYUt6ZGQIsyyAIxgMTDiYYersTcjHnkN4qkN583+X
	 G2Lj1WwrBsn940pFwZTnfr3PaXyEF15cZ31RXPuxmH9FmuPidsKUTVKDLfg58ycgXj
	 oVyd5uohtRWdR6wy0EMgsZLPLQ7GUXm6Of2vo4viiztqyUjRANi1568kk2fCKrpIil
	 YozEaxDfhUCfIA0ChZCwC9g3+8RLnOcDXIeTDJlAJDxNdMf6v28h4BBJ4+5rlwe0mV
	 f2mrdeB0aSTtQ==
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
Subject: [PATCH v9 01/15] KEYS: Refund quota for links removed by keyring_gc()
Date: Sun, 20 Dec 2026 22:02:54 +0200
Message-ID: <20261220200308.2963925-2-jarkko@kernel.org>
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

Unlike key_unlink(), keyring_gc() decrements the link count without
adjusting keyring->datalen. For example, invalidating all 50 keys in a
keyring leaves the owner charged for 200 bytes of links even after the
garbage collector empties the keyring.

Call key_payload_reserve() once after the scan to charge only for the
remaining links. Hold a reference to the keyring until then. Otherwise,
the final key_put() could refund the full quota before keyring_gc()
refunds the removed links a second time.

Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/keyring.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae4d7..ee83038d6ed4 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1651,6 +1651,8 @@ void keyring_gc(struct key *keyring, time64_t limit)
 	return;
 
 do_gc:
+	if (!refcount_inc_not_zero(&keyring->usage))
+		return;
 	down_write(&keyring->sem);
 	index = keyring_index_locked(keyring);
 	if (index) {
@@ -1667,9 +1669,11 @@ void keyring_gc(struct key *keyring, time64_t limit)
 			WRITE_ONCE(index->nr, index->nr - 1);
 			call_rcu(&link->rcu, keyring_link_free_rcu);
 		}
+		key_payload_reserve(keyring, index->nr * KEYQUOTA_LINK_BYTES);
 	}
 
 	up_write(&keyring->sem);
+	key_put(keyring);
 	kleave(" [gc]");
 }
 
-- 
2.47.3

