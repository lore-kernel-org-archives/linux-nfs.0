Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043981;
	b=u++YQSQkJuhUKTK7DErm1dkEvkNMUd3CbTpYYhePdbA13GGhP6vzhGOBTOrklinZ1Ew6
	 jVwtdOJNaeaMh8/8ey6bNqNDGK5NUQxNEIfv39R/R1UvUqPNedOSSc1za2GsQkHiLVFgl
	 MIsybyAM02v2XRTCAjOmqFXSm/Gn5OLKKAmqk9dr4S7ev92I9JRos7h/m67ABi2wDxpSx
	 tO+dkyBFPsoECuDWAYvM2ex6BbJF3qv0r9NWL9x3SsuU6Lrdb9F3dGqRmEDSoleGv9IHr
	 t2R2C3Di7taHGarPIkvWTWZHlObMqqPUgL8BcSVsjaCJNPMRgaO9x+qHyPnIlgMSAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043981;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cnPvlSPJ1R/nBeOLw/XYNkmquWZMlwLi0TS46zhu7FA=;
	b=X0s05WiIpjHDyGD9O7AHAl9oF4OaZ2JiCbIAZVEFdl1BEf2iiR9lp+1DM56hEb37tw5U
	 p3lJbSVDOIeX2h0t+YAC0qJbN/SGLhw1DmpB1CtBTJjd04ozunJViTssCgGg62Q45mYwh
	 YbqINCQ1nTdjCzwWOrRZrSoqux0Yp6D3A9tgaUUJX/57lK0fgpnWoswqRj3VJD7RgyioT
	 3mcpyoAB4eehr8rxhHeX4kEmSqCCys2VNHUzpe+t7ktsHAxI97ZRPvO3cOaPvqbaTceso
	 xJqIm71tBO+jqdOIDys/BUJ6w1sXrb/NV2MM8z0ugN0mFOjEKXaNd0LimYXq1zhgHQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JNvgTCq0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y6BSVNXW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B252A606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B252A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JNvgTCq0;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y6BSVNXW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043979;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cnPvlSPJ1R/nBeOLw/XYNkmquWZMlwLi0TS46zhu7FA=;
	b=JNvgTCq0XYhCgG4stEOmHNJDsUoGt/7BHXRwC1Cme1TZkMTpgUAZoITfB4Xn419rb0Lzms
	MucYgX6YB3kqlgVzx08HcDGF2+Yg44HHbpLuy6A3Nr79l52kL41DSo2t3doks4EKsE7bPh
	TWT+pR1QRaIohtuL0X+zS1WlmTG6K4k=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-7sfrZcxVMHKIMHcQvCPb4A-1; Mon, 30 Nov 2026 13:06:17 +0000
X-MC-Unique: 7sfrZcxVMHKIMHcQvCPb4A-1
X-Mimecast-MFC-AGG-ID: 7sfrZcxVMHKIMHcQvCPb4A_1796043977
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0cfe694c3so148033257b3.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 05:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796043977; x=1796648777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cnPvlSPJ1R/nBeOLw/XYNkmquWZMlwLi0TS46zhu7FA=;
        b=Y6BSVNXW2ZIGuCvlzW3xzwhszOUBCWc/U060m2zCPfOC3q0E7kfwC/j7TWHUgNxnP2
         iOhzBU8dKSzEKMZ00WBiOmfi4YhM69CkIKe8ggPxHCCHBHMo+p9gKmZSwDG0WlVb++95
         uVHG2ws6YK+UoVT9AbjSKeZ6n1nYF9IuZMjZrS5FrL2uVItFv7yyOuEANNpIYQd8nvDx
         W6vaecSI4ZQq+GlX6kAiq5SlESno3YqTtbtqZeNqRaYZ0F+00NW+BeGPYTQBiOGMODe8
         9Lx9pzHN7G8KVZTuXweTcDYgJLgNTunN+3Zphn7MQ8elqaMH3Yz99hw7hKgWp7Naqsvo
         T65g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043977; x=1796648777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cnPvlSPJ1R/nBeOLw/XYNkmquWZMlwLi0TS46zhu7FA=;
        b=bJU9EbqzvmSinVNdNxy8z8ETSagxlEwsLXKEbCwIVDM7OBxT76MrHFngtMaTG8x0y1
         lu/ZNQD0x5zsLIaxo/iA9UrJyVyX91DZ7/JFXcYmZhKU/icLVvpONG50fpj+aU+cRghe
         ucFdRgbL78u1ABCY28o9wjiXuD1WqT55FRVUZSjXI2TA6WKsWztxyzcp7t5M03cECS4k
         vzhguUG2D0PUXrDOoa6G49EfXQp76MmuScrOUSQlQPOk5YGxixIBonjsqo5tXveNFvq5
         nEuNOZT+cpJmQiyY6xRJ41hqcc1/2Z6u4wjpHuzID/0BMvhfCEk+M0q0PkcZk8+SbUFE
         j02w==
