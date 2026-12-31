Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748626;
	b=UCozvclbgyNzYIgrRm2TZx5lpCNJqA5VoEmQJ/FcOC4txq04ZucYlzNaFuUD8lvW4qft
	 JRPWMSGWUONRKdz8xVsKxUR5p9myN1d4ce+r+5GpmfW3P2gDoWDSi6pbh1xE/eaCMqE4q
	 teyzd6LvvIo4K+kYv/uwHqhe9xxbN+YyYoKKgcgScCX53bEvTmTIAuYRbISn7lzv80gSI
	 MgomfiUqN+DakwZ/1BLaFdZMYZ2Fm2TUiBQo0xKGDTiFY/G8D9kTZwG/y3qH++qmfX89n
	 aQsdeDAjjnT+RrPx9RS99hNYxraXWwIClRSs/yzmmVXGPo8WF340p9MUQGBj7CbQrYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748626;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eO4lg734ce1nSpcaw4/OYqSPt94/Le83qleAoNPxol8=;
	b=SASQJrvVLzqMOT48znX8mMx495nTAUmUcHZHDnbYtedyRXk1Bg0rDkm57ArexQJp3VoS
	 BYM5WtHTTEZD0rHmHeuk/7WaMbsq5kR36t/NRBPB2+QWl2EI7/leRYNljrlae/TG0o4rv
	 2fMZZgR1tSG/jNAh57Dypby4ifDWCBdpTizclDj4d4G4SqZ+01nF8PmBSui3SCpi3cFUl
	 zpKGiQGAISd8aJvL2JSHcQ8goH1nKKSmEeXod4EhXX0sgTBdaUZvIo5mpevjYYfSXZgN3
	 JT2ZDHPfQMoN4vUC1ZxDhCO5cABvTwQbSFAFusu/4W3WQxbla1gNIdhWt8q5Vkascnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZvT0LsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B1B606A699;
	Thu, 31 Dec 2026 20:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZvT0LsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF65A1F000D3;
	Thu, 31 Dec 2026 20:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798748625;
	bh=eO4lg734ce1nSpcaw4/OYqSPt94/Le83qleAoNPxol8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YZvT0LsU2mRoWyNeqsJSoq3EJe2QtMkQAdNuSnWA1kEGb0SLiMNjjJsgD+vixmzzC
	 YrSPcLaobJf9S/O0B8AQTvE0QNm9C/gaqeVSTqWiaNGkzb6q4IrcS+ctApTj/Z5m38
	 Vl1mZN/YZVbQabnpTTKUY9U7MCQrysRzXoh5L+VDk9IYo8LLOxSteBosVNFvTG+jRa
	 LkCJkPryHIBXf0CTXr5TY6AhHkvwaGe8RVunziHXoh8MZWkvSc0LPp4RCZZUlT/3tW
	 nTY/qroIb0HyQn0LnL9a9eBpjKO1hZsvSdjnXXh7KxNPRW7pFD8LlLFGxBFXmD684H
	 Z4uDE6g9gd08A==
Subject: Re: [PATCH v3 2/2] NFSv4: reject id_resolver keys not requested by
 the idmapper
From: netdev-bot+sashiko@kernel.org
To: titouan.ameline@gmail.com
Cc: netdev@vger.kernel.org, linux-nfs@vger.kernel.org,
 keyrings@vger.kernel.org, dhowells@redhat.com, jarkko@kernel.org,
 trondmy@kernel.org, anna@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-kernel@vger.kernel.org,
 wang840925@gmail.com, willemb@google.com, horms@kernel.org,
 jlayton@kernel.org, bcodding@hammerspace.com, stfrench@microsoft.com,
 blum@kernel.org, nibi8z@proton.me
Date: Thu, 31 Dec 2026 20:23:44 +0000
Message-ID: <179874862443.2435140.6987144357235648048@kernel.org>
In-Reply-To: <20261230194743.427843-3-titouan.ameline@gmail.com>
References: <20261230194743.427843-3-titouan.ameline@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] Double key_put() on the `.id_resolver` keyring in the error path
  of nfs_idmap_init() (fs/nfs/nfs4idmap.c).
