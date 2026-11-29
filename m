Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971997;
	b=Zp4QD01TGFJCGcRwvEnxmgTV19N/xNESkXle4L4AOoK7MsKi3jcslyAoqQcKecjVaoVq
	 pQvogu9AcBSnURr4bn4r26BXDVD1aGYEkAu7xqVpSuoar0p103tlaxU/IGwu1sJyFCjD8
	 tyvufzZpTdZPpuxcKd0t3QTzeny01Dp7twvRBI+iF18VBQb/YOz1GjqLZdby9FiP+hg5B
	 BM3lNkJ/4VYbesM7lWD4RBTvEu9Ej3xmGcLmyRu9gZiyX9W1pjUa2xJi7y+43onb5Lnsn
	 aWlqZhype+cgOtJXiOfgBkenRorfXFKtEPV+xCniVImvfgaxEPoNhZJJHavmHqNCN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vAkzP+7sCObrOdVljIommXANiStWNn21R+/Ywh1qva8=;
	b=U+QgmtuFusMIw+hPDrYeT52k6Rh1cMBmTLvSPoGcMJ4Z+SbpQhY8EHRHvjA0dYYzZDh3
	 I/tSezoOkw11HpAQkWhixbWkUD4w33qiMgnLbLyDPzvcBU/uiKMLO4u9fcq+0/4bo61HZ
	 o1hG646z9hVe9tzIDWBXszo5ohw4GVsNCUpfucvIjr9XN6hgeEFiMi6R7cdPoas2ikj8R
	 vG2Far8gRQiQwutECJVH85N60JFmK9SJCBR7PEb1mrsKe0lHh2KYJ3f/lTPV2GnXGGdaF
	 Uq3T+NWvHY+8Q47iP5HQ0CLfYEV41pQ47YTKxAQr2bONcjsbKO7PlWY3jP0sxkGCiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPxpcyjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0A056606A330;
	Sun, 29 Nov 2026 17:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPxpcyjz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D95641F000C1;
	Sun, 29 Nov 2026 17:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971996;
	bh=vAkzP+7sCObrOdVljIommXANiStWNn21R+/Ywh1qva8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WPxpcyjzwfdojh7f/o9Ly/rNmUcGJCNGUJpesGUxOaPp9OvE3JqnMJMVNpNXvhDlX
	 JRKIuLpZQDk5qGmlPm165GB4kVdK5cGp8xxw7oF5vk8fX3VjWt9j0d2PEd5YdWZBN1
	 8CwkV3gpKG4/hdtXtOwCwkfKuBnZ3GhUsoimo3MGMMQ12meo58Gph84uPEYCo9aEQW
	 YCTlc+2LSqwzWfif7/0xYBgVwvYmTnfI7HUREvg3M6Md8JppFwMle5KoSa1QU0cX/U
	 ozW/sjZm0bCIEnxbb2FVRX12GTVvpfkmoOeSlfDKHVXPAHMwsrFRzWqRiRYi22uHvg
	 OiVAv6QK+5yjA==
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
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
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
Subject: [PATCH v7 11/14] platform/cznic: turris-signing-key: Flush key GC on key release
Date: Sun, 29 Nov 2026 19:05:40 +0200
Message-ID: <20261129170543.2915157-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-1-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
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

turris_signing_key_release() unlinks and puts the device's signing key
when the parent device unbinds.

Once keys pin the kernel module of their key type, flush key garbage
collection in turris_signing_key_release() so the module reference is
released synchronously before module unload. Also allocate the keyring
before registering the key type during module initialization.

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

