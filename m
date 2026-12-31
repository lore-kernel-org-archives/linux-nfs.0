Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748624;
	b=4ON+Tnvb/vpEROADJ1hUYgS1Fjrl5/aQVUDn8cxH4xtngP9tGrHzC278YgsDaq8FNWJs
	 GM2DG1BMEOLNQgvpx458x65vE04yg49wVcANYL7mS6G/ztCNY2ijSQlfINng6rXRQFOhr
	 DcJmLhSJWwLrO8kQcP0j3OgENv2+TFUtZApGiWnZl+45rODeMurLB4clOj6u/uokniSYK
	 Z6wxRBPC7GDzfHEVvHriJV68WBdlIWV7vz+eLuEI0KdlzdaFKQJ6uIuQ/zFTfnXY/bngD
	 cOUGPDd5ZI21wVtVFG8CMuZmRlWvoGIgXpzGVE/lB6hLmcSkyHuVP2+/RFvyjfDeGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748624;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QTeEGQscQHZqv3HzcSqsOjyctSuyzkwB6fWIhagJUhk=;
	b=KL5MYnRcC0esJInBmYEB/wZI5bckBS5aAyFqAO2kdJz4CpGyrddDhYOQpu2/yJHyh7DF
	 O+3iMNz9/woXz4lbdk7hSXqs2mmjgAbHjgjWK9ND8K9ca69B4vNUGK/As7G5iYSLzkaOP
	 KQRv0CKJAhsGvbArrZOkRJhy90WIljdEHRuhJVlx6DX+ZO+RMSZuaSb9KtWjJiVh3VBM3
	 bEcsgzZUB4cShv4S9aZKaQiQm+JzlKtATLkMEzvRvPw6vIhEcl39BuISA53cVvUchEAQr
	 /68+cmQHDdFm+TqSw/e2Ck0yb+zOYjnqXZYQS33fw/HsremT+/SMUlq+ixfZAfFca6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nxWuxoz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67727606A685;
	Thu, 31 Dec 2026 20:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxWuxoz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1401F000C4;
	Thu, 31 Dec 2026 20:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798748624;
	bh=QTeEGQscQHZqv3HzcSqsOjyctSuyzkwB6fWIhagJUhk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nxWuxoz/GJVDydfDHl9IzduE4vAFdWLsrs7jvi7gpXQx+iEcWKWXeUuYYTJmsJh6H
	 iKsgWpSQA4UxXNrDQnFpCcN3Dz30fXzW9omCeReGHdlKuTuUykqCSr8QRd6w/43C+H
	 r9ZsuC5QpmffhmA9XejL82FFkJvYLyYTU70JJEPDBQh/HaV/3RTd2XgwxsZyJTuDix
	 iaXKyU6uH38pNUv9bBy+44cN87QmLIfLP12hCqeLD0Y1gp47cEc2pWqSHLnVKGn3Yy
	 D1yK88IcKgyhr2PbzY/RGXd3eyMH6clXhkpE+9uFT9T8bFsD28JNTsOUy3cqxYhLLF
	 4xONli8srjRQA==
Subject: Re: [PATCH v3 1/2] keys, dns: reject dns_resolver keys not requested
 by the kernel
From: netdev-bot+sashiko@kernel.org
To: titouan.ameline@gmail.com
Cc: netdev@vger.kernel.org, linux-nfs@vger.kernel.org,
 keyrings@vger.kernel.org, dhowells@redhat.com, jarkko@kernel.org,
 trondmy@kernel.org, anna@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-kernel@vger.kernel.org,
 wang840925@gmail.com, willemb@google.com, horms@kernel.org,
 jlayton@kernel.org, bcodding@hammerspace.com, stfrench@microsoft.com,
 blum@kernel.org, nibi8z@proton.me
Date: Thu, 31 Dec 2026 20:23:42 +0000
Message-ID: <179874862280.2435140.10879453330596674433@kernel.org>
In-Reply-To: <20261230194743.427843-2-titouan.ameline@gmail.com>
References: <20261230194743.427843-2-titouan.ameline@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] Double put of the .dns_resolver keyring in the
  init_dns_resolver() error path (net/dns_resolver/dns_key.c).
- [High] The fix is incomplete: an unprivileged task in its own user,
  mount and network namespaces can still make the kernel resolve a…