X-Forwarded-Encrypted: i=1; AL+hErHRpAENM6vK5FENm/FVfTtu7+H7+hjdwBqfmc1HPk4ygzoHgvQ7pLyKU5P7ATowaE5tqqxOlV2Xw24=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VGSIvntZWDN3PEZP6DBZl8nWkZOgm8vcEDb61agkv4Gb3HLhd
	spPp6OqyjN+lDL2PsFN9cD+Ygs7GwSgb1+QSBGpMr+JkMpq6TyOOq6N6L6vNRDV/bJahbPErUIG
	FD6ZlzHDOB9gU5+VBdqa19nSethUynBaxaFxb9X3AYZVvtIRla1np3JfVA9aDxyhMhGgfog==
X-Gm-Gg: AZFdTZcwp/zzpJZ7kaU9kay78zv6Dyd8f5/LR9dloB0fcU2g0eZxEwn6x4L8KOieHQ1
	4qcNW7T4q3v8InnxNnyXpc/dMzRKeCCYWm8zjrOTwLWMrj8m0vMa4ZwA8OQdgeedCV1+pIFrtj1
	1PQ2g4T31ye8yhrmFsARUh9pEJGIdki4rJzU80BDVx3/xnqV40PnAefI7+fisUJiD3HtSfTRSUW
	0f++VGLXXr75XSWDOmXYDYpwhH1TCMQs0XZtjfyfFFcW7rRGdORnsG/wb5CDA7PMnjclrDMVL0J
	E4Pj5KRCIP4R+79yUwrSyWHvtJ4B9+3h8IXFpST1bJvRTjml9DEo/ZguXRREIzA3Y3jZel37+jW
	87GsftXxgYwn9HR5fROUs8IS3aVmd9rWGWcoC3ymFz8akAg==
X-Received: by 2002:a05:690c:6e8e:b0:8b1:7054:a5b6 with SMTP id 00721157ae682-8b5204b5c16mr193156977b3.27.1796043976771;
        Mon, 30 Nov 2026 05:06:16 -0800 (PST)
X-Received: by 2002:a05:690c:6e8e:b0:8b1:7054:a5b6 with SMTP id 00721157ae682-8b5204b5c16mr193155907b3.27.1796043975821;
        Mon, 30 Nov 2026 05:06:15 -0800 (PST)
Received: from [172.20.1.138] ([8.9.41.138])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52034f7absm128161787b3.41.2026.11.30.05.06.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:06:15 -0800 (PST)
Message-ID: <bf57cab6-7c24-4e5d-beb0-77aae282b4b5@redhat.com>
Date: Mon, 30 Nov 2026 08:06:13 -0500
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH nfs-utils v2] mountd: limit caching after managed-group
 passwd lookup errors
To: Oleksandr Kulkov <oleksandr.kulkov@grlab.org>, linux-nfs@vger.kernel.org
References: <CAL57+vCMgqj6F_Ws2xWY-yX1Zb+fqsbAX3W98FayrsBoqk6HBQ@mail.gmail.com>
Content-Language: en-US
From: Steve Dickson <steved@redhat.com>
In-Reply-To: <CAL57+vCMgqj6F_Ws2xWY-yX1Zb+fqsbAX3W98FayrsBoqk6HBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/2/26 2:15 PM, Oleksandr Kulkov wrote:
> With --manage-gids, a getpwuid() error produces an empty supplementary
> group list cached for the normal TTL. Access that needs those groups can
> remain denied after the directory service recovers.
> 
> Clear errno before the lookup and cap the reply lifetime at five seconds
> when it reports an error. Preserve the usual not-found errno values,
> successful lookups, and configured TTLs shorter than five seconds. Apply
> the same policy to procfs and netlink, including netlink batch retries.
> 
> Keep the existing empty-group reply rather than leave an upcall pending.
> This does not deny all access: UID, primary-group and other permissions
> still apply. Failures hidden by NSS and getgrouplist() error handling are
> outside this change.
> 
> Assisted-by: LLM
> Signed-off-by: Oleksandr Kulkov <oleksandr.kulkov@grlab.org>
This was committed a while back... and was included in latest release

