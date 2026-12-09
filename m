Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824329;
	b=lqYop88jBqz+8KBL2yQGIDAVHhFNLLn9QU1BwlPFdf+je5sTuoiAeVjq28B4ePIS2spJ
	 EnBaFwZsdWy42S/WtvEOf4+kt7wCdTWqBO+91V0d/peVdLAqNk4mwrtgmKOIj0ODkft63
	 8gcjyaf5EjSxZ4GyDzmlQuuO0P8SVmbb1y1xlPsqYiwcDQ83fBnTlpjFqlwXNjsqGmuHH
	 WDRNUJwyOL6eMzy7KedEPmywy3zyyWtQTW9vx6XP9qGAKqjVbV6NYRjn61TeOuJfseBRU
	 RZkOJGzC51BpVtanPY5jbKRkeguZcWsacm1UMc41vDa/4fQDB+XY0uy7JevYKp8+PrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iO5EBXYP4uIBaBonYuD/s6klc+EnGqG1cazzOJ4aQZw=;
	b=HodBJfPZ1vhVnCmNsFvjmctkiN6CYU36uuozhmlZgsGw78VuLcIWgEsx/qUDRba8+kCX
	 IMEILGxwHpUdNjIcePzq+AxX+NaJJFwdOzNb2WNmsPQgVIcelgL15+vl8SWAS7Vdl071F
	 ajJOf55A/shOjeqTJQKyc4XHTBO07Ecpox+n9Iqq35ZW87Mbk5bWoDcQcoi49LTZZtTIu
	 9clckhVpqSTbwXwd41cHhXFwQCF4R5Ux2pF5DV2dROpuQtc2AOcz6VHch2GgY45Y+u4K8
	 wqwvfKaY/E1Kt954/iCCRLbZvjcD1TF8ryZZtLY9rs3ONiKW9cV4V+CxiGELDvniCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ibm.com;
	spf=pass smtp.mailfrom=ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=srkLtaHW;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37338606A685;
	Wed,  9 Dec 2026 13:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37338606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=srkLtaHW
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AURMN3495482;
	Wed, 9 Dec 2026 13:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=iO5EBXYP4uIBaBonYuD/s6klc+EnGq
	G1cazzOJ4aQZw=; b=srkLtaHWBXAihalK5bc2Cp6KREEUkl79l+y4lTEyob/iOE
	wYBECFAGpG60f4eCWPbh8zMWPxPpSLjUcAY4kcjzLUyttGu4QdwOm6gEyc47DvnM
	lfpktPlnbLYrwTFIh1FfljEG6F1H7omOhiXW6Y8COe87xwMu99q6jxqMjj+f+byB
	moe62ps7Z61jLMy4ro/iB90L8Mb1VYSfY7+89Rn7qOZ2lOsD6QQ/yu3lc8ju0oQ3
	2+wEyf/9DztO0Ap+zr9tnoL0AvEKPFWnZw5AN1+yqDaluiBuT6p9lfK6mYlvz6vJ
	1G8F0WpXTSyVMwgSbi8GZYFUHwkAXu8VB3tKwBGw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ufvy6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:51:16 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYEo2656542;
	Wed, 9 Dec 2026 13:51:16 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69je7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 13:51:16 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9DpFHR6750820
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 13:51:15 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 02B4158061;
	Wed,  9 Dec 2026 13:51:15 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E49FB5805D;
	Wed,  9 Dec 2026 13:51:08 +0000 (GMT)
