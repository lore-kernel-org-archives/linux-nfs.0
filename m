Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463199;
	b=5BVeyevckvjOMyIj+btd7SpZnvRM0mLhJpsUoXxSWajXGeoqeh/afyMnzVS7QjQmcpQN
	 7KJxBVyRc+mHsc3Xw89mBDM8J1oF7ZJcMhneWBbz765vx3H7IflG/HWJ8aWWDN0g96iLx
	 /Zzi//hLR7TCeTNLyz8n84qTZYjEFoBKxmhU/04pMSb0HENtQyWx9dTnE0kMdxfd/pm0d
	 h0Z+Y5TQ8RNdwEPL0CuoAJ94V35/XtYgVW8t8VqTizZLE60XgrMIYs4guwifGwFQvGei5
	 9ioTIsHxUpu+G0dFzBF4oNUHBi9Y81cSU2AShKveylIZgF+NaYCSF2wWzAW5BpXTmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463199;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UBxgAINvodaSpxj6G933T3h/nb85K74aQ4hlNZ7RdNE=;
	b=0ZrwIq/2i3U3voDc1QtRY3OJWFmhdsgC2c9gwIU0EA8JxBUqVCeJ9QXeVTafQ9Bmc7zn
	 ZCctIc4Pe6mrbTXoisLd7cCcjJpNRY7yGH6GqHExhF9QdCox4ysGhNhnv2XofMloFha2Z
	 LjjnO1GNIZ3rpaO+W3G/1IcSZnWYXfC2BqrjG/r9mrjG5XsxesJvRu+cCtzfEopDyYlf1
	 ZBnN4Jem/uauBauPq/5z+GQf6wphAJS9puCS2wvUdLaujdBbq7M6YP40mWt0cMa3Co5CF
	 /USJSx4fE1hvVZjtlWB7M1Fc9O9BKyFuX07KR7Ieqqb9l0HAKV6l/agOT8t71KtAOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQvqgcey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D9A606A320
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 23:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQvqgcey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED381F01565;
	Wed, 16 Dec 2026 23:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463199;
	bh=UBxgAINvodaSpxj6G933T3h/nb85K74aQ4hlNZ7RdNE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=AQvqgcey5gxCSyiq7VSi37dMlOJ8AX3TG5+kaHisgCMK8RTtYpfKYNILc/6I+Y9/J
	 Wq5aiyF3d/U5nvVAeklwuH1DGB/XaI5iTtAdPKaPIKLCWx5O0ZI5poHKyh8W/L/U1P
	 mNpaDRUvCdWAB8uerw3RXrTyUJzv3bekEtVQYcosT3wsR45JC9LY73trTgBevGGhSn
	 eUQHq5vbShLVS2Wkas0YzTgYOzolPlzuewEWcMQhLRTr9AupyqaB72b7Q5y4X2F4ZL
	 ccILdQRG3YlX2ctEPPhmDkD8pHFFpLVHNSne7/kWTelcpZU1ZC+aeCa5tGcmOyGoFx
	 z9sl/5S5t2xRA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 88864F40066;
	Wed, 16 Dec 2026 18:19:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 18:19:58 -0500
X-ME-Sender: <xms:nhwjayJVv8n2At9s9C5_O4t_M3UU1jMNg3B6-K5Akjd-8a1_dr1AZg>
    <xme:nhwja0-f2p99VKhAPStXTRcDlaC1Tzm28GuV1e6enMeOs7Yf_gogPL-GyAWNfGsks
    0Z1HWNHgpT7RkHVk8D9uSaO-9xCrtnVyYeGpN-vrv3d-MzKh0WG-s5p>
X-ME-Proxy-Cause: dmFkZTG3fO3Zbg7avX9EWRNGEiAdzqVnpju0s6OyZ96ChC73q5Hqzx/U0H8wz9gWlPnVqh
    Z+xXb3Mnmnx86CKp0rMKbIB2LOKMQsKdNbMB2lPGChdlPBj+1xuQQGdCxTNCgw7rHXKE77
    iYqfzFwxkElisGicVLt9IHsQQtyoVqoXp+2xl8gyQXdx2WYmZGdcEIRNqxAbsC8z4HTKBk
    xizZSCc5h3QJlOypnHvEqP4Ni4Evnp8qRJ9xnfvTFGBbxfLAFk9fTG+Zd/KpdWAQyeEv28
    38070HUBAttpADsGMhE/xmiPvEPpDi6eVdLkW1paFF97i75D/GcgjmY9qm5Tv7nqrPKsIt
    XzfvOImoAsbai72WNfzjz+6yV1sNnNDNw74qglNizgPyNFi2Yvoj4WDxcw0o+MbeR+3zaP
    xvXD2z6k/5yy/pBctroBEdKv5M3FX2FKKL2z2N31XrJhoEIRkEaMw4Oer80hEZYBY/AX7p
    322j9/jMP/wz5NDWhlXo3SrGsh5iYQAVwAgyRXz0GqTFIkzKqbeCZNww9n7fC6tYVEMU1H
    SMAgTO5ZwQncDu5blwUkVwdJJmz6sUrkIdsrxInyGCUfe2emJGC/GdKqWSQ8l7NZdXgmhl
    +4BnGSIVtBVIgiMNcqP7EUsdzcN7WE2qBf10mpaQjxNxGDDFOgXaMlmo1RFQ