steved.
> ---
> 
> Notes:
>      v2:
>      - Sent inline with my Signed-off-by, and CC to the maintainer.
>      - The RFC was
> <CAL57+vDXDLynn3Xw1YNXokapyzEc7awdHAObeq0YQwFZhvZ0JA@mail.gmail.com>.
>      - Master has not changed since the RFC, so the code change is the same.
>      - Dropped the tests/cache-gid.c handler test to keep the patch small.
>        I can send it as a separate patch if you want it.
>        On current master it fails 27 of 66 checks.
>        With this patch it passes all 66.
> 
>      Open question from the RFC: is a five-second lifetime acceptable?
>      The alternative is to leave the upcall unanswered, as mountd now does
>      for export errors that may clear up.
> 
>   support/export/cache.c | 42 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 35 insertions(+), 7 deletions(-)
> 
> diff --git a/support/export/cache.c b/support/export/cache.c
> index a5e95afd..d7c0ea46 100644
> --- a/support/export/cache.c
> +++ b/support/export/cache.c
> @@ -108,6 +108,7 @@ static bool path_lookup_error(int err)
>    */
> 
>   #define INITIAL_MANAGED_GROUPS 100
> +#define MANAGED_GROUPS_ERROR_TTL 5
> 
>   extern int use_ipaddr;
>   extern int manage_gids;
> @@ -187,6 +188,27 @@ static void auth_unix_ip(int f)
> 
>   }
> 
> +/* A directory-service error is not authoritative evidence of a
> missing user. */
> +static int passwd_lookup_ttl(const struct passwd *pw, int err)
> +{
> +	if (pw)
> +		return default_ttl;
> +
> +	/* getpwuid() implementations use these values for "not found". */
> +	switch (err) {
> +	case 0:
> +	case ENOENT:
> +	case ESRCH:
> +	case EBADF:
> +	case EPERM:
> +		return default_ttl;
> +	}
> +
> +	/* Answer the upcall, but let an active client trigger a new lookup soon. */
> +	return default_ttl < MANAGED_GROUPS_ERROR_TTL ?
> +		default_ttl : MANAGED_GROUPS_ERROR_TTL;
> +}
> +
>   static void auth_unix_gid(int f)
>   {
>   	/* Request are
> @@ -201,6 +223,7 @@ static void auth_unix_gid(int f)
>   	gid_t *more_groups;
>   	int ngroups;
>   	int rv, i;
> +	int ttl;
>   	char buf[RPC_CHAN_BUF_SIZE], *bp;
>   	int blen;
> 
> @@ -222,7 +245,9 @@ static void auth_unix_gid(int f)
>   	if (qword_get_uint(&bp, &uid) != 0)
>   		return;
> 
> +	errno = 0;
>   	pw = getpwuid(uid);
> +	ttl = passwd_lookup_ttl(pw, errno);
>   	if (!pw)
>   		rv = -1;
>   	else {
> @@ -242,7 +267,7 @@ static void auth_unix_gid(int f)
> 
>   	bp = buf; blen = sizeof(buf);
>   	qword_adduint(&bp, &blen, uid);
> -	qword_adduint(&bp, &blen, time(0) + default_ttl);
> +	qword_adduint(&bp, &blen, time(0) + ttl);
>   	if (rv >= 0) {
>   		qword_adduint(&bp, &blen, ngroups);
>   		for (i=0; i<ngroups; i++)
> @@ -3113,7 +3138,7 @@ static int cache_nl_get_unix_gid_reqs(struct
> unix_gid_req **reqs_out,
>   }
> 
>   static int nl_add_unix_gid(struct nl_msg *msg, uid_t uid, gid_t *groups,
> -			   int ngroups)
> +			   int ngroups, int ttl)
>   {
>   	struct nlattr *nest;
>   	time_t now = time(0);
> @@ -3124,7 +3149,7 @@ static int nl_add_unix_gid(struct nl_msg *msg,
> uid_t uid, gid_t *groups,
>   		return -1;
> 
>   	if (nla_put_u32(msg, SUNRPC_A_UNIX_GID_UID, uid) < 0 ||
> -	    nla_put_u64(msg, SUNRPC_A_UNIX_GID_EXPIRY, now + default_ttl) < 0)
> +	    nla_put_u64(msg, SUNRPC_A_UNIX_GID_EXPIRY, now + ttl) < 0)
>   		goto nla_failure;
> 
>   	if (ngroups >= 0) {
> @@ -3181,9 +3206,12 @@ static void cache_nl_process_unix_gid(void)
>   		int ngroups;
>   		int rv;
>   		int ret;
> +		int ttl;
> 
>   		ngroups = groups_len;
> +		errno = 0;
>   		pw = getpwuid(uid);
> +		ttl = passwd_lookup_ttl(pw, errno);
>   		if (!pw) {
>   			rv = -1;
>   		} else {
> @@ -3207,9 +3235,9 @@ static void cache_nl_process_unix_gid(void)
>   		}
> 
>   		if (rv >= 0)
> -			ret = nl_add_unix_gid(msg, uid, groups, ngroups);
> +			ret = nl_add_unix_gid(msg, uid, groups, ngroups, ttl);
>   		else
> -			ret = nl_add_unix_gid(msg, uid, NULL, -1);
> +			ret = nl_add_unix_gid(msg, uid, NULL, -1, ttl);
> 
>   		if (ret < 0) {
>   			/* Flush current message and retry with a fresh one */
> @@ -3221,9 +3249,9 @@ static void cache_nl_process_unix_gid(void)
>   				goto out_free;
> 
>   			if (rv >= 0)
> -				ret = nl_add_unix_gid(msg, uid, groups, ngroups);
> +				ret = nl_add_unix_gid(msg, uid, groups, ngroups, ttl);
>   			else
> -				ret = nl_add_unix_gid(msg, uid, NULL, -1);
> +				ret = nl_add_unix_gid(msg, uid, NULL, -1, ttl);
>   			if (ret < 0)
>   				xlog(L_WARNING, "%s: skipping oversized entry for uid %u",
>   				     __func__, uid);

