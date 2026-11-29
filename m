Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971979;
	b=k2ZKHid1iFSCSOqfOQmzxeupUNVOhNBOE/3gEAyR0NdaVXtDfmLfci9oenc768QEnMIx
	 fH+5WbjtkRAsNMQRcSwBPBy+bdh/cP3ieWs8wVCOwWs27SSZH+HJl/Fjx2gjKzPQtOl1Q
	 GNkMOOVdaR5TDHMbh9j0VpouSPCkiCEv75p9t4DUhXFGduKM3BXPDfwD470Bh7Q7vVDfQ
	 oPLSafjYXmtYfBHcPxdKWQuc+RKgKhb+5LelvRrp9uZNa0gS4TX8RvaemAj3Q8DKRSK5s
	 82SSFLyErY1lx6STS+bfqcO3qDs4bDgcDaZU0ux1buE84FE6xWpVQ6aRz2scRqMvbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BV54zJZO+Q5l4lbnvoplVnRsbkkqv9C8ydkX17QOF3c=;
	b=Do0HU+4UMiR+SNIfE2XRjgaYI5R19pe1SWKKVnYf3zYUTaA7kOz5jaUwYRP13cRXYoLb
	 Z4C88H6ayglhHJyCWlRnq9Ayfu7sacrVNdvh4XQBSew8WImMnWoDuueBwbkBQywgh/1Am
	 wK4uiCSv8k2llRv8xvD4mXCF1v5xGzGDKaduYdSGCOwciSddzPWXORkMLxI36cf3IrzEU
	 2vAppdGvJBpaIPV0NTBVk5aS6igHWAa+aY7c/+ns7tGZb5fwptpNrWiz1vgPvRjmmasVh
	 Lwo4q2tAazv6LbsGAR5TL7S36+OH/xp/HmBmCUuZzBTZ4tUCG3H+EjdY4noHRD/OwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HR6R/dIj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C8BFD606A32F;
	Sun, 29 Nov 2026 17:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR6R/dIj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A980B1F00939;
	Sun, 29 Nov 2026 17:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971979;
	bh=BV54zJZO+Q5l4lbnvoplVnRsbkkqv9C8ydkX17QOF3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR6R/dIj2iR2mz5yQF3yGHruR+RTa4UgUyjrZiTx0BmvKpB03FumZymRXzhezEbUE
	 JYDR+0TI0TCuw8AR5sGbU/63BSGE0iUEiQ8VQ+wiBO8Yi25DFYo3kxWcSPHBiPOHTx
	 vb5xVdwDfUnrJ9VLxh1p+yrC18y75mNFRY7+22NJfSL2Z1V3FbXhCZ3QOJWX60i3RQ
	 mIpckSx3GEerdQLWwfb1dUMf6jsIf8m4qlNltqrXPPM78Ue++y5HJq9n3QB2RWpqtm
	 gt2ljUwd6kplIspb7vccDhJDZrYtHXFWa1zeQG7YvVsw0MpioHmMOYPhzsNRzu5D4Y
	 tsjnChC5ylIiQ==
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
Subject: [PATCH v7 07/14] s390/cert_store: Start tracking subsystem keys
Date: Sun, 29 Nov 2026 19:05:36 +0200
Message-ID: <20261129170543.2915157-8-jarkko@kernel.org>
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

cert_store falls back to unregistering and re-registering
key_type_cert_store_key to purge keys when keyring invalidation fails.
Once unregister_key_type() stops reaping live keys via key_type_dead,
that fallback can no longer clear extant certificates.

Register key_type_cert_store_key once during init before creating sysfs
attributes, and track subsystem-created keys explicitly so that the
refresh operation unlinks and invalidates previous entries directly.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/s390/kernel/cert_store.c | 175 ++++++++++++++--------------------
 1 file changed, 69 insertions(+), 106 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 6e518ff38322..45220bcc9cdc 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -17,6 +17,7 @@
 #include <linux/key.h>
 #include <linux/keyctl.h>
 #include <linux/kobject.h>
+#include <linux/list.h>
 #include <linux/module.h>
 #include <linux/rwsem.h>
 #include <linux/seq_file.h>
@@ -317,6 +318,18 @@ static int check_certificate_valid(const struct vce *vce)
 	return check_certificate_hash(vce);
 }
 
