Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302773;
	b=JHJyHPh0F318KVkgM7WKaK7tyq0EvIKDBY7iLVKoyX+x3DVyRWl3B0+oI9iXekP8QZP4
	 vlXbAqPIMJ/tQM7GgXSs5uARhoyAYpsnjFidZ4Hvnl/ypK7Lnkq0uT++6gbo+N6LIMOi9
	 2e75r9PSqADLd0tkxCriBloANnzAxFabnghmEQMyuwNiKZlGRJo3rfIAwt93GfoFEgEGu
	 PmVDBNykiRj7AKDlTBGnZiAGyu+6NB+XetpUB4USILcH3lBYA56Ly7opJHMcMuEopWN9I
	 bcNiCyz2+GzCFYyblUIXFBeVsE1a4eqaCq5kR3twlv/aA8mtvYMSDYN6ine1eKXyOIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302773;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qFExx9Ylp8UM+6fL0XSUeydFpH8cildF1ju9pt+kun0=;
	b=M6tKnK0hLtrrKsOd3l2NQ2RpoSuB3wRU4SiyQh+hq+YqAXW89ckOhKJPc+nwpUKWtNtu
	 z6wlYyWZtS69f1gRugPwZRa2DwYIM7oBS7bAB7rJAj5mQzlrnZVcxb6vofwBqef1RZnJ9
	 TLEcR8H6nn60dQJjH2/r8NqsXKGcudLZNRX/Q2fpsCoAT98inzGP6SHjPoiysuLU+oECo
	 zWdSWEkUv/SDpUItm093mJ+c7YzJQovOEzOGDJZVkEwPDmIXjouJ///J/z4ec97lSpxEC
	 pgD5jeZa41tkdhaM5rpxuG7qrZjEHsR6QF2AlHl3gmTYGRMM1indfm/CXajcLMg0/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfDs37of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB800606A326
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 16:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfDs37of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2B01F000DE
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 16:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798302773;
	bh=qFExx9Ylp8UM+6fL0XSUeydFpH8cildF1ju9pt+kun0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=mfDs37ofoSW4i0I97w3Gn4sXCBhl2RKY32qGFc26436rSnszhiaxEVzQkmerR++hQ
	 WoJgJiXMHzucoSsz4/f2KJ0M4EAw3LAgnV7oauR9+xfDEas0bFKC/MFA/W7mxF3dBG
	 PpTYSF/82PTH7jaHicU2zNmrQAQVyb7NotMhYFebO5HUXJEBjCYCYGvhizozDNnc7K
	 3p/LNXpVLV3KWgFrHxDddaD1tbIAyHb1+Lb736UoOUb5mNci8ukrTokAJeTua9y11L
	 znZx2nzmxRKvZZOf2o3C7/eswMCjSUoBL9tphBb4s/yVeaR/SzGCK31uZgi+8wiPmP
	 yLv35HWn6QIrg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id CDA85F40066;
	Sat, 26 Dec 2026 11:32:52 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 26 Dec 2026 11:32:52 -0500
X-ME-Sender: <xms:NOwvazTuE2MQDk1UTytcDJ3GiLwZIGl6h5Vl9n8K9PlOgWTUUwTOhg>
    <xme:NOwva_n3_aI7TFr4TO9vCO4Y6k7DWDXRMgZYi_8iqLfdKHIPCAsdP4mZqDfkOzDDX
    xeZDf_5LWvqpK1o7Lp9jf_yGD-ZL7ntb1Gxg1D5LaxlknOztJeUk17F>
X-ME-Proxy-Cause: dmFkZTF9GM8VhDLF5OH+4/JGexYkDXFqwVrTxAt7dHRigHygbBdGnh1TMvu4FIYkDMzvd+
    b54xBO6sEMp2BthlAczYi5OtBHFhGyPPjGSBLjOdkW7j2+wKJlw3AekSfhRJfpSq0BSCYq
    lWY/uBTsvN5FyU4mkM2v5ksUl274uhG+a3J5QPiBGHE+el53/DCjvLzWvTlIhyLNk+Zjqu
    7NViuedLkj3yNqJ0M3GnwpUy2Rd2NZJkCbiXuikA4NVIvZLW445O1wu6as3jcacqiSJISw
    E0Gchk95e33ZBSdToorAYpF2X6+rpLp8S39/Bo5FPg5U7ip1+zrGjZhtOKzw3SzqLojBP2
    Jj0mfnmw/242UT/YFXAy3VS4jzpPqv4tdqqGnCHHSDdnmb95xidBJ59TshjCj+i5Zjrwkw
    SiXIcaOLMDOiBM+4FrmITZb8bAXD3nlNDPBn8JImPkGTO761Be1l2sogT+D4adch/lSHeR
    hk+V6bBBEjzOwcbtwbrMBVRejGmCHqF9zZFfjjs5JmVXtpdNjwrj7hnhGU/vRioDzcWIi9
    p5E0QqRF170TH5Wf5FVij25YaAinqX119BzL1dHqn7m3hviiO8pqftedlw/huuI5CXriKc
    9m09q27U/EzfG0envGofeFtPgG7TL8sgpG7jZZEqsMC23jj4f9TrSh9pkXkw
