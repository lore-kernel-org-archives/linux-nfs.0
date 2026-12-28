Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452235;
	b=a7dzQddMVZ+EWRVJtQnGGpxX5VBEtQCUEaJbUxjJwuEJpiVzMiIz2aRsBY/eGhDDIrGw
	 DeFtdsVTY7nJNaHcZHC9CXjVu7UdiJAqXPghuFfX7jQhyy5RTGYMKMU5x0uMhnmne6wqE
	 oiwCFO+BxV3efGrOKIPcPmCIm1nabYp6ki8/77DgjDrp5kcxDAmkdKzCqNs/w7QGmva0O
	 Ke4JEEm60jMXrj+WuV9d6EiMszsQNswtGQ4KTC+Hsg/+MVU0FbgNHRsYekzg0Kh5xifnj
	 f+nin8aqACBXun5Q1R4LhfnUU23d6dDDSK3veIiHUSFo5cEM+EnI3+8B1pktCBlDMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=12ZlI0Taru2mtijRVkWFYk/DKWa2rGDKo9w+4fgdSxU=;
	b=y0svftMPT0Hm4HYTyUIznZoCBqBph/sfVE7LZ+XwdYrR95KZ6R+vWCggD204rdaL3BlF
	 yrOsKxbZq7Wgh11Z+p+6MSRGNDhn5OTvp2sI46Ttngf2ms5rXrRI5/Ph28LZsuYmSHxlh
	 SwVjMPsfZhkfxqBdBPAEvmgdv/oHIvHckT/yqtotXXsUCcTMr+eBQk/kj+fdXcccYWAe/
	 Lji6z0E9DtGij2e34DnoGayX/ujaBF7h0IDaKq4nkkYCA8oV4ZQeuctqXyPIy32LEwovl
	 sC3apm+4GiYSqBQzRRcslhXsFtfylyKi7EaWROP3GepEkyaodMejE9x7cUOBl/lt5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2RkRl2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0957606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 10:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2RkRl2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D3A1F000D9;
	Mon, 28 Dec 2026 10:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452234;
	bh=12ZlI0Taru2mtijRVkWFYk/DKWa2rGDKo9w+4fgdSxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F2RkRl2JEDtsKCmR4ZFAqlDJhjZYfz/zbvrJZxxW9KeHeFPBoCsuJMnNRUAiryMqE
	 60p7HRkTw5hj1KZ60C44NwTxQxoIZzJH+wgaocQocN7pYotjnCPMG1FwaIzThkSrbw
	 W0mP7rVDlQn6tycACg24FUp3/s7o+deN/q2bKhehU7/M9jXu0Gz1er4WXQQMsduaum
	 KgHs4I3BNVpo8h9fQRmeQvvoSGcTXNvkzKrLAePr+KesGbdqFzCfvIgey6nn4noxf2
	 FrPaSfU9C8DUDWBrCCcgr/s6MiuQFyaUm/gsZv64W84hKl8DKQwjjZTj1b8ivEjaGB
	 6GreTBLFwTGCw==
Date: Mon, 28 Dec 2026 18:03:49 +0800
From: Zorro Lang <zlang@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH] NFSD: Require at least two slots for new NFSv4.1+
 sessions
Message-ID: <azIw9SSi307ZhuaP@zlang-mailbox>
Mail-Followup-To: Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	Jeff Layton <jlayton@kernel.org>
References: <20261226103025.1987656-1-zlang@kernel.org>
 <b053f9f7-527e-4803-be8e-043e45c89f9a@slotpi15m67>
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
In-Reply-To: <b053f9f7-527e-4803-be8e-043e45c89f9a@slotpi15m67>