+struct cert_store_key {
+	struct list_head list;
+	struct key *key;
+};
+
+static DEFINE_MUTEX(cs_refresh_lock);
+/* Owned references, protected by cs_refresh_lock. */
+static LIST_HEAD(cs_keys);
+static struct key *active_cs_keyring;
+static struct key *cs_keyring_parent;
+
+/* Return an owned reference to the user session keyring. */
 static struct key *get_user_session_keyring(void)
 {
 	key_ref_t us_keyring_ref;
@@ -326,139 +339,76 @@ static struct key *get_user_session_keyring(void)
 	if (IS_ERR(us_keyring_ref)) {
 		pr_dbf_msg("Couldn't get user session keyring: %ld",
 			   PTR_ERR(us_keyring_ref));
-		return ERR_PTR(-ENOKEY);
+		return ERR_CAST(us_keyring_ref);
 	}
 	return key_ref_to_ptr(us_keyring_ref);
 }
 
-/* Invalidate all keys from cert_store keyring. */
-static int invalidate_keyring_keys(struct key *keyring)
-{
-	unsigned long num_keys, key_index;
-	long keyring_payload_len, rc;
-	key_serial_t *key_array;
-	struct key *current_key;
-
-	scoped_guard(rwsem_read, &keyring->sem) {
-		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
-		if (keyring_payload_len <= 0)
-			return keyring_payload_len;
-
-		num_keys = keyring_payload_len / sizeof(key_serial_t);
-		key_array = kzalloc_objs(key_serial_t, num_keys);
-		if (!key_array)
-			return -ENOMEM;
-
-		rc = key_type_keyring.read(keyring, (char *)key_array, keyring_payload_len);
-	}
-
-	if (rc != keyring_payload_len) {
-		pr_dbf_msg("Couldn't read keyring payload");
-		rc = rc < 0 ? rc : -EINVAL;
-		goto out;
-	}
-
-	rc = 0;
-	for (key_index = 0; key_index < num_keys; key_index++) {
-		current_key = key_lookup(key_array[key_index]);
-		if (IS_ERR(current_key))
-			continue;
-		pr_dbf_msg("Invalidating key %08x", current_key->serial);
-
-		rc = key_unlink(keyring, current_key);
-		if (rc)
-			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
-		key_invalidate(current_key);
-		key_put(current_key);
-		if (rc)
-			break;
-	}
-out:
-	kfree(key_array);
-	return rc;
-}
-
-static struct key *find_cs_keyring(void)
-{
-	struct key *us_keyring;
-	key_ref_t cs_keyring_ref;
-
-	us_keyring = get_user_session_keyring();
-	if (!IS_ERR(us_keyring)) {
-		cs_keyring_ref = keyring_search(make_key_ref(us_keyring, true),
-						&key_type_keyring,
-						CERT_STORE_KEYRING_NAME,
-						false);
-		key_put(us_keyring);
-		if (!IS_ERR(cs_keyring_ref))
-			return key_ref_to_ptr(cs_keyring_ref);
-	}
-	return NULL;
-}
-
 static void cleanup_cs_keys(void)
 {
-	struct key *cs_keyring, *us_keyring;
+	struct cert_store_key *entry, *tmp;
+	int rc;
 
-	cs_keyring = find_cs_keyring();
-	if (!cs_keyring)
+	if (!active_cs_keyring)
 		return;
 
-	pr_dbf_msg("Found cert_store keyring. Purging...");
-	/*
-	 * Remove cert_store_key_type in case invalidation
-	 * of old cert_store keys failed (= severe error).
-	 */
-	if (invalidate_keyring_keys(cs_keyring))
-		unregister_key_type(&key_type_cert_store_key);
-
-	keyring_clear(cs_keyring);
-	key_invalidate(cs_keyring);
-	us_keyring = get_user_session_keyring();
-	if (!IS_ERR(us_keyring)) {
-		key_unlink(us_keyring, cs_keyring);
-		key_put(us_keyring);
+	/* Invalidate even certificates unlinked or linked into other keyrings. */
+	list_for_each_entry_safe(entry, tmp, &cs_keys, list) {
+		key_invalidate(entry->key);
+		key_put(entry->key);
+		list_del(&entry->list);
+		kfree(entry);
 	}
-	key_put(cs_keyring);
+
+	rc = keyring_clear(active_cs_keyring);
+	if (rc)
+		pr_dbf_msg("Couldn't clear cert_store keyring: %d", rc);
+	key_invalidate(active_cs_keyring);
+	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
+	if (rc)
+		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
+	key_put(active_cs_keyring);
+	key_put(cs_keyring_parent);
+	active_cs_keyring = NULL;
+	cs_keyring_parent = NULL;
 }
 
+/* Return a borrowed reference; cleanup_cs_keys() owns the keyring. */
 static struct key *create_cs_keyring(void)
 {
 	struct key_restriction *restriction;
-	struct key *cs_keyring, *us_keyring;
+	struct key *cs_keyring, *parent;
 
 	/* Cleanup previous cs_keyring and all associated keys if any. */
 	cleanup_cs_keys();
-	us_keyring = get_user_session_keyring();
-	if (IS_ERR(us_keyring))
-		return NULL;
+	parent = get_user_session_keyring();
+	if (IS_ERR(parent))
+		return parent;
+
 	restriction = kzalloc_obj(*restriction);
 	if (!restriction) {
-		key_put(us_keyring);
-		return NULL;
+		key_put(parent);
+		return ERR_PTR(-ENOMEM);
 	}
 	/* Reject all links, the kernel bypasses the restriction. */
 	restriction->check = restrict_link_reject;
+
 	cs_keyring = keyring_alloc(CERT_STORE_KEYRING_NAME, GLOBAL_ROOT_UID,
 				   GLOBAL_ROOT_GID, current_cred(),
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
-				   restriction, us_keyring);
-	key_put(us_keyring);
+				   restriction, parent);
 	if (IS_ERR(cs_keyring)) {
 		kfree(restriction);
 		pr_dbf_msg("Can't allocate cert_store keyring");
-		return NULL;
+		key_put(parent);
+		return cs_keyring;
 	}
 
+	active_cs_keyring = cs_keyring;
+	cs_keyring_parent = parent;
 	pr_dbf_msg("Successfully allocated cert_store keyring: %08x", cs_keyring->serial);
 
-	/*
-	 * In case a previous clean-up ran into an
-	 * error and unregistered key type.
-	 */
-	register_key_type(&key_type_cert_store_key);
-
 	return cs_keyring;
 }
 
