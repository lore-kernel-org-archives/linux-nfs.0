Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116440;
	b=yTTMTgWgTGtFHzchTfYnUbafvcdptmp3A4TF8tKX2Tl5moZ0Um5w96xuHoj8X3xORdbL
	 IVqdgUJY8sG2OgH/mc0kzFibaZVsFA2opSf2rtCA8L6H4/gvVFX+ix4gjPVU1iisBP7Iw
	 mhaYrEOIYXe5gEeLKlPF1EFYn+QFfCizuaQSjohB/HYt+LnbN2mFRskIxoCIN6nZogEJ0
	 rlddL0tdwj2uN2ccqN2yAfXpFqWl6unzFkXXi6IszeeP7ew7T+dO1eTgmzebDS5ubJxh8
	 qjCgymllF9SvkSpr95/2bbfcN0SpeWL41hbwJIRlshMmFOOmXlOrrldMtJCZD3IPyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NY078GDcERz5B3G0jIevfC1Pn+Ruk2BEWOvnYg+Nkpo=;
	b=ayrnpJyjnPybS1bxDXruTXgqgFx8cRvKvgtLSQ4FRIAA7Ddf8URxErJ4ASAAUWXB+3h8
	 GNojgaxFXxihwwRAOJgxMH32LFCOLBjVCJ597H0PgJPMIOOJyiiBkq93uhvKXb9LTuG5E
	 MASCRVDe4Tlgl7MRHCoyW4W2uH9S8hIB/Q5khxlsdes6Zt412nX6NXVNMlp+EQP4jEC4O
	 gQp4AyRdTr3fYuUzHzwlIBP5WhsSQeovPz++1Y/rSJ1mq/fV/2e7YhSQ8zEAbHrqKl+vr
	 oPe/B9yd3FKazHTIqKTR4HRRxNvp+GwkqdJNTX1v9PAZwcs9sjPDb7Pz4jXArim7RMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp3qEwrl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7530B606A32F;
	Sat, 12 Dec 2026 23:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp3qEwrl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BB471F01574;
	Sat, 12 Dec 2026 23:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116440;
	bh=NY078GDcERz5B3G0jIevfC1Pn+Ruk2BEWOvnYg+Nkpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fp3qEwrlRPNzvmfDKRGOWwW/g+hZLpA1rHb35By1zY/CEzKIAJsNDKSksnWNFotWc
	 5XNrru5CIb/s4urnjJYxw1qmaWdv+15YzLnAsov6Hje1l5t9VmKszBQ0dJfzH23PIf
	 3oPlh6bBwmcNaj4iDvtsuLk7Bka6yFrlJKOR3/N97MSE/pa9nsPbjod5nIfiIsvx4T
	 wPhrgfD1R+ErmGcNEqLcrDyDi/cNkMzSF4Ezb7f3K7/v/3xrJbH0mDR95SCkyPZa+z
	 0EJxJwbmtQhKVLOBoAWct1iAfuWIfl6FQvODQj70v0/tB2NVSW6SnMJL3PMRhepUNj
	 0KhygQcjwH6eg==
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
Subject: [PATCH v8 10/14] nvme-keyring: Move the PSK key type into a separate module
Date: Sun, 13 Dec 2026 00:56:48 +0200
Message-ID: <20261212225653.4053928-11-jarkko@kernel.org>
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

Once keys pin the kernel module of their key type, hosting the psk key
type in the same module as the .nvme keyring creates a circular
reference whenever a PSK key is linked into .nvme, preventing
nvme-keyring.ko from unloading.

Split nvme_tls_psk_key_type into nvme-psk-key.ko, selected by
CONFIG_NVME_KEYRING, and clear and flush the .nvme keyring on
nvme-keyring module exit.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/nvme/common/Kconfig   |  9 ++++-
 drivers/nvme/common/Makefile  |  2 +
 drivers/nvme/common/keyring.c | 68 ++++----------------------------
 drivers/nvme/common/psk_key.c | 74 +++++++++++++++++++++++++++++++++++
 include/linux/nvme-keyring.h  |  4 ++
 5 files changed, 95 insertions(+), 62 deletions(-)
 create mode 100644 drivers/nvme/common/psk_key.c

diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
index f1639db65fd3..8ac6050ee53a 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -1,8 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+config NVME_PSK_KEY
+	tristate
+	select KEYS
+
 config NVME_KEYRING
-       tristate
-       select KEYS
+	tristate
+	select KEYS
+	select NVME_PSK_KEY
 
 config NVME_AUTH
 	tristate
diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
index fd9d01a60946..a9d00212a104 100644
--- a/drivers/nvme/common/Makefile
+++ b/drivers/nvme/common/Makefile
@@ -3,9 +3,11 @@
 ccflags-y			+= -I$(src)
 
 obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
+obj-$(CONFIG_NVME_PSK_KEY)	+= nvme-psk-key.o
 obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
 
 nvme-auth-y			+= auth.o
+nvme-psk-key-y			+= psk_key.o
 nvme-keyring-y			+= keyring.o
 
 obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7..62f9a1be11de 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -4,8 +4,8 @@
  */
 
 #include <linux/module.h>
-#include <linux/seq_file.h>
 #include <linux/key-type.h>
+#include <linux/keyctl.h>
 #include <keys/user-type.h>
 #include <linux/nvme.h>
 #include <linux/nvme-tcp.h>
@@ -42,53 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
 }
 EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
 