Received: from li-dbbab3cc-2907-11b2-a85c-cb9388124549.ibm.com (unknown [9.68.15.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed,  9 Dec 2026 13:51:08 +0000 (GMT)
Date: Wed, 9 Dec 2026 14:51:08 +0100
From: Anastasia Eskova <anastasia.eskova@ibm.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-afs@lists.infradead.org,
        linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-nfs@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
        samba-technical@lists.samba.org,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Anna Schumaker <anna@kernel.org>, Bharath SM <bharathsm@microsoft.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        David Howells <dhowells@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Carstens <hca@linux.ibm.com>,
        Jakub Kicinski <kuba@kernel.org>,
        James Bottomley <James.Bottomley@hansenpartnership.com>,
        James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
        Marc Dionne <marc.dionne@auristor.com>,
        Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
        Mimi Zohar <zohar@linux.ibm.com>, Namjae Jeon <linkinjeon@kernel.org>,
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
Message-ID: <axlczEYHsSEQlmcG@li-dbbab3cc-2907-11b2-a85c-cb9388124549.ibm.com>
References: <20261129170543.2915157-1-jarkko@kernel.org>
 <20261129170543.2915157-8-jarkko@kernel.org>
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
In-Reply-To: <20261129170543.2915157-8-jarkko@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX9TuSvipSAY1X
 abhxN4fEkTK4PPgUhzBulyLc2UuZV56+iWRKxNjI4hOLfBoq3UdSbRTimybUtg6KR5sXkVFNkWA
 qnGy46wO5jEA+UMdoCBzyIoAou/8ErDfvswAZJAftOPXm5TQDZ4LdEm+qqf1f3r+RGOUi+GBBV+
 m5Ghwa7lWkemgor791Bs0Ra5tXrN6gn8lJkKrGMXJ8Sm+LTXrXp9RjP/lJ+QEAlGnslMjRk/aZj
 3K+2qn3NcYih10nKojCzAfVVyNG2kbvm+s6MzsYeHI4W35dfkIJN1E6m/4N8ARv5j0vA051Zmn8
 sQZAYKteFOm876ZKJ8bgouSvKoB/cx2oxPgzmdQ1W0a417ZFYKl2Uk5FPvk4rajN+Sk3OFGPT9u
 08dvW0zEeRsRDe4nP9/JLesLXTw/767sxfkPn9u+Yllt5aYTpMrEyHE/6zOwL5z7U5Ii+UOPvL0
 g1zPm1s3EquJmqk4RhQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b195cd5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=sKV58ubnAJe3nvWcS5YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: iE27kHBwDK9OFrlGznKrzfssOwN75SAO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX75FM2RylNBd0
 l5ch8Pr8/t5cD/bIyvbDJclsW1I/Ukav9Q9/n1eIgFE/uVdgEnbeB96Qq774FevPptPkCnBkNl+
 mqDCxICkp55pDEoYQQvEYvI1yg1GJC4=
X-Proofpoint-ORIG-GUID: FkrdSSqEjaPx1JkuOAhxNQ2SA2asZMGc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

On Sun, Nov 29, 2026 at 07:05:36PM +0200, Jarkko Sakkinen wrote:
> cert_store falls back to unregistering and re-registering
> key_type_cert_store_key to purge keys when keyring invalidation fails.
> Once unregister_key_type() stops reaping live keys via key_type_dead,
> that fallback can no longer clear extant certificates.
> 
> Register key_type_cert_store_key once during init before creating sysfs
> attributes, and track subsystem-created keys explicitly so that the
> refresh operation unlinks and invalidates previous entries directly.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> ---
>  arch/s390/kernel/cert_store.c | 175 ++++++++++++++--------------------
>  1 file changed, 69 insertions(+), 106 deletions(-)
> 
> diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
> index 6e518ff38322..45220bcc9cdc 100644
> --- a/arch/s390/kernel/cert_store.c
> +++ b/arch/s390/kernel/cert_store.c
> @@ -17,6 +17,7 @@
>  #include <linux/key.h>
>  #include <linux/keyctl.h>
>  #include <linux/kobject.h>
> +#include <linux/list.h>
>  #include <linux/module.h>
>  #include <linux/rwsem.h>
>  #include <linux/seq_file.h>
> @@ -317,6 +318,18 @@ static int check_certificate_valid(const struct vce *vce)
>  	return check_certificate_hash(vce);
>  }
>  
> +struct cert_store_key {
> +	struct list_head list;
> +	struct key *key;
> +};
> +
> +static DEFINE_MUTEX(cs_refresh_lock);
> +/* Owned references, protected by cs_refresh_lock. */
> +static LIST_HEAD(cs_keys);
> +static struct key *active_cs_keyring;
> +static struct key *cs_keyring_parent;
> +
> +/* Return an owned reference to the user session keyring. */
>  static struct key *get_user_session_keyring(void)
>  {
>  	key_ref_t us_keyring_ref;
> @@ -326,139 +339,76 @@ static struct key *get_user_session_keyring(void)
>  	if (IS_ERR(us_keyring_ref)) {
>  		pr_dbf_msg("Couldn't get user session keyring: %ld",
>  			   PTR_ERR(us_keyring_ref));
> -		return ERR_PTR(-ENOKEY);
> +		return ERR_CAST(us_keyring_ref);
>  	}
>  	return key_ref_to_ptr(us_keyring_ref);
>  }
>  
> -/* Invalidate all keys from cert_store keyring. */
> -static int invalidate_keyring_keys(struct key *keyring)
> -{
> -	unsigned long num_keys, key_index;
> -	long keyring_payload_len, rc;
> -	key_serial_t *key_array;
> -	struct key *current_key;
> -
> -	scoped_guard(rwsem_read, &keyring->sem) {
> -		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
> -		if (keyring_payload_len <= 0)
> -			return keyring_payload_len;
> -
> -		num_keys = keyring_payload_len / sizeof(key_serial_t);
> -		key_array = kzalloc_objs(key_serial_t, num_keys);
> -		if (!key_array)
> -			return -ENOMEM;
> -
> -		rc = key_type_keyring.read(keyring, (char *)key_array, keyring_payload_len);
> -	}
> -
> -	if (rc != keyring_payload_len) {
> -		pr_dbf_msg("Couldn't read keyring payload");
> -		rc = rc < 0 ? rc : -EINVAL;
> -		goto out;
> -	}
> -
> -	rc = 0;
> -	for (key_index = 0; key_index < num_keys; key_index++) {
> -		current_key = key_lookup(key_array[key_index]);
> -		if (IS_ERR(current_key))
> -			continue;
> -		pr_dbf_msg("Invalidating key %08x", current_key->serial);
> -
> -		rc = key_unlink(keyring, current_key);
> -		if (rc)
> -			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
> -		key_invalidate(current_key);
> -		key_put(current_key);
> -		if (rc)
> -			break;
> -	}
> -out:
> -	kfree(key_array);
> -	return rc;
> -}
> -
> -static struct key *find_cs_keyring(void)
> -{
> -	struct key *us_keyring;
> -	key_ref_t cs_keyring_ref;
> -
> -	us_keyring = get_user_session_keyring();
> -	if (!IS_ERR(us_keyring)) {
> -		cs_keyring_ref = keyring_search(make_key_ref(us_keyring, true),
> -						&key_type_keyring,
> -						CERT_STORE_KEYRING_NAME,
> -						false);
> -		key_put(us_keyring);
> -		if (!IS_ERR(cs_keyring_ref))
> -			return key_ref_to_ptr(cs_keyring_ref);
> -	}
> -	return NULL;
> -}
> -
>  static void cleanup_cs_keys(void)
>  {
> -	struct key *cs_keyring, *us_keyring;
> +	struct cert_store_key *entry, *tmp;
> +	int rc;
>  
> -	cs_keyring = find_cs_keyring();
> -	if (!cs_keyring)
> +	if (!active_cs_keyring)
>  		return;
>  
> -	pr_dbf_msg("Found cert_store keyring. Purging...");
> -	/*
> -	 * Remove cert_store_key_type in case invalidation
> -	 * of old cert_store keys failed (= severe error).
> -	 */
> -	if (invalidate_keyring_keys(cs_keyring))
> -		unregister_key_type(&key_type_cert_store_key);
> -
> -	keyring_clear(cs_keyring);
> -	key_invalidate(cs_keyring);
> -	us_keyring = get_user_session_keyring();
> -	if (!IS_ERR(us_keyring)) {
> -		key_unlink(us_keyring, cs_keyring);
> -		key_put(us_keyring);
> +	/* Invalidate even certificates unlinked or linked into other keyrings. */
> +	list_for_each_entry_safe(entry, tmp, &cs_keys, list) {
> +		key_invalidate(entry->key);
> +		key_put(entry->key);
> +		list_del(&entry->list);
> +		kfree(entry);
>  	}
> -	key_put(cs_keyring);
> +
> +	rc = keyring_clear(active_cs_keyring);
> +	if (rc)
> +		pr_dbf_msg("Couldn't clear cert_store keyring: %d", rc);
> +	key_invalidate(active_cs_keyring);
> +	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
> +	if (rc)
> +		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
> +	key_put(active_cs_keyring);
> +	key_put(cs_keyring_parent);
> +	active_cs_keyring = NULL;
> +	cs_keyring_parent = NULL;
>  }
>  
> +/* Return a borrowed reference; cleanup_cs_keys() owns the keyring. */
>  static struct key *create_cs_keyring(void)
>  {
>  	struct key_restriction *restriction;
> -	struct key *cs_keyring, *us_keyring;
> +	struct key *cs_keyring, *parent;
>  
>  	/* Cleanup previous cs_keyring and all associated keys if any. */
>  	cleanup_cs_keys();
> -	us_keyring = get_user_session_keyring();
> -	if (IS_ERR(us_keyring))
> -		return NULL;
> +	parent = get_user_session_keyring();
> +	if (IS_ERR(parent))
> +		return parent;
> +
>  	restriction = kzalloc_obj(*restriction);
>  	if (!restriction) {
> -		key_put(us_keyring);
> -		return NULL;
> +		key_put(parent);
> +		return ERR_PTR(-ENOMEM);
>  	}
>  	/* Reject all links, the kernel bypasses the restriction. */
>  	restriction->check = restrict_link_reject;
> +
>  	cs_keyring = keyring_alloc(CERT_STORE_KEYRING_NAME, GLOBAL_ROOT_UID,
>  				   GLOBAL_ROOT_GID, current_cred(),
>  				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
>  				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
> -				   restriction, us_keyring);
> -	key_put(us_keyring);
> +				   restriction, parent);
>  	if (IS_ERR(cs_keyring)) {
>  		kfree(restriction);
>  		pr_dbf_msg("Can't allocate cert_store keyring");
> -		return NULL;
> +		key_put(parent);
> +		return cs_keyring;
>  	}
>  
> +	active_cs_keyring = cs_keyring;
> +	cs_keyring_parent = parent;
>  	pr_dbf_msg("Successfully allocated cert_store keyring: %08x", cs_keyring->serial);
>  
> -	/*
> -	 * In case a previous clean-up ran into an
> -	 * error and unregistered key type.
> -	 */
> -	register_key_type(&key_type_cert_store_key);
> -
>  	return cs_keyring;
>  }
>  
> @@ -496,6 +446,7 @@ static char *get_key_description(struct vcssb *vcssb, const struct vce *vce)
>  static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
>  			       struct key *keyring)
>  {
> +	struct cert_store_key *entry;
>  	key_ref_t newkey;
>  	char *desc;
>  	int rc;
> @@ -504,6 +455,13 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
>  	if (!desc)
>  		return -ENOMEM;
>  
> +	/* Reserve cleanup tracking before the key can be linked elsewhere. */
> +	entry = kmalloc_obj(*entry);
> +	if (!entry) {
> +		rc = -ENOMEM;
> +		goto out;
> +	}
> +
>  	newkey = key_create_or_update(
>  		make_key_ref(keyring, true), CERT_STORE_KEY_TYPE_NAME,
>  		desc, (u8 *)vce + vce->vce_hdr.vc_offset,
> @@ -515,10 +473,12 @@ static int create_key_from_vce(struct vcssb *vcssb, struct vce *vce,
>  	if (rc) {
>  		pr_dbf_msg("Couldn't create a key from Certificate Entry (%d)", rc);
>  		rc = -ENOKEY;
> +		kfree(entry);
>  		goto out;
>  	}
>  
> -	key_ref_put(newkey);
> +	entry->key = key_ref_to_ptr(newkey);
> +	list_add_tail(&entry->list, &cs_keys);
>  out:
>  	kfree(desc);
>  	return rc;
> @@ -738,13 +698,13 @@ static int fill_cs_keyring(void)
>  	if (rc)
>  		goto cleanup_keys;
>  
> -	rc = -ENOMEM;
>  	cs_keyring = create_cs_keyring();
> -	if (!cs_keyring)
> +	if (IS_ERR(cs_keyring)) {
> +		rc = PTR_ERR(cs_keyring);
>  		goto cleanup_keys;
> +	}
>  
>  	rc = add_certificates_to_keyring(vcssb, cs_keyring);
> -	key_put(cs_keyring);
>  	if (rc)
>  		goto cleanup_keys;
>  
> @@ -757,7 +717,6 @@ static int fill_cs_keyring(void)
>  	return rc;
>  }
>  
> -static DEFINE_MUTEX(cs_refresh_lock);
>  static int cs_status_val = -1;
>  
>  static ssize_t cs_status_show(struct kobject *kobj,
> @@ -829,14 +788,18 @@ static int __init cert_store_init(void)
>  	if (!cert_store_kobj)
>  		goto cleanup_dbf;
>  
> -	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
> +	rc = register_key_type(&key_type_cert_store_key);
>  	if (rc)
>  		goto cleanup_kobj;
>  
> -	register_key_type(&key_type_cert_store_key);
> +	rc = sysfs_create_files(cert_store_kobj, cert_store_attrs);
> +	if (rc)
> +		goto cleanup_key_type;
>  
>  	return rc;
>  
> +cleanup_key_type:
> +	unregister_key_type(&key_type_cert_store_key);
>  cleanup_kobj:
>  	kobject_put(cert_store_kobj);
>  cleanup_dbf:
> -- 
> 2.47.3
>

Hi Jarkko,

I tested this patch series (specifically patch 07/14) on an s390x system
running Fedora 44 with a Linux 7.4-rc4 kernel built from the keyring_gc
branch (commit 977007b8a422).

Overall, the cert_store rework works as expected:
- Keyring and certificate creation, reading DER payload, and permissions
  all function properly.
- Userspace cannot inject keys into cert_store (rejects with -EACCES
  without possession, -EPERM with possession).
- Refreshing via /sys/firmware/cert_store/refresh properly invalidates
  and replaces old certificates, even if they were linked into another
  session keyring.

During stress testing (multiple consecutive refreshes), I noticed two
related issues:

1. Occasional -ENOENT on keyring unlink in cert_store
---------------------------------------------------
In cleanup_cs_keys(), active_cs_keyring is invalidated before calling
key_unlink() from cs_keyring_parent:

	key_invalidate(active_cs_keyring);
	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
	if (rc)
		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);

key_invalidate() wakes the key garbage collector asynchronously. If the
GC runs before key_unlink(), it unlinks the invalidated keyring from the
parent first. key_unlink() then returns -ENOENT, triggering the debug log:
"Couldn't unlink cert_store keyring: -2".

In a test of 30 refreshes (1s apart), this occurred in ~2 out of 30
refreshes (and more frequently when refreshes were run back-to-back).

Suggested change for cert_store.c:
Unlink from the parent before invalidating, and treat -ENOENT as non-fatal:

--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -363,10 +363,16 @@ static void cleanup_cs_keys(void)
 	rc = keyring_clear(active_cs_keyring);
 	if (rc)
 		pr_dbf_msg("Couldn't clear cert_store keyring: %d", rc);
-	key_invalidate(active_cs_keyring);
+	/*
+	 * Unlink before invalidating so the key GC does not race to drop
+	 * the parent link first.
+	 */
 	rc = key_unlink(cs_keyring_parent, active_cs_keyring);
-	if (rc)
+	if (rc && rc != -ENOENT)
 		pr_dbf_msg("Couldn't unlink cert_store keyring: %d", rc);
+	/* Invalidate in case the keyring was linked elsewhere. */
+	key_invalidate(active_cs_keyring);
 	key_put(active_cs_keyring);
 	key_put(cs_keyring_parent);
 	active_cs_keyring = NULL;


2. Link quota leak in generic keyring GC (security/keys/keyring.c)
------------------------------------------------------------------
While investigating issue #1, I noticed that every refresh where the
GC race occurred (logging -ENOENT), the byte quota (qnbytes in
/proc/key-users) for UID 0 grew by 4 bytes (KEYQUOTA_LINK_BYTES).

Root cause:
When a key is linked into a keyring, KEYQUOTA_LINK_BYTES is charged to
the keyring via key_payload_reserve() in __key_link_begin().
Explicit unlinking (__key_unlink()), keyring_clear(), and
keyring_revoke() refund this quota.
However, when keyring_gc() drops dead/invalidated links via
assoc_array_gc(), it does not adjust keyring->datalen or refund the
link quota. As a result, long-lived keyrings (such as the user session
keyring) permanently leak quota for GC'd links until the parent keyring
itself is destroyed.

Suggested change for security/keys/keyring.c:
Compare the leaf count before and after assoc_array_gc() while holding
keyring->sem and refund the difference:

--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1765,6 +1765,7 @@ static int keyring_gc_select_iterator(void *object, void *iterator_data)
  */
 void keyring_gc(struct key *keyring, time64_t limit)
 {
+	unsigned long nr_before;
 	int result;

 	kenter("%x{%s}", keyring->serial, keyring->description ?: "");
@@ -1787,8 +1788,17 @@ void keyring_gc(struct key *keyring, time64_t limit)

 do_gc:
 	down_write(&keyring->sem);
-	assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
-		       keyring_gc_select_iterator, &limit);
+	nr_before = keyring->keys.nr_leaves_on_tree;
+	result = assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
+				keyring_gc_select_iterator, &limit);
+	/*
+	 * Refund the quota charged for the links that were dropped.
+	 * The array is left unchanged if GC failed.
+	 */
+	if (!result && keyring->keys.nr_leaves_on_tree < nr_before)
+		key_payload_reserve(keyring, keyring->datalen -
+				    (nr_before - keyring->keys.nr_leaves_on_tree) *
+				    KEYQUOTA_LINK_BYTES);
 	up_write(&keyring->sem);
 	kleave(" [gc]");
 }

---

Verification:
Testing with both changes applied across 30 single refreshes and a loop of
50 back-to-back refreshes showed zero quota leaks (qnbytes remained flat)
and zero -ENOENT unlink errors in the s390dbf log.

Thanks,
Anastasia