@@ -496,6 +446,7 @@ static char *get_key_description(struct vcssb *vcssb, const struct vce *vce)
 static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
 			       struct key *keyring)
 {
+	struct cert_store_key *entry;
 	key_ref_t newkey;
 	char *desc;
 	int rc;
@@ -504,6 +455,13 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
 	if (!desc)
 		return -ENOMEM;
 
+	/* Reserve cleanup tracking before the key can be linked elsewhere. */
+	entry = kmalloc_obj(*entry);
+	if (!entry) {
+		rc = -ENOMEM;
+		goto out;
+	}
+
 	newkey = key_create_or_update(
 		make_key_ref(keyring, true), CERT_STORE_KEY_TYPE_NAME,
 		desc, (u8 *)vce + vce->vce_hdr.vc_offset,
@@ -515,10 +473,12 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
 	if (rc) {
 		pr_dbf_msg("Couldn't create a key from Certificate Entry (%d)", rc);
 		rc = -ENOKEY;
+		kfree(entry);
 		goto out;
 	}
 
-	key_ref_put(newkey);
+	entry->key = key_ref_to_ptr(newkey);
+	list_add_tail(&entry->list, &cs_keys);
 out:
 	kfree(desc);
 	return rc;
@@ -738,13 +698,13 @@ static int fill_cs_keyring(void)
 	if (rc)
 		goto cleanup_keys;
 
-	rc = -ENOMEM;
 	cs_keyring = create_cs_keyring();
-	if (!cs_keyring)
+	if (IS_ERR(cs_keyring)) {
+		rc = PTR_ERR(cs_keyring);
 		goto cleanup_keys;
+	}
 
 	rc = add_certificates_to_keyring(vcssb, cs_keyring);
-	key_put(cs_keyring);
 	if (rc)
 		goto cleanup_keys;
 
@@ -757,7 +717,6 @@ static int fill_cs_keyring(void)
 	return rc;
 }
 
-static DEFINE_MUTEX(cs_refresh_lock);
 static int cs_status_val = -1;
 
 static ssize_t cs_status_show(struct kobject *kobj,
@@ -829,14 +788,18 @@ static int __init cert_store_init(void)
 	if (!cert_store_kobj)
 		goto cleanup_dbf;
 
-	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
+	rc = register_key_type(&key_type_cert_store_key);
 	if (rc)
 		goto cleanup_kobj;
 
-	register_key_type(&key_type_cert_store_key);
+	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
+	if (rc)
+		goto cleanup_key_type;
 
 	return rc;
 
+cleanup_key_type:
+	unregister_key_type(&key_type_cert_store_key);
 cleanup_kobj:
 	kobject_put(cert_store_kobj);
 cleanup_dbf:
-- 
2.47.3

