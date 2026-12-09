Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824847;
	b=ilPDrBCMVM/Y9iHMbsAiMlEoRL9eJLauJIqSPsOB5Ffp5MkMTqxiuQUFv54qBo5+zuRW
	 NHuRaP3IEkJc9RuSN2x0mjpYuivIAK6I7uWtK2/jVShOK+ohZ5ecGc5lQiMtZGgcBTRNN
	 uxSTZvAPIBWkfzIAiFQJ74GbFKTfZeZTDsc1ZNFWozk+JQk5VKiQWug65D2fk8PsVVJlc
	 w27jOWHQCIxUZYYgbQK07Raayc3FZr3Ne7tbuO25TSycxlvkNlxnW9PaFPnrhLR4Bre8C
	 kk39KLfcmo6m4T+TJVG4T/CUk0sMcUJPEZhG47ObxmOUlzISy8yojIBRZcU3o420MvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824847;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A8xQWuNvE0oco3wAl/f1+cGtbfaKzqYpfpBiOdZJQIE=;
	b=UxVeruGOI2LcIEZomnC8VYCZiBEMBvb2HiVoxy4S9iSvNjRWwK5AyQLRoe+jR4Y3NFbI
	 Zd6wSruuhjEzFuUYqT6ZkBz2ToVv8XAZE99Z0iUe9gK93AbhDiohpPl7S9C6UIabIRj17
	 AQXhIVCvPjciinlXZA2/f9sun0phgtMrvYlp568b5T6b1eDcO4gCEWMPV4ZtBFUFDmx6b
	 /8AgUN7s9W8kQ24LejEZVpDDAIUU3XzOITJy/6xxXACiyeVlsb2FvevbI+yYOK86t/tgs
	 7j5/lblP5uKgt4/lRiUrklN8ImUmdAfxGviR17u15Z33rkvFbU/edpIfCECrvr+53rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnQChnW+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7F5C8606A31D;
	Wed,  9 Dec 2026 14:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnQChnW+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E91E1F0092B;
	Wed,  9 Dec 2026 14:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824847;
	bh=A8xQWuNvE0oco3wAl/f1+cGtbfaKzqYpfpBiOdZJQIE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LnQChnW+czHBdcPzvWUfCxFwKH28BXncrsy/7InsrVgzKdTJZTwAlwxiOiHmvcobw
	 BRtHNsXI8zr/gEsJiNqXwUQdntOIxB+yXWX/kng1FZmz4nLK5M1Bd/g1iYCwP0SMCP
	 YFKeLQ4EjDuwbmF1Cik03BaxzmENvganRAMVZL7dtleHYfw1fRPmbTaq4VULej6T/4
	 Q++QJb/VjhusYxtC406If49e6WWWzMk/G4wWND+lK0GiRXWxBaNCUpjKD5tgyNQnPc
	 aQFaoIlUPAIRQp3HtoVHvoNGtaNPsayGTdBs0cLwuzYB44mEy1N6qhgE+Ih9hN/S+H
	 63R0+D9hPFqVg==
Date: Wed, 9 Dec 2026 16:00:43 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Anastasia Eskova <anastasia.eskova@ibm.com>
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org, linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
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
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>, Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v7 07/14] s390/cert_store: Start tracking subsystem keys
Message-ID: <axlfC0HoGrMgN_lR@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <20261129170543.2915157-8-jarkko@kernel.org>
 <axlczEYHsSEQlmcG@li-dbbab3cc-2907-11b2-a85c-cb9388124549.ibm.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlczEYHsSEQlmcG@li-dbbab3cc-2907-11b2-a85c-cb9388124549.ibm.com>