X-ME-Proxy: <xmx:NOwva-tW7w-2NO041o1ToeMQuE9cau-tk_hU-as_Z-nTzqXsURtTWQ>
    <xmx:NOwva7OnbaRBdA_eGFsMDYwyW1S_w3pbgTcKxLAozrNSGfsYDWv0EA>
    <xmx:NOwva820wMRvzO19kwIgFYy6TuW6ZNIBvQuLyJGLdegx1f1me2R_4A>
    <xmx:NOwva3OqCmb5MOW6PrzU7CDFMaW6urgUGWGfmao7vu49uf11sxIaZw>
    <xmx:NOwva83uhFGi5BPAdYXeAeHs5RZ9Vy0LGGrMenyRlIOryrJqw5CV3bnM>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B7A0B78103C; Sat, 26 Dec 2026 11:32:52 -0500 (EST)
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
X-ThreadId: AeMjIuMjB5Sc
Date: Sat, 26 Dec 2026 11:32:32 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Zorro Lang" <zlang@kernel.org>
Cc: linux-nfs@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>
Message-Id: <b053f9f7-527e-4803-be8e-043e45c89f9a@slotpi15m67>
In-Reply-To: <20261226103025.1987656-1-zlang@kernel.org>
References: <20261226103025.1987656-1-zlang@kernel.org>
Subject: Re: [PATCH] NFSD: Require at least two slots for new NFSv4.1+ sessions
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 26, 2026, Zorro Lang wrote:
> Require at least NFSD_MIN_SLOTS_PER_SESSION (2) slots for every new
> forechannel session:
>
>  * Reject ca_maxrequests < 2 with NFS4ERR_TOOSMALL (RFC 8881 Section
>    18.36.3 forbids granting more slots than requested).

I agreed to NFS4ERR_TOOSMALL in the earlier thread, but I should have
checked the RFC first. I don't find that prohibition in Section
18.36.3. For ca_maxrequests, the RFC permits the server to change the
fore channel value in either direction:

   ca_maxrequests:
      The maximum number of concurrent COMPOUND or CB_COMPOUND
      requests the requester will send on the session.  Subsequent
      requests will each be assigned a slot identifier by the
      requester within the range zero to ca_maxrequests - 1
      inclusive.  For the backchannel, the server MUST NOT change the
      value the client offers.  For the fore channel, the server MAY
      change the requested value.

The "MAY decrease this value, but MUST NOT increase it" language in
that section applies to ca_headerpadsize, ca_maxrequestsize,
ca_maxresponsesize, ca_maxresponsesize_cached, and ca_rdma_ird. It
does not appear under ca_maxrequests.


> @@ -4676,20 +4688,34 @@ nfsd4_replay_create_session(struct nfsd4_create_session *cr_ses,
>  static __be32 check_forechannel_attrs(struct nfsd4_channel_attrs *ca, struct nfsd_net *nn)
>  {
>  	u32 maxrpc = nn->nfsd_serv->sv_max_mesg;
> +	u32 maxslots;
>
>  	if (ca->maxreq_sz < NFSD_MIN_REQ_HDR_SEQ_SZ)
>  		return nfserr_toosmall;
>  	if (ca->maxresp_sz < NFSD_MIN_RESP_HDR_SEQ_SZ)
>  		return nfserr_toosmall;
> +	/*
> +	 * A single forechannel slot can deadlock state-recovery RPCs.
> +	 * RFC 8881 Section 18.36.3 forbids granting more slots than the
> +	 * client requested, so reject the request rather than bump it up.
> +	 */
> +	if (ca->maxreqs < NFSD_MIN_SLOTS_PER_SESSION)
> +		return nfserr_toosmall;

After reading the relevant RFC passages, I wonder if NFS4ERR_TOOSMALL
is the right status code for this case.

Section 15.1.1.7 defines NFS4ERR_TOOSMALL for returned data that cannot
fit within a limit the client specified. Section 18.36.3 recommends it
in a CREATE_SESSION reply only when ca_maxresponsesize is too small for
the replier to send any response. A slot count is not a size limit on
returned data.

The Linux NFS client does not handle this status from CREATE_SESSION.

Since the RFC permits the server to raise ca_maxrequests, can
check_forechannel_attrs() raise a request for fewer than two slots
instead of rejecting it? Something like:

	maxslots = clamp_t(u32, svc_serv_maxthreads(nn->nfsd_serv),
			   NFSD_MIN_SLOTS_PER_SESSION,
			   NFSD_MAX_SLOTS_PER_SESSION);
	ca->maxreqs = clamp(ca->maxreqs, NFSD_MIN_SLOTS_PER_SESSION,
			    maxslots);

nfs4_verify_fore_channel_attrs() accepts a max_reqs larger than the
client sent, and nfs4_setup_session_slot_tables() sizes the slot table
from the CREATE_SESSION reply.

NFSD already grants more slots than a client requested. For example,
nfsd4_sequence() can increase se_fchannel.maxreqs up to the thread
ceiling without consulting the ca_maxrequests value from CREATE_SESSION.


-- 
Chuck Lever