- [Low] The commit message is not self-contained and does not state the
  impact or the full behaviour change.

--

NFSv4: reject id_resolver keys not requested by the idmapper

This commit adds a vet_description() hook to the id_resolver key type so that
keys can only be created with the idmapper's own credentials. It also moves
the setup of the cache credentials ahead of key type registration in
nfs_idmap_init(), so the hook does not see a NULL id_resolver_cache.

> The id_resolver key type has exactly the same shape as dns_resolver. No
> vet_description() and no ->request_key(), so an unprivileged task can
> create an id_resolver key with a description it chooses, and the kernel
> runs /sbin/request-key for it.
>
> This patch is more defense in depth of the same kind of patterns !
>
> Did the same as first patch about publish cache credentials before
> registering the key type so the new vet_description cant observe a
> NULL cache during module load

[Severity: Low]
This isn't a bug in the code, but could the commit message be made
self-contained and describe the full behavior change?

"Did the same as first patch" doesn't identify the related commit. Could it be
named by subject, "keys, dns: reject dns_resolver keys not requested by the
kernel"?

The message calls this "defense in depth", but it also carries Fixes: and
Reported-by: tags and describes an unprivileged task triggering
/sbin/request-key. What does that upcall give the caller for id_resolver, and
is this meant as a security fix or as optional hardening?

The message only mentions unprivileged tasks, but the check in
id_resolver_vet_description() applies to every caller:

	if (current_cred() != id_resolver_cache)
		return -EPERM;

Creating an id_resolver key with add_key(2) or request_key(2) now fails with
-EPERM for root as well, for example when testing the request-key.conf rule
with keyctl. Can the message say that all userspace creation of this key type
is now refused?

On the reordering, the same check already returns -EPERM when
id_resolver_cache is NULL. Could the message mention that the hook fails
closed in that window?

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index bc397110d977f..e8a270fc13e8d 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c

[ ... ]

> @@ -217,6 +225,11 @@ int nfs_idmap_init(void)
>  		goto failed_put_cred;
>  	}
>  
> +	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> +	cred->thread_keyring = keyring;
> +	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
> +	id_resolver_cache = cred;
> +
>  	ret = register_key_type(&key_type_id_resolver);
>  	if (ret < 0)
>  		goto failed_put_key;
> @@ -225,15 +238,12 @@ int nfs_idmap_init(void)
>  	if (ret < 0)
>  		goto failed_reg_legacy;
>  
> -	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> -	cred->thread_keyring = keyring;
> -	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
> -	id_resolver_cache = cred;
>  	return 0;
>  
>  failed_reg_legacy:
>  	unregister_key_type(&key_type_id_resolver);
>  failed_put_key:
> +	id_resolver_cache = NULL;
>  	key_put(keyring);
>  failed_put_cred:
>  	put_cred(cred);

[Severity: High]
Can this error path in nfs_idmap_init() now drop the .id_resolver keyring
reference twice?

keyring_alloc() returns the keyring with a single reference, and

	cred->thread_keyring = keyring;

now hands that reference to the cred before either register_key_type() call,
without an extra key_get().

If registering id_resolver or id_legacy fails, for example with -EEXIST
because a key type of the same name already exists, the unwind does:

nfs_idmap_init()
  failed_put_key:
    key_put(keyring)                      <- drops the only reference
  failed_put_cred:
    put_cred(cred)
      put_cred_rcu()
        key_put(cred->thread_keyring)     <- second put on the same key

Would this underflow the key refcount, or write to freed memory if the key
garbage collector has already freed the keyring by the time put_cred_rcu()
runs?

Before this patch, cred->thread_keyring was only assigned after both
registrations succeeded, so the error path did a single put.

Could the key_put(keyring) be dropped here, since put_cred(cred) now releases
the keyring, or could cred->thread_keyring be set to NULL before the
key_put()?

init_dns_resolver() in net/dns_resolver/dns_key.c has the same double put
after the companion commit "keys, dns: reject dns_resolver keys not requested
by the kernel":

	failed_put_key:
		dns_resolver_cache = NULL;
		key_put(keyring);
	failed_put_cred:
		put_cred(cred);

Does it need the same fix?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230194743.427843-2-titouan.ameline%40gmail.com
