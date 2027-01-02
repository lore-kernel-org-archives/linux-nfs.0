Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863515;
	b=vqOycwvZTouRPJqmDs9TfOCrbQ9rFCu1ny7rhrotMJYMaFjFhLOca6WDXS7AlAwr5Sr/
	 aEoUkzw/GTB/a47Wg4l/KRyrIYZ3zB75fi4bMR05kH0XGmFmVOPUQDInIu8SlxOMxHFvv
	 ytCtqRtUSIhtT4+IhCjEWUJ/eE8dlnmWzxdfEGQk7yqHtwRWRgZvq5S2aqGrS9w37LpFK
	 Rnl4wCSkmxFcF+WXgSSEaZBgRPe8+OiJeOsZX5yldArJLLC+JM8Ff/SYlGgYyHRZ3rLoV
	 sAYqRh+VEVL9C1yMbgI5eMLRUvZVUwqdAMrrdHNieZ0yZE7vCEvxDuBBIIYwnsNDCkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nparL/f1oJ+Z/wQVikhtHTd8peOiDZfQZUg58xUNQNI=;
	b=p4d5jruoRo5pmPxZUXEuB390AMFt+tIKZJG5xDZJG62o5Kc5PZUlYfDe7cAzwazFMIvt
	 RpEYpcIioiFs0V7yjXGw5lCg20PxWSZj0ZZC0DrTRarlsMdM3Xum8GV8hV42cujyTVGJX
	 espUh78tWriq4D1Bt/2/0aoID3r1nKIE/vJissiO9BZjakY8oKZkdYll61YnfOKxIPo8Z
	 1myiBuMSHNgwE6TIZqxqsqyyyE5kxM5fxj5x2tpSdxIUQ/Kj01XO4w9T5U8yY0yJC/HZw
	 DGMroiGg9wDc+qfIrI8I2lZAanASk3KcSUljhxouBVhm8G4IAx1BGEz/l+CThJgWIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aD1QNx/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0BDCB606A31F;
	Sat,  2 Jan 2027 04:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aD1QNx/9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 756F71F000CA;
	Sat,  2 Jan 2027 04:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863514;
	bh=nparL/f1oJ+Z/wQVikhtHTd8peOiDZfQZUg58xUNQNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aD1QNx/9uEbzcKVSCtmPm3Gf4k+tSS9TIALJhONcBkQrgv5UX0UGtd3tiKKKnugeV
	 MAw3BKvg353eHhzZF1o1875uD9ImIwp0Qo5SihmPix5gqfbHPtLCpq/mOXRl2TkB5Q
	 D7cxdYseFYvuWmzH+CiqNM7pQE2ElG+X3QqpuKtPzfLi+Ft3DoISkVwttmPH4Yaadb
	 7JSP4sqn+E+Zgg4wa1xKuzbnK4+vZeYFwyx0Riy/hzAFlXua0rEGRfXYJMpzCu+Xw5
	 mNir8BhXU1JG2JYc1/B8I31LdjlTTfcqBsOjnmk5v5GZO0Se2lvaOtY6GN2LrjWeeB
	 PIE1pZUjHUGcg==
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
Subject: [PATCH v11 01/15] KEYS: Refund quota for links removed by keyring_gc()
Date: Sat,  2 Jan 2027 06:18:09 +0200
Message-ID: <20270102041823.1606873-2-jarkko@kernel.org>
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