- [Medium] The commit message misdescribes the code it changes.
- [Medium] The patch makes a documented userspace interface unusable
  without updating the documentation.
- [Low] The commit message does not spell out the full user-visible
  effect of dns_resolver_vet_description() (net/dns_resolver/dns_key.c).

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the Mechanism
  section of Documentation/networking/dns_resolver.rst says…

--

keys, dns: reject dns_resolver keys not requested by the kernel

This commit adds a .vet_description callback to key_type_dns_resolver so
that only callers running with the kernel's dns_resolver_cache credentials
can create dns_resolver keys. It is meant to stop a task in its own network
namespace from having hostnames resolved in init_net through request_key(2).
It also moves register_key_type() after dns_resolver_cache is published in
init_dns_resolver().

> It is because the problem is into request_key, there is a call to
> key_alloc() that register the key with no ->vet_description()  and then
> key_alloc call construct_key() that also let ->request_key be null so it
> will let a unprivileged task create a key with the hostname it chooses and
> the kernel then runs /sbin/request-key for resolving it which is a helper

[Severity: Medium]
Is this call chain accurate? key_alloc() doesn't call construct_key().

In security/keys/request_key.c they are separate steps:

construct_key_and_link()
    construct_alloc_key()
        key_alloc()
            ->vet_description()
    construct_key()

An error from ->vet_description() makes construct_alloc_key() fail, so
construct_key() and the upcall are never reached.

The upcall also depends on callout_info being non-NULL, which the message
doesn't mention. request_key_and_link() has:

	key = ERR_PTR(-ENOKEY);
	if (!callout_info)
		goto error_free;

The message later gives this reason for moving register_key_type():

    "so the new vet_description cant observe a NULL cache during module
    load"

Does the move prevent any failure? dns_resolver_vet_description() only
compares pointers, so with dns_resolver_cache == NULL it already returns
-EPERM.

Could the changelog describe the actual call chain, trigger condition and
impact, and could the reorder be either dropped or given a different
justification? The reorder also affects the init_dns_resolver() error path,
as noted further down.

> The fix is for me adding .vet_description to key_type_dns_resolver, so
> only  kernel own dns_resolver_cache credentials can create a key.

[Severity: Low]
This isn't a code bug, but could the changelog spell out the full
user-visible effect?

The motivation only covers an unprivileged request_key(2) caller, but
key_alloc() is also reached from add_key(2):

add_key()
    key_create_or_update()
        __key_create_or_update()
            key_alloc()
                ->vet_description()

There is no capability exception in dns_resolver_vet_description(), so
root in the initial namespaces also gets -EPERM from both add_key(2) and
request_key(2) when creating a dns_resolver key.

Is that intended? If so, can it be stated explicitly, given that the Fixes:
tag makes a stable backport likely?

[ ... ]

> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d63636..10a4a8dfa2298 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c

[ ... ]

> @@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
>  
>  #define	DNS_ERRORNO_OPTION	"dnserror"
>  
> +static int dns_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() != dns_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}
> +

[Severity: High]
Does this check fully close the namespace escape described in the changelog?

dns_query() installs dns_resolver_cache for every caller, including callers
that pass a user-controlled name:

	scoped_with_creds(dns_resolver_cache)
		rkey = request_key_net(&key_type_dns_resolver, desc, net, options);

With kAFS available, can an unprivileged task in its own user, mount and
network namespaces still get there while mount parameters are being parsed?

fsopen("afs")
fsconfig(FSCONFIG_SET_STRING, "source", "%attacker.example:vol")
    vfs_fsconfig_locked()
        vfs_parse_fs_param()
            afs_parse_source()
                afs_lookup_cell()
                    [cell manager work]
                    afs_dns_query()
                        dns_query()

The mount_capable() check is in vfs_cmd_create(), which only runs later for
FSCONFIG_CMD_CREATE.

The resolved server names and addresses can then be read from
/proc/net/afs/<cell>/vlservers in the caller's network namespace, through
afs_proc_cell_vlservers_show().

Ceph appears to have the same pattern when CONFIG_CEPH_LIB_USE_DNS_RESOLVER
is enabled, with ceph_parse_mon_addr() reaching ceph_dns_resolve_name() and
dns_query() during parameter parsing. There the result is only visible
through the return value and a pr_info() line.