-static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
-{
-	seq_puts(m, key->description);
-	seq_printf(m, ": %u", key->datalen);
-}
-
-static bool nvme_tls_psk_match(const struct key *key,
-			       const struct key_match_data *match_data)
-{
-	const char *match_id;
-	size_t match_len;
-
-	if (!key->description) {
-		pr_debug("%s: no key description\n", __func__);
-		return false;
-	}
-	if (!match_data->raw_data) {
-		pr_debug("%s: no match data\n", __func__);
-		return false;
-	}
-	match_id = match_data->raw_data;
-	match_len = strlen(match_id);
-	pr_debug("%s: match '%s' '%s' len %zd\n",
-		 __func__, match_id, key->description, match_len);
-	return !memcmp(key->description, match_id, match_len);
-}
-
-static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
-{
-	match_data->lookup_type = KEYRING_SEARCH_LOOKUP_ITERATE;
-	match_data->cmp = nvme_tls_psk_match;
-	return 0;
-}
-
-static struct key_type nvme_tls_psk_key_type = {
-	.name           = "psk",
-	.flags          = KEY_TYPE_NET_DOMAIN,
-	.preparse       = user_preparse,
-	.free_preparse  = user_free_preparse,
-	.match_preparse = nvme_tls_psk_match_preparse,
-	.instantiate    = generic_key_instantiate,
-	.revoke         = user_revoke,
-	.destroy        = user_destroy,
-	.describe       = nvme_tls_psk_describe,
-	.read           = user_read,
-};
-
 static struct key *nvme_tls_psk_lookup(struct key *keyring,
 		const char *hostnqn, const char *subnqn,
 		u8 hmac, u8 psk_ver, bool generated)
@@ -255,30 +208,25 @@ EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
 
 static int __init nvme_keyring_init(void)
 {
-	int err;
-
 	nvme_keyring = keyring_alloc(".nvme",
 				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
 				     current_cred(),
 				     (KEY_POS_ALL & ~KEY_POS_SETATTR) |
 				     (KEY_USR_ALL & ~KEY_USR_SETATTR),
 				     KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
-	if (IS_ERR(nvme_keyring))
-		return PTR_ERR(nvme_keyring);
-
-	err = register_key_type(&nvme_tls_psk_key_type);
-	if (err) {
-		key_put(nvme_keyring);
-		return err;
-	}
-	return 0;
+	return PTR_ERR_OR_ZERO(nvme_keyring);
 }
 
 static void __exit nvme_keyring_exit(void)
 {
-	unregister_key_type(&nvme_tls_psk_key_type);
+	int ret;
+
+	ret = keyring_clear(nvme_keyring);
 	key_revoke(nvme_keyring);
 	key_put(nvme_keyring);
+	if (ret)
+		key_gc_flush(&key_type_keyring);
+	key_gc_flush(&nvme_tls_psk_key_type);
 }
 
 MODULE_LICENSE("GPL v2");
diff --git a/drivers/nvme/common/psk_key.c b/drivers/nvme/common/psk_key.c
new file mode 100644
index 000000000000..355a53629069
--- /dev/null
+++ b/drivers/nvme/common/psk_key.c
@@ -0,0 +1,74 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
+ */
+
+#include <linux/module.h>
+#include <linux/seq_file.h>
+#include <linux/key-type.h>
+#include <keys/user-type.h>
+#include <linux/nvme-keyring.h>
+
+static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
+{
+	seq_puts(m, key->description);
+	seq_printf(m, ": %u", key->datalen);
+}
+
+static bool nvme_tls_psk_match(const struct key *key,
+			       const struct key_match_data *match_data)
+{
+	const char *match_id;
+	size_t match_len;
+
+	if (!key->description) {
+		pr_debug("%s: no key description\n", __func__);
+		return false;
+	}
+	if (!match_data->raw_data) {
+		pr_debug("%s: no match data\n", __func__);
+		return false;
+	}
+	match_id = match_data->raw_data;
+	match_len = strlen(match_id);
+	pr_debug("%s: match '%s' '%s' len %zd\n",
+		 __func__, match_id, key->description, match_len);
+	return !memcmp(key->description, match_id, match_len);
+}
+
+static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
+{
+	match_data->lookup_type = KEYRING_SEARCH_LOOKUP_ITERATE;
+	match_data->cmp = nvme_tls_psk_match;
+	return 0;
+}
+
+struct key_type nvme_tls_psk_key_type = {
+	.name           = "psk",
+	.flags          = KEY_TYPE_NET_DOMAIN,
+	.preparse       = user_preparse,
+	.free_preparse  = user_free_preparse,
+	.match_preparse = nvme_tls_psk_match_preparse,
+	.instantiate    = generic_key_instantiate,
+	.revoke         = user_revoke,
+	.destroy        = user_destroy,
+	.describe       = nvme_tls_psk_describe,
+	.read           = user_read,
+};
+EXPORT_SYMBOL_GPL(nvme_tls_psk_key_type);
+
+static int __init nvme_psk_key_init(void)
+{
+	return register_key_type(&nvme_tls_psk_key_type);
+}
+
+static void __exit nvme_psk_key_exit(void)
+{
+	unregister_key_type(&nvme_tls_psk_key_type);
+}
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
+MODULE_DESCRIPTION("NVMe TLS PSK key type");
+module_init(nvme_psk_key_init);
+module_exit(nvme_psk_key_exit);
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index ab8971afa973..803cbaaf0b6d 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -8,6 +8,10 @@
 
 #include <linux/key.h>
 
+#if IS_ENABLED(CONFIG_NVME_PSK_KEY)
+extern struct key_type nvme_tls_psk_key_type;
+#endif
+
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 
 struct key *nvme_tls_psk_refresh(struct key *keyring,
-- 
2.47.3

