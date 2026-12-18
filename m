Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625071;
	b=xRRWkXTRlb4cOOhVdAL8bsUsMjxloyo3DRZgFqOIKPNBTdD1JopwNn7aRYJLLn3zXqrb
	 qlw94CQ6NtXzgMVGVu8QjCGFADQxR9XaKrdmaJ0ul7p54JuLVUM+KP5H0z/9A85cojqSr
	 0qZF+tjDi/ZNUk79+h0Alo+ejActaMfSAtaFVcv0iMEzCNOK6Mvi0DKZIzpA0tzRhmp+V
	 4gdjyj3nIy9BPkhvBCESuuDvj9FL1OJCfbRTjJpPsrRCR0uNFrCVNY/iuXipOJQvdr/Ad
	 KzjS7sqrA7zvMIAcXIwMq1U7Q86m4MuP+EgRbeWI3nNP3dNpISUUIeTwFR8gvU5Fvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625071;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kxU9t5EdM9kRU90/Ocz3y8+WLRx+X13VmbnoxDB4kPw=;
	b=M2T2o5Mc8IQejH7uD5O9BecK+t5C71sUqq9F7XtDOtRCokh0EHIfF5b8K4Sdzzon056/
	 XX+nyxYh7rBYeyac9oHs703ia8TlfoYQfQSWkC9AQ47z4SWLCZcnIU4VkWatOxKlIqzeS
	 DwKTUf0wmh4oMRtpKVSwdY2srknTvGE5AyMY16vxvvstuxvaBP+g92d2KfSRVuecT1NdM
	 dAL+EmR94YURHcjwfdAvUiZR7OJTD5r5J2z/fwlrToE+xMzOnBc6iN9QZ+QhW2xIye7mG
	 97mw/fNxkHUN4H/WVaki7vqIkxxyiw9GVyqEaUUthwq1G5McGIog2mD7aI6q4fURevQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWAO64hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D42606A32F
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 20:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWAO64hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4530E1F000DB;
	Fri, 18 Dec 2026 20:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625071;
	bh=kxU9t5EdM9kRU90/Ocz3y8+WLRx+X13VmbnoxDB4kPw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HWAO64hhqvtyutHvSh+AI5/pNVI/Wg8jvnvYRl3jxQ/HKmOm5M2X3FMKo7ZCH3L0J
	 rNJZKZF2Rg09lEv4wL+h+ctb1Zp3SpYa0+mg5ld4Ju+xdPwkGngMZpZyt0l9eJexFD
	 gH5hRA2lrk24f1xiYCsUpenX43I+l6HfhxANkX4jAw5qp1s749pBuNp0nvkrc4i1qQ
	 lRtVqPjO+KuIfKPhBNZr7ohczonJbEJ0DeLDwdwL11jpqOwrCihHyRhNvnPbSnn4lv
	 oCUPeqMmVMgbQokjnWc72rK54bVW+yMsP+zMKqElLflJqiHRRbhI22VxRqJipPfFbV
	 1klTer/SuOtHA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id A5925F40068;
	Fri, 18 Dec 2026 15:17:50 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 15:17:50 -0500
X-ME-Sender: <xms:7pQlayXde2lwCq2gUvF3e8aFhdY795_dw4k5VaDUNmSa-yOb-FJumg>
    <xme:7pQla5Y6FwLuLIdDtoz7y8fbhudi5Y3dvIinjxKtEYlD9zSsH2zo2t0Tm_2rdsxx4
    _5oHA3-Lsals3f9lt69HSOX4UsO4DO76Xv9Egp3tba3O6Dz6gxRTNYQ>
X-ME-Proxy-Cause: dmFkZTFI1vkmKDWjsBP2xo8wYD7cYKNmhJdFhLVzOL28ilmFa+LEG/On/21N2MEGp9I2Ju
    d32WF4k/SeiGLTDkO/tjBYAIQ2FfAQgBipw2aGsXBgNOBJOdsU2jjjcbyxADpluklAzXYJ
    xrmPDSb4kV5eyQxpC5tlJkDFd3I3d5zxiHu3Fk0wTuyJn+ZOI09gz5O2ofq6Enzny7jd9c
    VmR9QfHauUNmBoonPQElzy9OP3Bbicn8ZqFWhzbIdS/fyItcrp2qH+AmlKrcIPzFaZjCth
    CHmYuP09MQpUa2fq86P28HPqzorpvqJsf5JLfmweOw8PbIpwA9YevaQygkEg/pip7cC3W5
    s3lywCUZI9WAIHL6hRlQLNc3KCPsvd0vELasU98RVv5rhX8unJaljPpJVf+wca3j9Zvrpz
    hFY6PVYNt+RGlxVfhCV0FXcIbAWsvsz6Nvh+XUGbHFcT/6uNJaJ6IGdlIxAw1Gsu/PKJS4
    xPsWr7Mpd57+OIaaDZReqYoytXvgT4RPzIDjx9sShaKvoRPQpgpbuXEUrLBvg8y7h1J515
    kkW0ethAkEPCwvKBBgZ8E1VMcHwcdcfsrBYN13rX/4LlmhrfgteOJeZ5WsA/MK7Z2C8W/4
    QgRxHAKpY3hYpc76KabL2FwCRCHEAWvXh9OjEG6wiz4eLMKfnDp4KA+jraqw