These paths need unprivileged user namespaces to be enabled and a
dns_resolver rule for request-key in userspace.

call_sbin_request_key() still launches the helper in the initial network
namespace, which is the cause named in the changelog. Should the upcall
instead run in, or be refused for, the requesting network namespace? Or
would a capability check be needed before these parsers call dns_query()?

>  /*
>   * Preparse instantiation data for a dns_resolver key.
>   *
> @@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
>  struct key_type key_type_dns_resolver = {
>  	.name		= "dns_resolver",
>  	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
> +	.vet_description = dns_resolver_vet_description,

[Severity: Medium]
Should Documentation/networking/dns_resolver.rst be updated along with this?
The section "Reading DNS Keys from Userspace" says:

    Keys of dns_resolver type can be read from userspace using
    keyctl_read() or "keyctl read/print/pipe".

With this callback in place, a process can no longer request a dns_resolver
key into its own keyring, possess it and read it.

The remaining keys are created through dns_query() and cached in the private
.dns_resolver keyring. construct_alloc_key() grants read to possessors only:

	perm = KEY_POS_VIEW | KEY_POS_SEARCH | KEY_POS_LINK | KEY_POS_SETATTR;
	perm |= KEY_USR_VIEW;
	if (ctx->index_key.type->read)
		perm |= KEY_POS_READ;

dns_query() then sets only KEY_USR_VIEW on the key. Apart from the upcall
helper during construction, does that leave any userspace process, including
root, able to read these keys?

Could the document describe the new -EPERM behaviour and drop or qualify
that section? If userspace reads are meant to stay supported, does the
restriction need another look?

>  	.preparse	= dns_resolver_preparse,
>  	.free_preparse	= dns_resolver_free_preparse,
>  	.instantiate	= generic_key_instantiate,

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but the
Mechanism section of Documentation/networking/dns_resolver.rst still says:

    This then passes the data to dns_resolver_instantiate() which strips
    off and processes any options included in the data, and then attaches
    the remainder of the string to the key as its payload.

There is no dns_resolver_instantiate() in the tree. dns_resolver_preparse()
handles the options and prepares the payload, and generic_key_instantiate()
attaches it.

Could that text be refreshed if the document is being updated anyway?

> @@ -345,10 +354,6 @@ static int __init init_dns_resolver(void)
>  		goto failed_put_cred;
>  	}
>  
> -	ret = register_key_type(&key_type_dns_resolver);
> -	if (ret < 0)
> -		goto failed_put_key;
> -
>  	/* instruct request_key() to use this special keyring as a cache for
>  	 * the results it looks up */
>  	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> @@ -356,10 +361,15 @@ static int __init init_dns_resolver(void)
>  	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
>  	dns_resolver_cache = cred;
>  
> +	ret = register_key_type(&key_type_dns_resolver);
> +	if (ret < 0)
> +		goto failed_put_key;
> +
>  	kdebug("DNS resolver keyring: %d\n", key_serial(keyring));
>  	return 0;
>  
>  failed_put_key:
> +	dns_resolver_cache = NULL;
>  	key_put(keyring);
>  failed_put_cred:
>  	put_cred(cred);

[Severity: High]
Can this put the .dns_resolver keyring twice when register_key_type() fails,
for example with -EEXIST because a key type of the same name is already
registered?

By the time register_key_type() is called, init_dns_resolver() has already
handed the only keyring reference to the cred:

	cred->thread_keyring = keyring;

The failure path then does:

init_dns_resolver()
    key_put(keyring)                       <- drops the only reference
    put_cred(cred)
        put_cred_rcu()
            key_put(cred->thread_keyring)  <- same key again

The first put also schedules the key garbage collector, which isn't ordered
against the cred's RCU callback. Depending on which runs first, does the
second key_put() underflow the refcount or write to a freed struct key?

Before this patch, cred->thread_keyring was still NULL when registration
failed, so the unwind was balanced.

Would it work to drop the explicit key_put(keyring) once the cred owns the
reference, or to clear cred->thread_keyring before it? Keeping the original
ordering also looks safe, since dns_resolver_vet_description() already
returns -EPERM while dns_resolver_cache is NULL.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230194743.427843-2-titouan.ameline%40gmail.com
