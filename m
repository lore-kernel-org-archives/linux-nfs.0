Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811686;
	b=d6lN+bKcIDUSzUb255F4g3tmthvoVw6M7qpzEshmMkjp5dxLvtppnFSM/x7OSyz2QVVI
	 4juAVlYrp2vHcw6VmaA1gdyTTXAEoIAouC6KfJLD5NIFmDnhjqY5DyDjdOFeGKGGMmXcs
	 flzclxwRaXIgRQ2pVObWoDOXN/M+7zpTH5CApfEsTkoNzj0Ul8SVby3Y7Ccjvui1RuZQM
	 WCtcG9fYhXY+iEXO3Y9FvZSpHRtIcS0xXRWOFHPgDET1L3RVG2b2hWFW/IrF1zMXUzMPG
	 UAlFZJvqnkwBQPwKER9hIv6Y3h894k0l3z5R4+Th+KaexvZbXABlxMqqNf7eDcxI7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	b=ORJrXnHmdmL122xo6IN+ZG2IgznQxXXSbV+7Si9q83JA/lgVU1OdxvJVLZLiF9VXBc0R
	 BOnQagfg4CQ6oRkNY7NMLQk7v8P9+jwDNwk/1I7ypDlx0MX2guFz77zXxpbzXeGPXm3bu
	 PxbnHLcq8UqbtqZt1DPOQoXclVJfJZaZGYYRmgrKkOdBwOQwfc+7yHGWtDoNZq6x6omTD
	 gwWm6sElRZuzmdxP6ENuTkzFJ9LLKodNZS9EeeS5Upb8t3il0vAIXH332CpGUMO356sQz
	 CMkKVuKckby4yrgUSujuvNYY1HHrQqDcbV+6Eip835BIqlRZzvqHJ+94hp6R3eSqCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYwYfde2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D3554606A33C;
	Mon, 21 Dec 2026 00:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYwYfde2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BBFC81F000D9;
	Mon, 21 Dec 2026 00:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811686;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYwYfde22opn2myIQks71mFeOL7bDkBMbxOIvje4nM/iKdsvrNLR3rtAfFznK0etz
	 YyGwuHMI1OBjQK7JBuyrYGdRA0SzMx+V3xgVv/LKQmtQmb349TVwaCog11PHyZOnpQ
	 a/RX+A2Z1m2IVTmHQzHV/W3GxC8tUJtvhQtOHEqahUfhDaRayV8AhMP5r7JzdjMYRf
	 u8jtCoeog/9MkJy1eF7LeOveEryR8RynAW1zhnLqHM5smHV3UFYkNkOrzbSUZWHUZQ
	 VkE/C83bsQHaaZJ57o9wdrV5lfFyipm3AwheV20VAXseE8XhfahlNKuWIOOAjG5UYu
	 hJsloFdgi2Wuw==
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
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v10 13/15] KEYS: trusted: Unregister key type on module exit in TEE backend
Date: Mon, 21 Dec 2026 02:06:55 +0200
Message-ID: <20261221000657.335245-14-jarkko@kernel.org>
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
Content-Transfer-Encoding: 8bit

trusted_key_remove() is a TEE client bus .remove() callback that runs
when the underlying TEE device unbinds, whereas key_type_trusted is
owned by trusted.ko.

Once keys pin trusted.ko and unregister_key_type() no longer reaps
extant keys via key_type_dead, unregistering key_type_trusted from
trusted_key_remove() can run while trusted keys still exist.

Keep key_type_trusted registered until trusted_tee_exit(), matching the
other trusted-key backends, while trusted_key_remove() tears down the
TEE session so subsequent TEE operations return -ENODEV. If client
driver registration fails after a device was probed, unregister the key
type in trusted_tee_init(), as trusted_tee_exit() is not called then.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tee.c | 30 +++++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index 87ea549f7f0b..21fe9ecf89d8 100644
--- a/security/keys/trusted-keys/trusted_tee.c
+++ b/security/keys/trusted-keys/trusted_tee.c
@@ -57,6 +57,7 @@ struct trusted_key_tee_private {
 };
 
 static struct trusted_key_tee_private pvt_data;
+static bool trusted_key_registered;
 /* Do not hold this mutex across key type registration or unregistration. */
 static DEFINE_MUTEX(trusted_key_tee_mutex);
 
@@ -266,10 +267,15 @@ static int trusted_key_probe(struct tee_client_device *rng_device)
 	pvt_data.dev = dev;
 	mutex_unlock(&trusted_key_tee_mutex);
 
-	ret = register_key_type(&key_type_trusted);
-	if (!ret)
-		return 0;
+	if (!trusted_key_registered) {
+		ret = register_key_type(&key_type_trusted);
+		if (ret)
+			goto err_close_session;
+		trusted_key_registered = true;
+	}
+	return 0;
 
+err_close_session:
 	mutex_lock(&trusted_key_tee_mutex);
 	tee_client_close_session(ctx, pvt_data.session_id);
 out_ctx:
@@ -284,8 +290,6 @@ static int trusted_key_probe(struct tee_client_device *rng_device)
 
 static void trusted_key_remove(struct tee_client_device *dev)
 {
-	unregister_key_type(&key_type_trusted);
-
 	mutex_lock(&trusted_key_tee_mutex);
 	tee_client_close_session(pvt_data.ctx, pvt_data.session_id);
 	tee_client_close_context(pvt_data.ctx);
@@ -312,14 +316,28 @@ static struct tee_client_driver trusted_key_driver = {
 	},
 };
 
+static void trusted_tee_unregister_key_type(void)
+{
+	if (trusted_key_registered) {
+		unregister_key_type(&key_type_trusted);
+		trusted_key_registered = false;
+	}
+}
+
 static int trusted_tee_init(void)
 {
-	return tee_client_driver_register(&trusted_key_driver);
+	int ret;
+
+	ret = tee_client_driver_register(&trusted_key_driver);
+	if (ret)
+		trusted_tee_unregister_key_type();
+	return ret;
 }
 
 static void trusted_tee_exit(void)
 {
 	tee_client_driver_unregister(&trusted_key_driver);
+	trusted_tee_unregister_key_type();
 }
 
 struct trusted_key_ops trusted_key_tee_ops = {
-- 
2.47.3