On Sat, Dec 26, 2026 at 11:32:32AM -0500, Chuck Lever wrote:
> On Sat, Dec 26, 2026, Zorro Lang wrote:
> > Require at least NFSD_MIN_SLOTS_PER_SESSION (2) slots for every new
> > forechannel session:
> >
> >  * Reject ca_maxrequests < 2 with NFS4ERR_TOOSMALL (RFC 8881 Section
> >    18.36.3 forbids granting more slots than requested).
> 
> I agreed to NFS4ERR_TOOSMALL in the earlier thread, but I should have
> checked the RFC first. I don't find that prohibition in Section
> 18.36.3. For ca_maxrequests, the RFC permits the server to change the
> fore channel value in either direction:
> 
>    ca_maxrequests:
>       The maximum number of concurrent COMPOUND or CB_COMPOUND
>       requests the requester will send on the session.  Subsequent
>       requests will each be assigned a slot identifier by the
>       requester within the range zero to ca_maxrequests - 1
>       inclusive.  For the backchannel, the server MUST NOT change the
>       value the client offers.  For the fore channel, the server MAY
>       change the requested value.
> 
> The "MAY decrease this value, but MUST NOT increase it" language in
> that section applies to ca_headerpadsize, ca_maxrequestsize,
> ca_maxresponsesize, ca_maxresponsesize_cached, and ca_rdma_ird. It
> does not appear under ca_maxrequests.
> 
> 
> > @@ -4676,20 +4688,34 @@ nfsd4_replay_create_session(struct nfsd4_create_session *cr_ses,
> >  static __be32 check_forechannel_attrs(struct nfsd4_channel_attrs *ca, struct nfsd_net *nn)
> >  {
> >  	u32 maxrpc = nn->nfsd_serv->sv_max_mesg;
> > +	u32 maxslots;
> >
> >  	if (ca->maxreq_sz < NFSD_MIN_REQ_HDR_SEQ_SZ)
> >  		return nfserr_toosmall;
> >  	if (ca->maxresp_sz < NFSD_MIN_RESP_HDR_SEQ_SZ)
> >  		return nfserr_toosmall;
> > +	/*
> > +	 * A single forechannel slot can deadlock state-recovery RPCs.
> > +	 * RFC 8881 Section 18.36.3 forbids granting more slots than the
> > +	 * client requested, so reject the request rather than bump it up.
> > +	 */
> > +	if (ca->maxreqs < NFSD_MIN_SLOTS_PER_SESSION)
> > +		return nfserr_toosmall;
> 
> After reading the relevant RFC passages, I wonder if NFS4ERR_TOOSMALL
> is the right status code for this case.
> 
> Section 15.1.1.7 defines NFS4ERR_TOOSMALL for returned data that cannot
> fit within a limit the client specified. Section 18.36.3 recommends it
> in a CREATE_SESSION reply only when ca_maxresponsesize is too small for
> the replier to send any response. A slot count is not a size limit on
> returned data.
> 
> The Linux NFS client does not handle this status from CREATE_SESSION.
> 
> Since the RFC permits the server to raise ca_maxrequests, can
> check_forechannel_attrs() raise a request for fewer than two slots
> instead of rejecting it? Something like:
> 
> 	maxslots = clamp_t(u32, svc_serv_maxthreads(nn->nfsd_serv),
> 			   NFSD_MIN_SLOTS_PER_SESSION,
> 			   NFSD_MAX_SLOTS_PER_SESSION);
> 	ca->maxreqs = clamp(ca->maxreqs, NFSD_MIN_SLOTS_PER_SESSION,
> 			    maxslots);

Thanks for double-checking Section 18.36.3. Raising ca->maxreqs instead of
rejecting with NFS4ERR_TOOSMALL makes much more sense, and it also avoids
breaking unpatched Linux clients.

I also checked the ca_maxrequests == 0 edge case: RFC 8881 Section
18.36.4 defines no error for a zero slot request, Section 18.36.3 notes
that "If it is not acceptable, the server MAY use a different value",
pynfs has no test expecting an error for maxreqs == 0, and current NFSD
already grants 1 slot and returns NFS4_OK via alloc_session(). So
clamping 0 up to 2 as well looks clean and consistent. So I'll:

1. Update check_forechannel_attrs() to use clamp_t(u32, ...) for both
   maxslots and ca->maxreqs (to satisfy minmax.h type checks), while
   keeping the alloc_session() change so memory pressure cannot drop
   the granted slot count back to 1.
2. Verify the v2 patch (including mounting with max_session_slots=1
   and updating the corresponding pynfs tests) and send v2.
3. For the client-side NFS4ERR_TOOSMALL fix I already sent as a
   separate patch [1], I'll update the commit message to use the RFC 8881
   Section 18.36.3 ca_maxresponsesize example instead of max_session_slots=1,
   as v2 of the NFSD patch raises the slot count rather than returning
   NFS4ERR_TOOSMALL. No code changes.
4. Add corresponding test coverage in pynfs (for the forechannel slot
   minimum and 1-slot backchannel) and xfstests (for mounting with
   max_session_slots=1).

Feel free to tell me, if you hope to correct something.

Thanks,
Zorro

[1]
https://lore.kernel.org/linux-nfs/20261226102249.1985753-1-zlang@kernel.org/

> 
> nfs4_verify_fore_channel_attrs() accepts a max_reqs larger than the
> client sent, and nfs4_setup_session_slot_tables() sizes the slot table
> from the CREATE_SESSION reply.
> 
> NFSD already grants more slots than a client requested. For example,
> nfsd4_sequence() can increase se_fchannel.maxreqs up to the thread
> ceiling without consulting the ca_maxrequests value from CREATE_SESSION.
> 
> 
> -- 
> Chuck Lever
