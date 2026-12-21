Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811683;
	b=c9QGTlT2rXWhSSxldtqRTOI0aLKbSbl5muB/Qy0RNU8uvHlmckFUnjODYluWDBXI6VnY
	 RemcUM0jwd2uwUyMLYvEv5zATrXQ0ebRmzXknh4CMYNKx20LynS9Br9Y6Pm5XfIuT7Arp
	 i4sSfhOL4YgEEynLgqhg09/6oCEkux38JOJ2wzZAmRGm0MU4tS2DHdW2tc2RGQBDpK/FJ
	 5Adw55YYlTP9OI/05skBbQp6hCZZU4vpVRKWiJKrdyaY0j83mvLNO1a24VqavZ6GzxdKO
	 EdQV2V9B//8xjvLBigEvB94gtsiro6CsMFFjGTMzt1Mb4gKIAbSI5aQc/VE5KqUPrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	b=td25jcTllHmyQ55s0Xg2Gf2rR4JzcWiZ/2wXajKhD4oa5WF07zcHs9RmyZQEcusn6/nu
	 D7v5ubo1vk5oiyUOlBZGEavKBIF7vzOEPmiOfxQ0V/sqHfGDy2M9Xgecv9W/1r1Q7l0VX
	 0+DZt/ctyhmkfjbDxOMFiuxk/2R5yRW0nYbnLujWBd+JKjaTpXkMpIqm4Vy5lYSsODsdC
	 OO5vpKKp7+U5dsSp5DNsDDnBnnd0CRukYk4oz4Hi2J6NrTx1LF8H3iCDb629/12QdoNNO
	 5EznpsFYdpq+EjFxgp28qZz6wdbD6fKbYEh7wV2vOS0Erupf9oR+RFNrZJEBP6TjK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqfJ0+Qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 06733606A68B;
	Mon, 21 Dec 2026 00:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqfJ0+Qm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E48091F000E4;
	Mon, 21 Dec 2026 00:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811682;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqfJ0+QmYON9BipsCfZ6gOhvrtiLi06dqrwToZmScXKRVSo/yJ4d5s7hxkRvmzBaI
	 F6KJ3cx50+IPQhhXZC0MaThzu4mlLfx6a9ivokUe93fXlFqCi2S1CUYfLYIe2nMhgE
	 GPX9dqwHcSj7zZNZWUfjVbxUVhs0W/8Z29/n8k8FhW+ns9zuM5D2uVDi8psbaQbNkE
	 fGnK7sOIZoSwgK0HvSdci50A/Y4bND82RseCIwBXs/EnOgfYiZyvekYtkdF+yMlVGM
	 D7BO/7SBTKrWiWOdoJ0ZwlQYuqPe14ZpxkqV+RCAMH0c5sgqaW/wdXFNywSb6HF1DC
	 yw8Jn5h4VVdLw==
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
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>
Subject: [PATCH v10 12/15] platform/cznic: turris-signing-key: Flush key GC on key release
Date: Mon, 21 Dec 2026 02:06:54 +0200
Message-ID: <20261221000657.335245-13-jarkko@kernel.org>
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

