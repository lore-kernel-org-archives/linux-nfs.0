Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797047;
	b=SwDUy5sHJ3S8GlRASSrqhakgrEmZYRtL4KHOokwKGkZ2pQPAgV3PT4h4qdK09UNbityz
	 pB+JK9qZikh4V/4ekReXKTusLFJZKEszFIw6GC51dsyAlqAh+gR4LcxJgccfumX3jn9el
	 nE29Afk4hd/XE6HYaYQEMtu/FYXZ+LjC95B7Jtb3KT5FoI1lo0eW2omTaubn68iqcwks2
	 //V+minIt4f9bF15g+WrwuNo89NrwIExFJ94+XjeM+DwKstzkzC0eMnm2uM2k8ceZ8ZyP
	 q+e6BxJo2XtRNAcnoEcFvxW3HC4bTbMt2kBnTqNAgv2dvVtHWoCjFsHqoaOdRGk3qXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	b=aP7bifFVHT1paWKZ35ClxKJ+xWG8lVCtr0Wv/8+JZJf9s41rtWVdMZMvPiRSQFLYzzWU
	 Zt6YATK64Xzp5fPKekB1DIDhf8rK7H6IgQT7wYp14i61+/4WnYFxSAarw4Q1M3lcb7DzR
	 JocyXAsh2Ysg69bxFYUY4bx8IYUf5aJyxqX1nM28B889pRKUW2gVpJRsIYhGsD2lA2xAy
	 qvkNXjW14Ya8ZNPvxD1vsnX2ELua0VCoPOVlIR/MZ9wmjko0PmimDnGmnrLtICj/5HQJS
	 gAO69W/Zx0g9J8qn4qyUY4c1mmVo50AGNmwh4tj3Brc3BaZzKZXattSAyMxBU5ceW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46ATkwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AC4FA606A698;
	Sun, 20 Dec 2026 20:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46ATkwk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A6EE21F000E7;
	Sun, 20 Dec 2026 20:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797047;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V46ATkwk9aqmrqb6XZLFskN+6RtHdHwYTcVQXYpr2S5wwB4p0CJFDbdNcKfehfzHj
	 z12QnEjskGiuWgkXu3lV/xsGzs30um8BgmloheSWDf99hpDzFIsdsxXXDOQDdWxoCV
	 7CRvjmsWL4dHu9gv/0k9hY0iHd8SlCQ2s5vBBVFRkIruqzWY36sK71i3q+kwNk7HB+
	 ueDqIEeYqA/PaQeXwygFRFkf+5+TOlMT+LBrTIru16qUZUG9EhVBzWg/7mqK2/8nmW
	 kGdiPgYLN1FsA83o7RpVUfFB9wGcnssboaeFaQXGcMXbRn3laN93mZMpIQ8xdKD2Zg
	 2aZZtmf8OYkhg==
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
Subject: [PATCH v9 13/15] KEYS: trusted: Unregister key type on module exit in TEE backend
Date: Sun, 20 Dec 2026 22:03:06 +0200
Message-ID: <20261220200308.2963925-14-jarkko@kernel.org>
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

