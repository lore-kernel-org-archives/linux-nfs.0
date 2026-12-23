Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051454;
	b=tqnolGEiP1ErYSVcIlhCdkXD1XShtXpGNC3ZoZOuwP2yAQHMpUe1PNn676Gi97Lrtd2t
	 tQmJDkedJTOZQ3/Dyk1OEpLTiGMySAPB/CoEJlHRAKN17Yx9n6mmQa5L/Eric48YI2cXZ
	 R84jmsFgkOqvPu2cnG93vVnWmJzw1LJFMAQgSizt9i+g68liFtHoC0fRrWJi7N7BUIi8y
	 YmMiJjHtRqjfLLmSboBmLEb7ag9qeZUbaf6E2iLhG/Pohez+Xgi8BBewWa9qLXSz5vtUz
	 MS/M+lOyssgGDixPMsz1NXfVN4r0CEcNwbA5YBAoVctzuw2J7j49X/fVkbpPmpsr3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051454;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/ITVWYlo7zj3omf2LiLxydYZc7sAxb037lRbR2Y+3LQ=;
	b=b5baSpliYWb1ixy/tJVciwI1EIB2d9cS9sTNeGUoU/TP25ULIssAXXK2Bpn25qEtIQ17
	 74HXB+zg7iTXjlzp/vpRzOkx6wlpnbM6TT2m8S+7JPojhN9zNF2BvwKa2rWMfINnEYQ0e
	 sMIeB0ccVRu2UvTSKrRis+INqZSHXg+nhPiErvC3d5eqfBUiMK2uePgixexzW/2HiQ/ZG
	 jZ8CfXo3A6HdCYPc+rKdagimjJAKnxgonSpZb/NlDNROfoCqjxQt8KBwieRZEJhDPMJQM
	 LehrkTNIAAP1Q7OlS5KT7NnJPYTjXVDPr5/1xQx+Qqli/ZZnO/YId8+7+ikxNc1WU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0f1FV7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2727F606A31A;
	Wed, 23 Dec 2026 18:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0f1FV7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9551F000DB;
	Wed, 23 Dec 2026 18:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051453;
	bh=/ITVWYlo7zj3omf2LiLxydYZc7sAxb037lRbR2Y+3LQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=e0f1FV7WvTOYpXIIYtsBBggZpKRcfBelSjto+hLiHz5A9UnU/AV95yDtaJE9HzbfC
	 E347710tGO2fcAuW6f1FtKz1vgcNfm1Vo5jd2xy2fTUYj12BAw9CJqABL7X3L9pKoZ
	 xzNbaBrkhWl4vJ9ktMv2WDME9IHf4VKzm9ssmCk7Yx7BIip/AahqJ8Di00JQPuFdTK
	 hL4qeUxcgI48NyD58D5czxJvDiwXqT2hTS8OZ+z3+IBNR+DQVFr3NcV/ZEh6o4bcsb
	 otciLmV4i4chyYd/d7fZIK5iJGM+QRO6+X3/UNJkDiUUpLFsAyGDmZXOe7eswH8NRy
	 bHn4LJdz3M3yw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 86221F4006A;
	Wed, 23 Dec 2026 13:44:12 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 13:44:12 -0500
X-ME-Sender: <xms:fBYsa_IpV2aNpWIXGXBrVjeWX2ORcOj9NEFOVHl_f9PCi04JTqIhXA>
    <xme:fBYsa98bc0Vh3tQ9Ow4sEzAe8gVzRV6C8CHDTN2mger_GV_oaG-wp4XBWYDXXPNUt
    7yTUwPL1ISGSTKj_ese1mFGdI8Ro_F86F4Q3zSo1pJW_ImuiBdq9g>
