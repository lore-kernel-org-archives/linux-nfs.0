Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863556;
	b=uvc3+njRNebQnyt3vemRmM+lucztNmsanj+9LkwyWRTdptHlBKltsZqwz/k3/JtXYHrg
	 kr9yBCYpE7eVLoFqptbK3OzzjSoHjMJZdUREtI8GgmSAZDM1GPeowWl1/YbQxUtYM2GFt
	 yjuQFlIxf5ok1BQywPEDtANz3LtMftssPyeGBgsrj55k/pEcZxOm236ksvpWZMrLOCKc5
	 D95UeITpM1MRlewErpHPMH2Y21bjfi67FntUPbf0DaYcQtvYGymwUBZshkOBhEKAo1rl5
	 fs7jvHirKA/DDoNpk6TMepOolspUgc7Zjzs2OYG1rtW2cBx58Tb75M29/0gda90PWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	b=2Gi79i5wOjY+fOSYWH0YkcI9NstqZoApIq0SFQ9jZsKF2p0KEgFp0WUWj5HR37yDHkjw
	 mCGwkhjWqgSRBUdz6Qfvd19UfuBdguNs4L/+8n7hBXvo9FWWX7r4OM5gxqxVm2ajpG581
	 2syY4tty9ooiXw59J/iSYUfJFckx9Vx0B+/p299SIgTqnsYdVNGsyeyQYsMFYevIy85gY
	 W/FIJilCNdiwlQJabEEbO70F1S6gJXV9tr/aNZDvxVP+QOIL6lzQlWWTc9ytJyR19WtMh
	 xrj31ssMNOdh508dAd+J8Elxt89dGxYTpi1SaEoqPCGboLvVxOKsXOYhcK2WQYSIxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmpLY7sL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8E245606A688;
	Sat,  2 Jan 2027 04:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmpLY7sL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 872B41F000D1;
	Sat,  2 Jan 2027 04:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863556;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZmpLY7sLxvZfETwkAzmQAkPbYJ7J7P8e/Dme47Y66rjY9QCzoK8CJNEKilkRgUeot
	 ARFmtp5aZ1BIfvstnvV+II7t5YtxVMAWz+gNC1HR/tNOWkgmIDPwtMoEH7TI5OqJVs
	 qUMAf6GxzJ/cmNz4afj9Nsv9WdBwaKMaQyOCjBZrQp6GEAdJuNQQPzruYsHqGSXZOn
	 vRqZjzplOuksqXqNIXbzhNwcb6h8nzB+1gwcIS0O2id/1cmEvCDQyZprvqHLPY9SQg
	 p6GmJfWR/V55CndT0SyvOcYjd2WunWz3hrVjBxJhbpHD2Eov7tm1RcT27LfyFBx7nz
	 3BMGxkPys1yFg==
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
Subject: [PATCH v11 12/15] platform/cznic: turris-signing-key: Flush key GC on key release
Date: Sat,  2 Jan 2027 06:18:20 +0200
Message-ID: <20270102041823.1606873-13-jarkko@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turris_signing_key_release() unlinks and puts the device's signing key
when the parent device unbinds.

Once keys pin the kernel module of their key type, flush key garbage
collection in turris_signing_key_release() so the module reference is
released synchronously before module unload. Also allocate the keyring
before registering the key type during module initialization.

The key can outlive the release if another keyring links it, and its
payload points to the unbound device. Clear the payload under key->sem
to drain signing operations, and wait for RCU readers in ->describe()
before dropping the reference.

Acked-by: Marek Behún <kabel@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/platform/cznic/turris-signing-key.c | 24 ++++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/cznic/turris-signing-key.c b/drivers/platform/cznic/turris-signing-key.c
index 3827178565e2..8803d7cc6ede 100644
--- a/drivers/platform/cznic/turris-signing-key.c
+++ b/drivers/platform/cznic/turris-signing-key.c
@@ -125,10 +125,18 @@ static struct key_type turris_signing_key_type = {
 
 static struct key *turris_signing_keyring;
 
-static void turris_signing_key_release(void *key)
+static void turris_signing_key_release(void *data)
 {
+	struct key *key = data;
+
 	key_unlink(turris_signing_keyring, key);
+	/* Drain signing operations and detach the device from surviving keys. */
+	down_write(&key->sem);
+	rcu_assign_keypointer(key, NULL);
+	up_write(&key->sem);
+	synchronize_rcu(); /* Wait for ->describe() readers. */
 	key_put(key);
+	key_gc_flush(&turris_signing_key_type);
 }
 
 int
@@ -158,10 +166,6 @@ static int turris_signing_key_init(void)
 {
 	int err;
 
-	err = register_key_type(&turris_signing_key_type);
-	if (err)
-		return err;
-
 	turris_signing_keyring = keyring_alloc(".turris-signing-keys",
 					       GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, current_cred(),
 					       (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW |
@@ -171,18 +175,22 @@ static int turris_signing_key_init(void)
 					       NULL, NULL);
 	if (IS_ERR(turris_signing_keyring)) {
 		pr_err("Cannot allocate Turris keyring\n");
-
-		unregister_key_type(&turris_signing_key_type);
-
 		return PTR_ERR(turris_signing_keyring);
 	}
 
+	err = register_key_type(&turris_signing_key_type);
+	if (err) {
+		key_put(turris_signing_keyring);
+		return err;
+	}
+
 	return 0;
 }
 module_init(turris_signing_key_init);
 
 static void turris_signing_key_exit(void)
 {
+	key_revoke(turris_signing_keyring);
 	key_put(turris_signing_keyring);
 	unregister_key_type(&turris_signing_key_type);
 }
-- 
2.47.3