X-ME-Proxy: <xmx:7pQla9XJ_1MLzm-AbC9wus1_VZDMhNMeGsXTdVHGGxh3PZPI4lJ8pQ>
    <xmx:7pQla6I0ZtEKI-xdk-4cX4terBpphF37pbGbf76Eit5XwmELpdI3ZQ>
    <xmx:7pQla90tzHCA6FoXU1nQELL7gU3XFy7cSK6IVdc6LXDnS3R5hvZJog>
    <xmx:7pQla3IWVZbvUS6Wu74_lHupT4ABIN3d9cvuexnKbus8Vpt2HtaszA>
    <xmx:7pQla4jSml0dWARdb5b8IUSGTpaF61CAa7uDjJzB7FxjZB47Bwfol4i0>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 82B1F780070; Fri, 18 Dec 2026 15:17:50 -0500 (EST)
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
X-ThreadId: AjLaee94lbUk
Date: Fri, 18 Dec 2026 15:17:20 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Message-Id: <bba0fcf6-71bc-456e-b846-21fc8d5fafb4@app.fastmail.com>
In-Reply-To: <20261218-delegts-wt-v4-10-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
 <20261218-delegts-wt-v4-10-850eb03f1667@kernel.org>
Subject: Re: [PATCH v4 10/13] nfsd: publish complete CB_GETATTR samples by generation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 7:58 AM, Jeff Layton wrote:
> A GETATTR waiter reads the CB_GETATTR result straight from the decoder's
> ncf_cb_* fields. Problems:
> - another callback can start and overwrite them before an older waiter
>   reads them, so a waiter can mix two replies;
> - the callback core can clear RUNNING without calling ->done (no back
>   channel, courtesy client, ->prepare failure), leaving the waiter with
>   whatever status was there;
> - only the SIZE bit of the returned bitmap is checked, so a reply that
>   omits CHANGE after it was requested is compared using zero;
> - waiters share ncf_cur_fsize, and the encoder bumps ncf_initial_cinfo
>   without a lock, so a waiter holding an older sample can overwrite a
>   newer size, and a reply can pair a newer change attribute with an
>   older size.
>
> Publish results instead:
> - give each callback a sequence (ncf_cb_seq) under fi_lock when setting
>   RUNNING. Issue only while the delegation is hashed, checked under the
>   same fi_lock, under which unhashing takes it off fi_delegations, so
>   __destroy_client()'s callback drain covers it; an unhashed delegation
>   gets NFS4ERR_DELAY;
> - record both the encoded and the returned bitmaps;
> - in ->done, copy a reply into ncf_sample under fi_lock only if it
>   succeeded and has every requested attribute, and no newer sequence is
>   there (ncf_done_seq). A failure publishes nothing, so it can't replace
>   a good sample that a waiter hasn't read yet. ->done never sees a
>   requeued attempt with a cleared tk_status: requeueing returns before
>   ->done for NFSv4.1 and later, and NFSv4.0 clients get no write
>   delegations;
> - the waiter fails the callback unless ncf_done_seq reached its
>   sequence. A callback that failed, omitted an attribute, or ended
>   without ->done never reaches it;
> - choose the reply's change attribute and size under fi_lock. Each
>   sample newer than the last one reported bumps ncf_initial_cinfo once
>   and records its size. A waiter with an older sample reports the newer
>   one's. nfsd4_deleg_getattr_conflict() hands both to
>   nfsd4_encode_fattr4(), which no longer touches the delegation, so
>   nfsd4_put_leased_deleg() becomes static.
>
> The completeness check replaces ncf_cb_bitmap0, so a reply that omits
> SIZE still fails. A plain write delegation now also recalls when a reply
> omits CHANGE after requesting it. A request sent after ncf_file_modified
> was set omits CHANGE, and its reply is still complete. GETATTRs that
> share one callback now report the same change attribute instead of one
> bump each; they saw the same data. Otherwise the base semantics are kept
> for both delegation types.
>
> Fixes: c5967721e106 ("NFSD: handle GETATTR conflict with write delegation")
> Signed-off-by: Jeff Layton <jlayton@kernel.org>

The size and complexity of this patch prevents a clean cherry pick
on every open LTS kernel. This one seems like a rewrite that would
be better as a separate series.


-- 
Chuck Lever