X-ME-Proxy: <xmx:nhwja0oNEhX2eDCCZXSO4xIX07oEjM-EkhMBhPViln7PM0EwFkwNbg>
    <xmx:nhwja3MLpBTdsEQGVCZl02g7moW2K9Rm2W9s75QaXjmGNIdlBbQu7g>
    <xmx:nhwja9pqzOeYoDGt97WdR8Eb6B0qwZaq_St8kAf2hCIjnXEviBR0PA>
    <xmx:nhwjaytcdheQiOwjfZqazFBqk-uzqi_XePZSu84H_LqYkomOwxYJEg>
    <xmx:nhwja0249fGfn1VQTb3wt2AOJNBhnTO1LDjE7FkkQZt3afTrAA2T2Py2>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 5D40B780077; Wed, 16 Dec 2026 18:19:58 -0500 (EST)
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
X-ThreadId: Am5C0mGq5z5Z
Date: Wed, 16 Dec 2026 18:19:38 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <5de18284-09fc-46c1-aa6f-af9949bd550b@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-5-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-5-8651807cda2b@kernel.org>
Subject: Re: [PATCH 5/7] nfsd: ignore a stale holder time after the holder's plain time
 set
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Jeff Layton wrote:
> @@ -1399,12 +1399,16 @@ nfsd4_deleg_set_times(struct svc_rqst *rqstp, struct svc_fh *fhp,

Calling out the following findings, they seem important enough to
address before I apply the series.


> +	/* A time not sent has no bit to drop, and with seq 0 ends no lag */
> +	iattr.ia_valid = nfsd4_deleg_drop_lagging(dp, inode, iattr.ia_valid,
> +						  &setattr->sa_deleg_atime,
> +						  &setattr->sa_deleg_mtime, 0);
> +	deleg_mtime = iattr.ia_valid & ATTR_MTIME;
>  	if (!iattr.ia_valid)
>  		return nfs_ok;
>
>  	iattr.ia_valid |= ATTR_FORCE;
>  	inode_lock(inode);

Sashiko noticed that this path checks for a lag only before it takes
inode_lock, so a plain SETATTR on another slot can be applied and
recorded in between, then overwritten with the stale time.
nfsd4_deleg_set_times() could repeat the check under inode_lock, as
cb_getattr_update_times() does.


> @@ -1533,6 +1537,8 @@ nfsd4_setattr(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
>  			status = nfserrno(attrs.na_paclerr);
>  		if (status)
>  			goto out;
> +		nfsd4_deleg_times_set(cstate->clp, &cstate->current_fh,
> +				      &setattr->sa_iattr);

Sashiko also noticed that nfsd_setattr() releases inode_lock and calls
commit_metadata() before nfsd4_deleg_times_set() runs, so a CB_GETATTR
reply processed in that window can overwrite the set, and the lag then
records the stale time as the set's. Should the set be recorded in the
same inode_lock section that applies it?


> +static bool nfsd4_deleg_time_lags(struct inode *inode,
> +				  struct nfsd4_deleg_lag *lag,
> +				  const struct timespec64 *t, u64 seq)
> +{
> +	struct timespec64 ts = timestamp_truncate(*t, inode);
> +	bool later = timespec64_compare(&ts, &lag->set) > 0;
> +
> +	if (seq && seq <= lag->cb_seq)
> +		return later;
> +	if (lag->active && time_after(jiffies, lag->until))
> +		WRITE_ONCE(lag->active, false);
> +	if (!lag->active)
> +		return false;
> +	if (later)
> +		return true;
> +	if (seq)
> +		WRITE_ONCE(lag->active, false);
> +	return false;
> +}

Sashiko pointed out that a stale holder time earlier than the set is
still applied: with a grant-time mtime of 100 and a holder mtime of
110, a CB_GETATTR answered before a plain set to 200 moves mtime back
to 110. Maybe nfsd4_deleg_time_lags() could drop every answer with
seq <= lag->cb_seq, and not let a time earlier than the set end the
lag

Claude noticed that if the delegation holder writes and then does a
"touch -d" to a time at or before the grant-time mtime,
nfsd4_finalize_deleg_timestamps() can still replace that time with
the current time, on DELEGRETURN.


-- 
Chuck Lever
