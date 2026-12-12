Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116444;
	b=u1wRN4j7GBEfJfaeZ4KiLdC8gQtUqtv/KrQpXrmAZE5GD+AS2oDXJGirvyu5amgGJElh
	 zhuYqxF+r0asAUE5b2PBfOtBr9hTWAXNcDPPj0Ez3ZGDfz3wAdIZEXlQvh24t8Dm1/jTn
	 l051193NB0HWCGICMC4IiaD37wP1BehYm5iVGNa3agV/40DSCmTsoIPOcJZBAYs4C7tNX
	 lvxPTODDGnc0gWAdFPlf0Xo9H38is4BIpJKfyHILuRqZ1OFedUKEqgoE4TqmDxn83vYHD
	 ns6QeOJl/lY3+L2dz9VR38hEEyXUMoeDMGQbl+3Uzis7umhdXtPriXZfYjxy9NyLOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NagZpbEVt5229I8jMisA1hTxfqIx2HvWYPwLcNB/cg8=;
	b=eG3tHnYMBFznX7BMHz5OPyHzi4Qmbb6gn/JIQVPvvccVdu+/uLnDFd2klDe+ojYUl2TO
	 IBZSENSLuCM50oixtAY7u1Xk67y880y4a8EO5h6GDGi36XW0d8MXcMYalz/zX9U2xR0Kv
	 zvgs5tb2Pe1lEgQvnHXwETk4LzB3nA9wTWiFm4Xw6MCatn3ApA/HuImVo0wqxZ9k+ui5K
	 BXj1jaRoCwdyxMC+eHsjwKsLd9gQgKGW8VeiAAl9SsQyzBrkdNgl9rII2i1mnM2hlJWe8
	 bCyfLR49/HDHPj+Gthev4sh6ikHkGP9QI84Ql9a70rX44uqjfE049JtxR8CxwpnX9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PglS30pB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B48CE606A338;
	Sat, 12 Dec 2026 23:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PglS30pB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 447741F00936;
	Sat, 12 Dec 2026 23:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116444;
	bh=NagZpbEVt5229I8jMisA1hTxfqIx2HvWYPwLcNB/cg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PglS30pBdUrvFRN/a8RBtO7RkFPSpxSE0CrSw5/XgbGOWs985BN+Iz/ePZZlUS5bC
	 qAx8EIUqRRTZW0jXwHaBbJjfQjufHEDITYu1SDb81U4aMSbbE6b7lo71Msj5nTY5Tq
	 J47ZM2O7Q0heqtZp8QO74QJruBHIsnOP4faCFXUC6a+qkvY//IqcUQ5+P9Blz6Ce37
	 UXGXEZpgB1bdjX0ev86t/pfKFWc5fkjs8eMpOntyjtsb28lRTiFvJUDBl5C2Sud6HE
	 umJj9BD1L2AHx07y+QzUeun0j5M4huQMxbJ9wYcvKKnUGpXr/KlWljx3C99EePqZf6
	 94FqrVw6lj66g==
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
Subject: [PATCH v8 11/14] platform/cznic: turris-signing-key: Flush key GC on key release
Date: Sun, 13 Dec 2026 00:56:49 +0200
Message-ID: <20261212225653.4053928-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212225653.4053928-1-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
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

Acked-by: Marek Behún <kabel@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/platform/cznic/turris-signing-key.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/cznic/turris-signing-key.c b/drivers/platform/cznic/turris-signing-key.c
index 3827178565e2..fc06a44f96f3 100644
--- a/drivers/platform/cznic/turris-signing-key.c
+++ b/drivers/platform/cznic/turris-signing-key.c
@@ -129,6 +129,7 @@ static void turris_signing_key_release(void *key)
 {
 	key_unlink(turris_signing_keyring, key);
 	key_put(key);
+	key_gc_flush(&turris_signing_key_type);
 }
 
 int
@@ -158,10 +159,6 @@ static int turris_signing_key_init(void)
 {
 	int err;
 
-	err = register_key_type(&turris_signing_key_type);
-	if (err)
-		return err;
-
 	turris_signing_keyring = keyring_alloc(".turris-signing-keys",
 					       GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, current_cred(),
 					       (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW |
@@ -171,18 +168,22 @@ static int turris_signing_key_init(void)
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

