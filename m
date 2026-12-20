Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797043;
	b=Wz2zFlxGbekZJ47LqmtY/H14X16EB5c7ifPHNibAoZj2uazEpvnmf+SBFoAgk3/hKScE
	 LzAd8wD11pafZiPRp1iLL/IRuYoEl8/ylBvlPNh+N2vAhrc3DMSHTlVXw6HBB6OGEOnxV
	 dt03PG0M+bCg+sWb/+voT3Qec00J94jn5SKocRa7Ky9OA/ki7dMMuJ0W0VZuaQeNMdPF5
	 DYj1FV71xXRb6akswVw4pogwLCNf5ZnrxMw7ZGjScUdcaZfgRj7GjTZuS6z1boZnnqy5z
	 SspIXKUFdity4xTwUxmvsTAMUNafMkvdZXTbs86XCz8yr1uk93/+zuy89J3mfarkO9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	b=vyzQhvMMx0r0bWM0eLZmzUQ7FQOZ8bTfXtJI/no2CBYTp0Lsf0yWs7kmZhrkioP+uelp
	 9jtORS4i0N0uiApRuzrDdbF3ug3mHJDiwKS8s9zB3uS7TTcxtrIjYCj6QEfjjslknsg9Y
	 h7Qd/x8J/B0xmV9etMvG4cM/lsbojqa0VfmUI7VcFiXalAV+xhNqVUqYOaQshcJa/qgDe
	 Hvjk5jrWzPZBZ2RU/vOtPxccE171LtuuCuBnRXtp7Xdw9eqkRsSRFJh5xjpiOCYguVkXo
	 5V2BIhfsPgl5hoW4Jiiu3YnbJvfIVvrkasRyalvKCuKxCvy3sCLr7ySFwInfOL7l6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtJQycC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D4A94606A33B;
	Sun, 20 Dec 2026 20:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtJQycC7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C1D591F000DB;
	Sun, 20 Dec 2026 20:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797043;
	bh=pVA1pXb6Z1/xZCzao+oKHVaRu/22ewz4e9Tb7IjhBzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dtJQycC7Kei/KH7ERYpkX7OhzRYF3fNVU1D/C5FS7Cb/hmQ0WTpiMsyxY7iigb9y2
	 Njl0sLo2AB6QxhZre/U5a1ZC3uUDRBn9K0b6GNmZJbOvXSJUEl2L7BpvOKuVEvMCys
	 QJnLhYq+BMNqvuptYdrmBLgobwzjHwMv9DD3f0jCLs+iKbEyCAUHr/ShO5JHn3jKNQ
	 /1+mFzrKQ3u9FMlej68VWyUYLO3wrWNvLcIUvCsRXjf2+uQUvhGHhTE17FJpmkKjJu
	 CzFXRFG9z2e+foecaXp3rHvsPZto4hzjsHrzHaBpA+ljXX2C9E8vkxMMMlpWXgTWJq
	 HpO3Ae4m9X0ig==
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
Subject: [PATCH v9 12/15] platform/cznic: turris-signing-key: Flush key GC on key release
Date: Sun, 20 Dec 2026 22:03:05 +0200
Message-ID: <20261220200308.2963925-13-jarkko@kernel.org>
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