On Wed, Dec 09, 2026 at 02:51:08PM +0100, Anastasia Eskova wrote:
> On Sun, Nov 29, 2026 at 07:05:36PM +0200, Jarkko Sakkinen wrote:
> > cert_store falls back to unregistering and re-registering
> > key_type_cert_store_key to purge keys when keyring invalidation fails.
> > Once unregister_key_type() stops reaping live keys via key_type_dead,
> > that fallback can no longer clear extant certificates.
> > 
> > Register key_type_cert_store_key once during init before creating sysfs
> > attributes, and track subsystem-created keys explicitly so that the
> > refresh operation unlinks and invalidates previous entries directly.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > ---
> >  arch/s390/kernel/cert_store.c | 175 ++++++++++++++--------------------
> >  1 file changed, 69 insertions(+), 106 deletions(-)
> > 
> > diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
> > index 6e518ff38322..45220bcc9cdc 100644
> > --- a/arch/s390/kernel/cert_store.c
> > +++ b/arch/s390/kernel/cert_store.c
> > @@ -17,6 +17,7 @@
> >  #include <linux/key.h>
> >  #include <linux/keyctl.h>
> >  #include <linux/kobject.h>
> > +#include <linux/list.h>
> >  #include <linux/module.h>
> >  #include <linux/rwsem.h>
> >  #include <linux/seq_file.h>
> > @@ -317,6 +318,18 @@ static int check_certificate_valid(const struct vce *vce)
> >  	return check_certificate_hash(vce);
> >  }
> >  
> > +struct cert_store_key {
> > +	struct list_head list;
> > +	struct key *key;
> > +};
> > +
> > +static DEFINE_MUTEX(cs_refresh_lock);
> > +/* Owned references, protected by cs_refresh_lock. */
> > +static LIST_HEAD(cs_keys);
> > +static struct key *active_cs_keyring;
> > +static struct key *cs_keyring_parent;
> > +
> > +/* Return an owned reference to the user session keyring. */
> >  static struct key *get_user_session_keyring(void)
> >  {
> >  	key_ref_t us_keyring_ref;
> > @@ -326,139 +339,76 @@ static struct key *get_user_session_keyring(void)
> >  	if (IS_ERR(us_keyring_ref)) {
> >  		pr_dbf_msg("Couldn't get user session keyring: %ld",
> >  			   PTR_ERR(us_keyring_ref));
> > -		return ERR_PTR(-ENOKEY);
> > +		return ERR_CAST(us_keyring_ref);
> >  	}
> >  	return key_ref_to_ptr(us_keyring_ref);
> >  }
> >  
> > -/* Invalidate all keys from cert_store keyring. */
> > -static int invalidate_keyring_keys(struct key *keyring)
> > -{
> > -	unsigned long num_keys, key_index;
> > -	long keyring_payload_len, rc;
> > -	key_serial_t *key_array;
> > -	struct key *current_key;
> > -
> > -	scoped_guard(rwsem_read, &keyring->sem) {
> > -		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
> > -		if (keyring_payload_len <= 0)
> > -			return keyring_payload_len;
> > -
> > -		num_keys = keyring_payload_len / sizeof(key_serial_t);
> > -		key_array = kzalloc_objs(key_serial_t, num_keys);
> > -		if (!key_array)
> > -			return -ENOMEM;
> > -
> > -		rc = key_type_keyring.read(keyring, (char *)key_array, keyring_payload_len);
> > -	}
> > -
> > -	if (rc != keyring_payload_len) {
> > -		pr_dbf_msg("Couldn't read keyring payload");
> > -		rc = rc < 0 ? rc : -EINVAL;
> > -		goto out;
> > -	}
> > -
> > -	rc = 0;
> > -	for (key_index = 0; key_index < num_keys; key_index++) {
> > -		current_key = key_lookup(key_array[key_index]);
> > -		if (IS_ERR(current_key))
> > -			continue;
> > -		pr_dbf_msg("Invalidating key %08x", current_key->serial);
> > -
> > -		rc = key_unlink(keyring, current_key);
> > -		if (rc)
> > -			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
> > -		key_invalidate(current_key);
> > -		key_put(current_key);
> > -		if (rc)
> > -			break;
> > -	}
> > -out:
> > -	kfree(key_array);
> > -	return rc;
> > -}
> > -
> > -static struct key *find_cs_keyring(void)
> > -{
> > -	struct key *us_keyring;
> > -	key_ref_t cs_keyring_ref;
> > -
> > -	us_keyring = get_user_session_keyring();
> > -	if (!IS_ERR(us_keyring)) {
> > -		cs_keyring_ref = keyring_search(make_key_ref(us_keyring, true),
> > -						&key_type_keyring,
> > -						CERT_STORE_KEYRING_NAME,
> > -						false);
> > -		key_put(us_keyring);
> > -		if (!IS_ERR(cs_keyring_ref))
> > -			return key_ref_to_ptr(cs_keyring_ref);
> > -	}
> > -	return NULL;
> > -}
> > -
> >  static void cleanup_cs_keys(void)
> >  {
> > -	struct key *cs_keyring, *us_keyring;
> > +	struct cert_store_key *entry, *tmp;
> > +	int rc;
> >  
> > -	cs_keyring = find_cs_keyring();
> > -	if (!cs_keyring)
> > +	if (!active_cs_keyring)
> >  		return;
> >  
> > -	pr_dbf_msg("Found cert_store keyring. Purging...");
> > -	/*
> > -	 * Remove cert_store_key_type in case invalidation
> > -	 * of old cert_store keys failed (= severe error).
> > -	 */
> > -	if (invalidate_keyring_keys(cs_keyring))
> > -		unregister_key_type(&key_type_cert_store_key);
> > -
> > -	keyring_clear(cs_keyring);
> > -	key_invalidate(cs_keyring);
> > -	us_keyring = get_user_session_keyring();
> > -	if (!IS_ERR(us_keyring)) {
> > -		key_unlink(us_keyring, cs_keyring);
> > -		key_put(us_keyring);
> > +	/* Invalidate even certificates unlinked or linked into other keyrings. */
> > +	list_for_each_entry_safe(entry, tmp, &cs_keys, list) {
> > +		key_invalidate(entry->key);
> > +		key_put(entry->key);
> > +		list_del(&entry->list);
> > +		kfree(entry);
> >  	}
> > -	key_put(cs_keyring);
> > +
> > +	rc = keyring_clear(active_cs_keyring);
> > +	if (rc)
> > +		pr_dbf_msg("Couldn't clear cert_store keyring: %d", rc);
> > +	key_invalidate(active_cs_keyring);
> > +	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
> > +	if (rc)
> > +		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
> > +	key_put(active_cs_keyring);
> > +	key_put(cs_keyring_parent);
> > +	active_cs_keyring = NULL;
> > +	cs_keyring_parent = NULL;
> >  }
> >  
> > +/* Return a borrowed reference; cleanup_cs_keys() owns the keyring. */
> >  static struct key *create_cs_keyring(void)
> >  {
> >  	struct key_restriction *restriction;
> > -	struct key *cs_keyring, *us_keyring;
> > +	struct key *cs_keyring, *parent;
> >  
> >  	/* Cleanup previous cs_keyring and all associated keys if any. */
> >  	cleanup_cs_keys();
> > -	us_keyring = get_user_session_keyring();
> > -	if (IS_ERR(us_keyring))
> > -		return NULL;
> > +	parent = get_user_session_keyring();
> > +	if (IS_ERR(parent))
> > +		return parent;
> > +
> >  	restriction = kzalloc_obj(*restriction);
> >  	if (!restriction) {
> > -		key_put(us_keyring);
> > -		return NULL;
> > +		key_put(parent);
> > +		return ERR_PTR(-ENOMEM);
> >  	}
> >  	/* Reject all links, the kernel bypasses the restriction. */
> >  	restriction->check = restrict_link_reject;
> > +
> >  	cs_keyring = keyring_alloc(CERT_STORE_KEYRING_NAME, GLOBAL_ROOT_UID,
> >  				   GLOBAL_ROOT_GID, current_cred(),
> >  				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
> >  				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
> > -				   restriction, us_keyring);
> > -	key_put(us_keyring);
> > +				   restriction, parent);
> >  	if (IS_ERR(cs_keyring)) {
> >  		kfree(restriction);
> >  		pr_dbf_msg("Can't allocate cert_store keyring");
> > -		return NULL;
> > +		key_put(parent);
> > +		return cs_keyring;
> >  	}
> >  
> > +	active_cs_keyring = cs_keyring;
> > +	cs_keyring_parent = parent;
> >  	pr_dbf_msg("Successfully allocated cert_store keyring: %08x", cs_keyring->serial);
> >  
> > -	/*
> > -	 * In case a previous clean-up ran into an
> > -	 * error and unregistered key type.
> > -	 */
> > -	register_key_type(&key_type_cert_store_key);
> > -
> >  	return cs_keyring;
> >  }
> >  
> > @@ -496,6 +446,7 @@ static char *get_key_description(struct vcssb *vcssb, const struct vce *vce)
> >  static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
> >  			       struct key *keyring)
> >  {
> > +	struct cert_store_key *entry;
> >  	key_ref_t newkey;
> >  	char *desc;
> >  	int rc;
> > @@ -504,6 +455,13 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
> >  	if (!desc)
> >  		return -ENOMEM;
> >  
> > +	/* Reserve cleanup tracking before the key can be linked elsewhere. */
> > +	entry = kmalloc_obj(*entry);
> > +	if (!entry) {
> > +		rc = -ENOMEM;
> > +		goto out;
> > +	}
> > +
> >  	newkey = key_create_or_update(
> >  		make_key_ref(keyring, true), CERT_STORE_KEY_TYPE_NAME,
> >  		desc, (u8 *)vce + vce->vce_hdr.vc_offset,
> > @@ -515,10 +473,12 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
> >  	if (rc) {
> >  		pr_dbf_msg("Couldn't create a key from Certificate Entry (%d)", rc);
> >  		rc = -ENOKEY;
> > +		kfree(entry);
> >  		goto out;
> >  	}
> >  
> > -	key_ref_put(newkey);
> > +	entry->key = key_ref_to_ptr(newkey);
> > +	list_add_tail(&entry->list, &cs_keys);
> >  out:
> >  	kfree(desc);
> >  	return rc;
> > @@ -738,13 +698,13 @@ static int fill_cs_keyring(void)
> >  	if (rc)
> >  		goto cleanup_keys;
> >  
> > -	rc = -ENOMEM;
> >  	cs_keyring = create_cs_keyring();
> > -	if (!cs_keyring)
> > +	if (IS_ERR(cs_keyring)) {
> > +		rc = PTR_ERR(cs_keyring);
> >  		goto cleanup_keys;
> > +	}
> >  
> >  	rc = add_certificates_to_keyring(vcssb, cs_keyring);
> > -	key_put(cs_keyring);
> >  	if (rc)
> >  		goto cleanup_keys;
> >  
> > @@ -757,7 +717,6 @@ static int fill_cs_keyring(void)
> >  	return rc;
> >  }
> >  
> > -static DEFINE_MUTEX(cs_refresh_lock);
> >  static int cs_status_val = -1;
> >  
> >  static ssize_t cs_status_show(struct kobject *kobj,
> > @@ -829,14 +788,18 @@ static int __init cert_store_init(void)
> >  	if (!cert_store_kobj)
> >  		goto cleanup_dbf;
> >  
> > -	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
> > +	rc = register_key_type(&key_type_cert_store_key);
> >  	if (rc)
> >  		goto cleanup_kobj;
> >  
> > -	register_key_type(&key_type_cert_store_key);
> > +	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
> > +	if (rc)
> > +		goto cleanup_key_type;
> >  
> >  	return rc;
> >  
> > +cleanup_key_type:
> > +	unregister_key_type(&key_type_cert_store_key);
> >  cleanup_kobj:
> >  	kobject_put(cert_store_kobj);
> >  cleanup_dbf:
> > -- 
> > 2.47.3
> >
> 
> Hi Jarkko,
> 
> I tested this patch series (specifically patch 07/14) on an s390x system
> running Fedora 44 with a Linux 7.4-rc4 kernel built from the keyring_gc
> branch (commit 977007b8a422).
> 
> Overall, the cert_store rework works as expected:
> - Keyring and certificate creation, reading DER payload, and permissions
>   all function properly.
> - Userspace cannot inject keys into cert_store (rejects with -EACCES
>   without possession, -EPERM with possession).
> - Refreshing via /sys/firmware/cert_store/refresh properly invalidates
>   and replaces old certificates, even if they were linked into another
>   session keyring.
> 
> During stress testing (multiple consecutive refreshes), I noticed two
> related issues:
> 
> 1. Occasional -ENOENT on keyring unlink in cert_store
> ---------------------------------------------------
> In cleanup_cs_keys(), active_cs_keyring is invalidated before calling
> key_unlink() from cs_keyring_parent:
> 
> 	key_invalidate(active_cs_keyring);
> 	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
> 	if (rc)
> 		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
> 
> key_invalidate() wakes the key garbage collector asynchronously. If the
> GC runs before key_unlink(), it unlinks the invalidated keyring from the
> parent first. key_unlink() then returns -ENOENT, triggering the debug log:
> "Couldn't unlink cert_store keyring: -2".
> 
> In a test of 30 refreshes (1s apart), this occurred in ~2 out of 30
> refreshes (and more frequently when refreshes were run back-to-back).
> 
> Suggested change for cert_store.c:
> Unlink from the parent before invalidating, and treat -ENOENT as non-fatal:
> 
> --- a/arch/s390/kernel/cert_store.c
> +++ b/arch/s390/kernel/cert_store.c
> @@ -363,10 +363,16 @@ static void cleanup_cs_keys(void)
>  	rc = keyring_clear(active_cs_keyring);
>  	if (rc)
>  		pr_dbf_msg("Couldn't clear cert_store keyring: %d", rc);
> -	key_invalidate(active_cs_keyring);
> +	/*
> +	 * Unlink before invalidating so the key GC does not race to drop
> +	 * the parent link first.
> +	 */
>  	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
> -	if (rc)
> +	if (rc && rc != -ENOENT)
>  		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
> +	/* Invalidate in case the keyring was linked elsewhere. */
> +	key_invalidate(active_cs_keyring);
>  	key_put(active_cs_keyring);
>  	key_put(cs_keyring_parent);
>  	active_cs_keyring = NULL;
> 
> 
> 2. Link quota leak in generic keyring GC (security/keys/keyring.c)
> ------------------------------------------------------------------
> While investigating issue #1, I noticed that every refresh where the
> GC race occurred (logging -ENOENT), the byte quota (qnbytes in
> /proc/key-users) for UID 0 grew by 4 bytes (KEYQUOTA_LINK_BYTES).
> 
> Root cause:
> When a key is linked into a keyring, KEYQUOTA_LINK_BYTES is charged to
> the keyring via key_payload_reserve() in __key_link_begin().
> Explicit unlinking (__key_unlink()), keyring_clear(), and
> keyring_revoke() refund this quota.
> However, when keyring_gc() drops dead/invalidated links via
> assoc_array_gc(), it does not adjust keyring->datalen or refund the
> link quota. As a result, long-lived keyrings (such as the user session
> keyring) permanently leak quota for GC'd links until the parent keyring
> itself is destroyed.
> 
> Suggested change for security/keys/keyring.c:
> Compare the leaf count before and after assoc_array_gc() while holding
> keyring->sem and refund the difference:
> 
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -1765,6 +1765,7 @@ static int keyring_gc_select_iterator(void *object, void *iterator_data)
>   */
>  void keyring_gc(struct key *keyring, time64_t limit)
>  {
> +	unsigned long nr_before;
>  	int result;
> 
>  	kenter("%x{%s}", keyring->serial, keyring->description ?: "");
> @@ -1787,8 +1788,17 @@ void keyring_gc(struct key *keyring, time64_t limit)
> 
>  do_gc:
>  	down_write(&keyring->sem);
> -	assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
> -		       keyring_gc_select_iterator, &limit);
> +	nr_before = keyring->keys.nr_leaves_on_tree;
> +	result = assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
> +				keyring_gc_select_iterator, &limit);
> +	/*
> +	 * Refund the quota charged for the links that were dropped.
> +	 * The array is left unchanged if GC failed.
> +	 */
> +	if (!result && keyring->keys.nr_leaves_on_tree < nr_before)
> +		key_payload_reserve(keyring, keyring->datalen -
> +				    (nr_before - keyring->keys.nr_leaves_on_tree) *
> +				    KEYQUOTA_LINK_BYTES);
>  	up_write(&keyring->sem);
>  	kleave(" [gc]");
>  }
> 
> ---
> 
> Verification:
> Testing with both changes applied across 30 single refreshes and a loop of
> 50 back-to-back refreshes showed zero quota leaks (qnbytes remained flat)
> and zero -ENOENT unlink errors in the s390dbf log.
> 
> Thanks,
> Anastasia

Hey, I appreciate these comments a lot thank you! I will go through them
with time later (likely post-holidays, this is earliest v7.6 material).

Getting feedback for this patch was especially important because this is
also furthest of my comfort zone, thank you.

Br, Jarkko
