Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116448;
	b=L83s4oU49u1uF/QvBNV7YkHATmjt494xv5O3JbZpMexiPC9Dn0BciAnX8UHkICFXVW6g
	 wY7V/RxCM8A6RypGpxc9QDGV0mNXrCBc8HEvCRZaUtVyo1D6Mks31I7u++L0M3byDCp1L
	 Hx2evG+bm8Qq3tOw3rChdrsMKWL2Bv+8i5OZoXa8XYC2tkgHb3F2Vg0zJjCHPpoqUt2R2
	 +4nu7PRAMCE9K003mb5RsfNB5tDvf7vHeccj64HwDa/jv4GdvXdvdOhMnDzJOLN+krIzo
	 yvnBc8Wo9P4x464ffEx3mSRYknqCx0jHXT5WXmNqAECULkhOdfaxxHCvKsYD1HvzdSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lk64juXN0HoCLqIHjiFlMfzZjUqdrfZXIED0yZqdsss=;
	b=xJL10qTyE2u3PixmGGIXr0YHnreHmodtg1LtvJGdcgSyMKBghWoaZdY+lB9eJf6cNrv9
	 jYWvhG/yrCrClUHuNAf5woftdhzxGFavDDz2Jx0YDfVNUjyW1gFxA59yssHtp/70CcmUG
	 q33Gz3sHP1jrN7o+1OtxSEpxrYOhcAArbBnXQcdH4ZbD6bHXNamEnxwcUbIz3ZoaB83fZ
	 PHPoLx7pLBLvTmeP+6M4nrymquAEBv/lFGB9aTazTyT9v0Nz1cll+9y4rjylLkF2K6N/X
	 svpl5i5Q2fgqjBohG8cyXjHPykMSSB737L84WpmIyh+l+Vmadfn8QqUFQb+FtiaMmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEPmHSAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 37C68606A31A;
	Sat, 12 Dec 2026 23:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEPmHSAz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 25D1E1F01565;
	Sat, 12 Dec 2026 23:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116447;
	bh=lk64juXN0HoCLqIHjiFlMfzZjUqdrfZXIED0yZqdsss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IEPmHSAzJkTVzJdH76tITjZdiRNwwZUEh0YkqaWjH7InAiELwWR2DlzjniHCf41uV
	 IlfZEdDWRAXNiKljyr52XQlK+2VdLCRMyOA38mMdToI5LqlJScq2QUWrNyu14cMlIT
	 dq4GtkkLadONRBGW3tu9cow8kks810oKo4KPZj9pKvbrgGA9lxCdD0rHFY1Ebj8rV8
	 iDtJ8mTXSUn76g0ZHbKPJL3YCbiGROkhJ64KrfAELOXFPPAxo+Ux68pzODYeOpdSOV
	 TkZLqYbXFyuXVsN2HCe4TGRM2/KHLF8dHaAGYJJolTZK/ow8dZjYrkh+Wkhsnudr5m
	 HkF9o7S/LYHRg==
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
Subject: [PATCH v8 12/14] KEYS: trusted: Unregister key type on module exit in TEE backend
Date: Sun, 13 Dec 2026 00:56:50 +0200
Message-ID: <20261212225653.4053928-13-jarkko@kernel.org>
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
Content-Transfer-Encoding: 8bit

trusted_key_remove() is a TEE client bus .remove() callback that runs
when the underlying TEE device unbinds, whereas key_type_trusted is
owned by trusted.ko.

Once keys pin trusted.ko and unregister_key_type() no longer reaps
extant keys via key_type_dead, unregistering key_type_trusted from
trusted_key_remove() can run while trusted keys still exist.

Keep key_type_trusted registered until trusted_tee_exit(), matching the
other trusted-key backends, while trusted_key_remove() tears down the
TEE session so subsequent TEE operations return -ENODEV.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tee.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index 87ea549f7f0b..4b67f504a54b 100644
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
@@ -320,6 +324,8 @@ static int trusted_tee_init(void)
 static void trusted_tee_exit(void)
 {
 	tee_client_driver_unregister(&trusted_key_driver);
+	if (trusted_key_registered)
+		unregister_key_type(&key_type_trusted);
 }
 
 struct trusted_key_ops trusted_key_tee_ops = {
-- 
2.47.3