X-ME-Proxy-Cause: dmFkZTFsyhPBFoJ1qrgNu+kjElwrzkrTkRc+5CAT5NxX6oIt4VptCoN51D6D28yCARebTy
    BJy4/oJxU8cB2FUfHqpbz+MgCrkhKHdIDH/HJ2KhjR6AH6rTDuoagOfZG5VdZ6R8bWyoNG
    W7/g3kV2S98xQ7qJFWd4ZOziObbZ0ImuDe7j7ZtIxPeIRQd+PRX9eySusR+FByPRc7jJXp
    zOYS6F8AwT976JiV1wEVxCKUl/I8prJiWIGeDSOqfEkh8GaXPz07OC53qhSmQDAnqHLmXR
    mFKcjIyvF2XhwUsrzxFJBNtpay3srrRLXs9nxT5fQRLDOFu0xJZ6zHWgPo+DmR6++Lhnfc
    OII6EMXYtZJRWonKI0LpOJr8pYz3Ty9wKH2oHtEOsE1qHVhmVaRJLsDHXyFjOLTKlVfk5h
    CLqRoVJe7maPsjQSMwYnRkx8tUtSFuoH/GcRelwbIKE3XUZbMnON/sV5P5ZxVfMgOB08FO
    aebM99N+8KVDxkkncXXefpSxjEBwdjb/A9vryxd30gtBkttt1HHrUR+Jqcmj+BvfVad8rf
    e49erQLg3V7nmJ5XSkg5xRfo8shcHyYFzi5lecRoA54escZ2nWeheJ5xFYK2G3YuulhxcF
    zIilV0DwsvhX12AJ0ljxF+s82ojVkjk3LrGTqO3aWl+0MuGxQfFXn80SBEvw
X-ME-Proxy: <xmx:fBYsa7WKLj39t3KHEKDbwvJ82dHfsa6mGsswzXEiN0sRSmvQwfkrFw>
    <xmx:fBYsa_hrkPvWUGWXYrq5wKfWU7bWQHY8yX44IO2TqzHmL3RWi6CKTQ>
    <xmx:fBYsa9hkADnEXfdnugrvFPTjYU0jV6FQprR-TxgFKRWp1L77Urp4kw>
    <xmx:fBYsa8vYigm60YappeQjRRvS9xja0WbKhyvwML80H_JdS26m5UyGFg>
    <xmx:fBYsaztjyMBtp79yzaC9fWnb1C9IwqzKK1paGWVt5WnAvdgIh2gDWw9C>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6090B780070; Wed, 23 Dec 2026 13:44:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJfTloPUX3G7
Date: Wed, 23 Dec 2026 13:43:52 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "James Sawyer" <jamessawyer@outlook.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "David S.Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>,
 "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>,
 "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "James Sawyer" <james@jamessawyer.co.uk>
Message-Id: <8546f29e-2a37-4de8-8c95-e0c57e0b8105@app.fastmail.com>
In-Reply-To: 
 <DU4P194MB297109806F2EF9F702323747A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: 
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
 <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
 <DU4P194MB297109806F2EF9F702323747A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Subject: Re: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of the whole
 address
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 23, 2026, at 12:39 PM, James Sawyer wrote:
> On Wed, Dec 23, 2026, at 11:29 AM, Chuck Lever wrote:
>> Perhaps the real defect is the unbounded negative-entry population. A
>> more comprehensive fix might be one or more of these:
>>
>> - a cap or eviction policy on entries,
>> - a resizable table (rhashtable, as the NFSD filecache uses), or
>> - not instantiating an entry until mountd responds.
>
> Of the three, a cap with eviction seems to be the one that bounds
> memory. rhashtable keeps the chains short but not the population, and
> the pending entry is what the deferred request waits on, so not
> instantiating until mountd answers would need some other place to park
> the request.
>
> A plain cap that refuses new entries has a cost: __ip_map_lookup()
> returning NULL makes svcauth_unix_set_client() return SVC_DENIED, so
> once an attacker fills the cache, legitimate new clients are denied
> too. Evicting expired and negative entries first, and only then
> refusing, keeps that window small. Putting it in
> sunrpc_cache_add_entry() would cover every cache_detail, not just
> auth.unix.ip.
>
> I can write that as a follow-up on top of this patch, if that direction
> suits you, or would you rather fold it into a v2 of this one?

The list above repeats common solutions to this kind of issue,
so don't read those items as necessarily maintainer-sanctioned ;-)

Evicting entries sooner than 30 minutes should have a closer
look. I also like the idea of making the eviction mechanism
apply to other consumers of the cache API.

Let's start with a smarter eviction policy and defer adding a
cap.


-- 
Chuck Lever
